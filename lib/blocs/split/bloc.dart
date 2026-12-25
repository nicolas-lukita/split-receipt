import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:split_receipt/helpers/id_generator.dart';
import 'package:split_receipt/helpers/money.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_extras.dart';
import 'package:split_receipt/models/bill_item.dart';
import 'package:split_receipt/models/currency.dart';
import 'package:split_receipt/models/person.dart';

part 'event.dart';

/// Holds the bill the user is working on, and keeps it across app restarts.
class SplitBloc extends HydratedBloc<SplitEvent, Bill> {
  SplitBloc() : super(_emptyBill(SplitMode.equal, Currency.usd)) {
    on<SplitStarted>((event, emit) {
      final bill = _emptyBill(event.mode, state.currency);
      final people = [
        for (final person in event.people)
          Person(id: newId(), name: person.name),
      ];
      emit(people.isEmpty ? bill : bill.copyWith(people: people));
    });
    on<ItemAdded>(_onItemAdded);
    on<ItemUpdated>(_onItemUpdated);
    on<ItemRemoved>(_onItemRemoved);
    on<ItemRestored>(_onItemRestored);
    on<PersonAdded>(_onPersonAdded);
    on<PersonRenamed>(_onPersonRenamed);
    on<PersonRemoved>(_onPersonRemoved);
    on<TitleChanged>((event, emit) => emit(state.copyWith(title: event.title)));
    on<CurrencyChanged>(_onCurrencyChanged);
    on<ExtrasChanged>(
      (event, emit) => emit(state.copyWith(extras: event.extras)),
    );
    on<ItemShareToggled>(_onItemShareToggled);
    on<UnassignedItemsShared>(_onUnassignedItemsShared);
  }

  static Bill _emptyBill(SplitMode mode, Currency currency) {
    return Bill(
      id: newId(),
      createdAt: DateTime.now(),
      mode: mode,
      currency: currency,
      people: [for (var i = 0; i < Bill.minPeople; i++) Person(id: newId())],
    );
  }

  void _onItemAdded(ItemAdded event, Emitter<Bill> emit) {
    final item = BillItem(id: newId(), name: event.name, amount: event.amount);
    emit(state.copyWith(items: [...state.items, item]));
  }

  void _onItemUpdated(ItemUpdated event, Emitter<Bill> emit) {
    _updateItems(
      emit,
      (item) => item.id == event.itemId
          ? item.copyWith(name: event.name, amount: event.amount)
          : item,
    );
  }

  void _onItemRemoved(ItemRemoved event, Emitter<Bill> emit) {
    emit(
      state.copyWith(
        items: state.items.where((item) => item.id != event.itemId).toList(),
      ),
    );
  }

  void _onItemRestored(ItemRestored event, Emitter<Bill> emit) {
    if (state.items.any((item) => item.id == event.item.id)) return;
    final index = event.index.clamp(0, state.items.length);
    emit(state.copyWith(items: [...state.items]..insert(index, event.item)));
  }

  void _onPersonAdded(PersonAdded event, Emitter<Bill> emit) {
    if (state.people.length >= Bill.maxPeople) return;
    emit(
      state.copyWith(
        people: [
          ...state.people,
          Person(id: newId()),
        ],
      ),
    );
  }

  void _onPersonRenamed(PersonRenamed event, Emitter<Bill> emit) {
    emit(
      state.copyWith(
        people: [
          for (final person in state.people)
            if (person.id == event.personId)
              Person(id: person.id, name: event.name)
            else
              person,
        ],
      ),
    );
  }

  void _onPersonRemoved(PersonRemoved event, Emitter<Bill> emit) {
    if (state.people.length <= Bill.minPeople) return;
    emit(
      state.copyWith(
        people: state.people.where((p) => p.id != event.personId).toList(),
        items: [
          for (final item in state.items)
            item.copyWith(
              sharedBy: item.sharedBy
                  .where((id) => id != event.personId)
                  .toList(),
            ),
        ],
      ),
    );
  }

  void _onCurrencyChanged(CurrencyChanged event, Emitter<Bill> emit) {
    int rescale(int amount) =>
        rescaleAmount(amount, from: state.currency, to: event.currency);

    emit(
      state.copyWith(
        currency: event.currency,
        items: [
          for (final item in state.items)
            item.copyWith(amount: rescale(item.amount)),
        ],
        extras: state.extras.copyWith(discount: rescale(state.extras.discount)),
      ),
    );
  }

  void _onItemShareToggled(ItemShareToggled event, Emitter<Bill> emit) {
    _updateItems(emit, (item) {
      if (item.id != event.itemId) return item;
      final sharedBy = item.sharedBy.contains(event.personId)
          ? item.sharedBy.where((id) => id != event.personId).toList()
          : [...item.sharedBy, event.personId];
      return item.copyWith(sharedBy: sharedBy);
    });
  }

  void _onUnassignedItemsShared(
    UnassignedItemsShared event,
    Emitter<Bill> emit,
  ) {
    final everyone = [for (final person in state.people) person.id];
    _updateItems(
      emit,
      (item) =>
          item.sharedBy.isEmpty ? item.copyWith(sharedBy: everyone) : item,
    );
  }

  void _updateItems(Emitter<Bill> emit, BillItem Function(BillItem) update) {
    emit(state.copyWith(items: state.items.map(update).toList()));
  }

  @override
  Bill fromJson(Map<String, dynamic> json) => Bill.fromJson(json);

  @override
  Map<String, dynamic> toJson(Bill state) => state.toJson();
}
