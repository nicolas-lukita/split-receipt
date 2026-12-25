part of 'bloc.dart';

sealed class SplitEvent extends Equatable {
  const SplitEvent();

  @override
  List<Object?> get props => [];
}

/// Discards the current bill and starts an empty one in the same currency.
///
/// The names of [people] are taken over, for a group that splits again.
final class SplitStarted extends SplitEvent {
  const SplitStarted(this.mode, {this.people = const []});

  final SplitMode mode;
  final List<Person> people;

  @override
  List<Object?> get props => [mode, people];
}

final class ItemAdded extends SplitEvent {
  const ItemAdded({required this.name, required this.amount});

  final String name;
  final int amount;

  @override
  List<Object?> get props => [name, amount];
}

final class ItemUpdated extends SplitEvent {
  const ItemUpdated({
    required this.itemId,
    required this.name,
    required this.amount,
  });

  final String itemId;
  final String name;
  final int amount;

  @override
  List<Object?> get props => [itemId, name, amount];
}

final class ItemRemoved extends SplitEvent {
  const ItemRemoved(this.itemId);

  final String itemId;

  @override
  List<Object?> get props => [itemId];
}

/// Puts a removed item back where it was.
final class ItemRestored extends SplitEvent {
  const ItemRestored({required this.item, required this.index});

  final BillItem item;
  final int index;

  @override
  List<Object?> get props => [item, index];
}

final class PersonAdded extends SplitEvent {
  const PersonAdded();
}

final class PersonRenamed extends SplitEvent {
  const PersonRenamed({required this.personId, required this.name});

  final String personId;
  final String name;

  @override
  List<Object?> get props => [personId, name];
}

final class PersonRemoved extends SplitEvent {
  const PersonRemoved(this.personId);

  final String personId;

  @override
  List<Object?> get props => [personId];
}

final class TitleChanged extends SplitEvent {
  const TitleChanged(this.title);

  final String title;

  @override
  List<Object?> get props => [title];
}

final class CurrencyChanged extends SplitEvent {
  const CurrencyChanged(this.currency);

  final Currency currency;

  @override
  List<Object?> get props => [currency];
}

final class ExtrasChanged extends SplitEvent {
  const ExtrasChanged(this.extras);

  final BillExtras extras;

  @override
  List<Object?> get props => [extras];
}

/// Adds the person to the item, or takes them off it.
final class ItemShareToggled extends SplitEvent {
  const ItemShareToggled({required this.itemId, required this.personId});

  final String itemId;
  final String personId;

  @override
  List<Object?> get props => [itemId, personId];
}

/// Shares every item nobody has claimed between all people.
final class UnassignedItemsShared extends SplitEvent {
  const UnassignedItemsShared();
}
