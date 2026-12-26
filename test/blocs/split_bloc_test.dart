import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:split_receipt/blocs/split/bloc.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_extras.dart';
import 'package:split_receipt/models/bill_item.dart';
import 'package:split_receipt/models/currency.dart';
import 'package:split_receipt/models/person.dart';

import '../helpers/in_memory_storage.dart';

void main() {
  setUp(() => HydratedBloc.storage = InMemoryStorage());

  const pizza = BillItem(id: 'pizza', name: 'Pizza', amount: 1200);
  const soda = BillItem(id: 'soda', name: 'Soda', amount: 300);

  Bill seed({
    List<BillItem> items = const [pizza, soda],
    List<Person> people = const [
      Person(id: 'a'),
      Person(id: 'b'),
      Person(id: 'c'),
    ],
  }) => Bill(
    id: 'bill',
    createdAt: DateTime(2026),
    mode: SplitMode.byItem,
    items: items,
    people: people,
  );

  test('starts with two people and no items', () {
    final bloc = SplitBloc();
    expect(bloc.state.people, hasLength(Bill.minPeople));
    expect(bloc.state.items, isEmpty);
  });

  blocTest<SplitBloc, Bill>(
    'SplitStarted discards the previous bill',
    build: SplitBloc.new,
    seed: seed,
    act: (bloc) => bloc.add(const SplitStarted(SplitMode.equal)),
    verify: (bloc) {
      expect(bloc.state.items, isEmpty);
      expect(bloc.state.mode, SplitMode.equal);
      expect(bloc.state.id, isNot('bill'));
    },
  );

  blocTest<SplitBloc, Bill>(
    'items can be added and edited',
    build: SplitBloc.new,
    seed: () => seed(items: [pizza]),
    act: (bloc) => bloc
      ..add(const ItemAdded(name: 'Tea', amount: 250))
      ..add(const ItemUpdated(itemId: 'pizza', name: 'Pie', amount: 900)),
    verify: (bloc) {
      expect(bloc.state.items.map((item) => item.name), ['Pie', 'Tea']);
      expect(bloc.state.subtotal, 1150);
    },
  );

  blocTest<SplitBloc, Bill>(
    'a removed item comes back in its old position, once',
    build: SplitBloc.new,
    seed: seed,
    act: (bloc) => bloc
      ..add(const ItemRemoved('pizza'))
      ..add(const ItemRestored(item: pizza, index: 0))
      ..add(const ItemRestored(item: pizza, index: 0)),
    expect: () => [
      seed(items: [soda]),
      seed(),
    ],
  );

  blocTest<SplitBloc, Bill>(
    'removing a person also takes them off their items',
    build: SplitBloc.new,
    seed: () => seed(
      items: [
        pizza.copyWith(sharedBy: ['a', 'b']),
      ],
    ),
    act: (bloc) => bloc.add(const PersonRemoved('b')),
    verify: (bloc) {
      expect(bloc.state.people.map((p) => p.id), ['a', 'c']);
      expect(bloc.state.items.single.sharedBy, ['a']);
    },
  );

  blocTest<SplitBloc, Bill>(
    'keeps at least two people',
    build: SplitBloc.new,
    seed: () => seed(
      people: const [
        Person(id: 'a'),
        Person(id: 'b'),
      ],
    ),
    act: (bloc) => bloc.add(const PersonRemoved('a')),
    expect: () => isEmpty,
  );

  blocTest<SplitBloc, Bill>(
    'toggling a share adds and removes the person',
    build: SplitBloc.new,
    seed: () => seed(items: [pizza]),
    act: (bloc) => bloc
      ..add(const ItemShareToggled(itemId: 'pizza', personId: 'a'))
      ..add(const ItemShareToggled(itemId: 'pizza', personId: 'a')),
    expect: () => [
      seed(
        items: [
          pizza.copyWith(sharedBy: ['a']),
        ],
      ),
      seed(items: [pizza]),
    ],
  );

  blocTest<SplitBloc, Bill>(
    'UnassignedItemsShared leaves claimed items alone',
    build: SplitBloc.new,
    seed: () => seed(
      items: [
        pizza.copyWith(sharedBy: ['a']),
        soda,
      ],
    ),
    act: (bloc) => bloc.add(const UnassignedItemsShared()),
    verify: (bloc) {
      expect(bloc.state.items.first.sharedBy, ['a']);
      expect(bloc.state.items.last.sharedBy, ['a', 'b', 'c']);
    },
  );

  blocTest<SplitBloc, Bill>(
    'changing the currency keeps the amounts as written',
    build: SplitBloc.new,
    seed: () => seed().copyWith(extras: const BillExtras(discount: 200)),
    act: (bloc) => bloc
      ..add(const CurrencyChanged(Currency.jpy))
      ..add(const SplitStarted(SplitMode.equal)),
    expect: () => [
      isA<Bill>()
          .having((bill) => bill.subtotal, 'subtotal', 15)
          .having((bill) => bill.extras.discount, 'discount', 2),
      isA<Bill>().having((bill) => bill.currency, 'currency', Currency.jpy),
    ],
  );

  test('restores the bill after a restart', () async {
    final first = SplitBloc()..add(const ItemAdded(name: 'Tea', amount: 250));
    await pumpEventQueue();
    await first.close();

    expect(SplitBloc().state, first.state);
  });
}
