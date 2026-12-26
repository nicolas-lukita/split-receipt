import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:split_receipt/models/bill_item.dart';
import 'package:split_receipt/models/currency.dart';
import 'package:split_receipt/models/person.dart';

part 'bill.g.dart';

enum SplitMode {
  /// Everyone pays the same.
  equal,

  /// Everyone pays for the items they shared.
  byItem,
}

@JsonSerializable(explicitToJson: true)
class Bill extends Equatable {
  const Bill({
    required this.id,
    required this.createdAt,
    this.mode = SplitMode.equal,
    this.currency = Currency.usd,
    this.items = const [],
    this.people = const [],
  });

  factory Bill.fromJson(Map<String, dynamic> json) => _$BillFromJson(json);

  static const minPeople = 2;
  static const maxPeople = 50;

  final String id;
  final DateTime createdAt;
  final SplitMode mode;
  final Currency currency;
  final List<BillItem> items;
  final List<Person> people;

  int get subtotal => items.fold(0, (sum, item) => sum + item.amount);

  List<BillItem> get unassignedItems =>
      items.where((item) => item.sharedBy.isEmpty).toList();

  /// The person's name, or "Person 2" while they have none.
  String nameOf(Person person) {
    final name = person.name.trim();
    return name.isEmpty ? 'Person ${people.indexOf(person) + 1}' : name;
  }

  Map<String, dynamic> toJson() => _$BillToJson(this);

  Bill copyWith({
    SplitMode? mode,
    Currency? currency,
    List<BillItem>? items,
    List<Person>? people,
  }) {
    return Bill(
      id: id,
      createdAt: createdAt,
      mode: mode ?? this.mode,
      currency: currency ?? this.currency,
      items: items ?? this.items,
      people: people ?? this.people,
    );
  }

  @override
  List<Object?> get props => [id, createdAt, mode, currency, items, people];
}
