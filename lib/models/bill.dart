import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:split_receipt/models/bill_extras.dart';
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
    this.title = '',
    this.mode = SplitMode.equal,
    this.currency = Currency.usd,
    this.items = const [],
    this.people = const [],
    this.extras = const BillExtras(),
    this.paidBy = const [],
  });

  factory Bill.fromJson(Map<String, dynamic> json) => _$BillFromJson(json);

  static const minPeople = 2;
  static const maxPeople = 50;

  final String id;
  final DateTime createdAt;

  /// Where or what the bill was for. May be empty.
  final String title;
  final SplitMode mode;
  final Currency currency;
  final List<BillItem> items;
  final List<Person> people;
  final BillExtras extras;

  /// Ids of the people who have paid their share.
  final List<String> paidBy;

  int get subtotal => items.fold(0, (sum, item) => sum + item.amount);

  List<Adjustment> get adjustments => extras.adjustmentsFor(subtotal);

  int get total =>
      adjustments.fold(subtotal, (sum, adjustment) => sum + adjustment.amount);

  List<BillItem> get unassignedItems =>
      items.where((item) => item.sharedBy.isEmpty).toList();

  bool get isSettled =>
      people.isNotEmpty && people.every((p) => paidBy.contains(p.id));

  /// The title, or what was ordered while there is none.
  String get label {
    final text = title.trim();
    if (text.isNotEmpty) return text;
    return items.isEmpty ? 'Bill' : items.map((item) => item.name).join(', ');
  }

  /// The person's name, or "Person 2" while they have none.
  String nameOf(Person person) {
    final name = person.name.trim();
    return name.isEmpty ? 'Person ${people.indexOf(person) + 1}' : name;
  }

  Map<String, dynamic> toJson() => _$BillToJson(this);

  Bill copyWith({
    String? title,
    SplitMode? mode,
    Currency? currency,
    List<BillItem>? items,
    List<Person>? people,
    BillExtras? extras,
    List<String>? paidBy,
  }) {
    return Bill(
      id: id,
      createdAt: createdAt,
      title: title ?? this.title,
      mode: mode ?? this.mode,
      currency: currency ?? this.currency,
      items: items ?? this.items,
      people: people ?? this.people,
      extras: extras ?? this.extras,
      paidBy: paidBy ?? this.paidBy,
    );
  }

  @override
  List<Object?> get props => [
    id,
    createdAt,
    title,
    mode,
    currency,
    items,
    people,
    extras,
    paidBy,
  ];
}
