import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:split_receipt/blocs/history/bloc.dart';
import 'package:split_receipt/blocs/history/state.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/person.dart';

import '../helpers/in_memory_storage.dart';

void main() {
  setUp(() => HydratedBloc.storage = InMemoryStorage());

  Bill bill(String id, {int day = 1, List<String> paidBy = const []}) => Bill(
    id: id,
    createdAt: DateTime(2026, 1, day),
    people: const [
      Person(id: 'a'),
      Person(id: 'b'),
    ],
    paidBy: paidBy,
  );

  blocTest<HistoryBloc, HistoryState>(
    'keeps bills newest first, also after an undo',
    build: HistoryBloc.new,
    act: (bloc) => bloc
      ..add(BillSaved(bill('old')))
      ..add(BillSaved(bill('new', day: 3)))
      ..add(const BillDeleted('old'))
      ..add(BillSaved(bill('old'))),
    verify: (bloc) =>
        expect(bloc.state.bills.map((bill) => bill.id), ['new', 'old']),
  );

  blocTest<HistoryBloc, HistoryState>(
    'printing a bill again replaces it and keeps valid payments',
    build: HistoryBloc.new,
    seed: () => HistoryState(
      bills: [
        bill('1', paidBy: ['a', 'b']),
      ],
    ),
    act: (bloc) => bloc.add(
      BillSaved(bill('1').copyWith(people: const [Person(id: 'a')])),
    ),
    verify: (bloc) => expect(bloc.state.bills.single.paidBy, ['a']),
  );

  blocTest<HistoryBloc, HistoryState>(
    'a payment can be marked and unmarked',
    build: HistoryBloc.new,
    seed: () => HistoryState(bills: [bill('1')]),
    act: (bloc) => bloc
      ..add(const PaymentToggled(billId: '1', personId: 'a'))
      ..add(const PaymentToggled(billId: '1', personId: 'b'))
      ..add(const PaymentToggled(billId: '1', personId: 'a')),
    expect: () => [
      HistoryState(
        bills: [
          bill('1', paidBy: ['a']),
        ],
      ),
      HistoryState(
        bills: [
          bill('1', paidBy: ['a', 'b']),
        ],
      ),
      HistoryState(
        bills: [
          bill('1', paidBy: ['b']),
        ],
      ),
    ],
  );

  test('restores the history after a restart', () async {
    final first = HistoryBloc()..add(BillSaved(bill('1', paidBy: ['a'])));
    await pumpEventQueue();
    await first.close();

    expect(HistoryBloc().state, first.state);
    expect(first.state.bills, hasLength(1));
  });
}
