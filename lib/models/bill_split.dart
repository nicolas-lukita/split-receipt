import 'package:equatable/equatable.dart';
import 'package:split_receipt/helpers/allocation.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_item.dart';
import 'package:split_receipt/models/person.dart';

/// What each person owes for a [Bill].
class BillSplit extends Equatable {
  const BillSplit({required this.shares, required this.total});

  factory BillSplit.of(Bill bill) {
    return switch (bill.mode) {
      SplitMode.equal => BillSplit._equal(bill),
      SplitMode.byItem => BillSplit._byItem(bill),
    };
  }

  factory BillSplit._equal(Bill bill) {
    final amounts = splitEvenly(bill.subtotal, bill.people.length);
    return BillSplit(
      total: bill.subtotal,
      shares: [
        for (final (index, person) in bill.people.indexed)
          PersonShare(person: person, total: amounts[index]),
      ],
    );
  }

  factory BillSplit._byItem(Bill bill) {
    final lines = {for (final person in bill.people) person.id: <ShareLine>[]};

    for (final (index, item) in bill.items.indexed) {
      if (item.sharedBy.isEmpty) continue;
      // Start the left-over cents at a different person for every item, so
      // that the first person does not pay all of them.
      final amounts = splitEvenly(
        item.amount,
        item.sharedBy.length,
        firstExtra: index,
      );
      for (final (position, personId) in item.sharedBy.indexed) {
        lines[personId]?.add(
          ShareLine(
            item: item,
            amount: amounts[position],
            sharedWith: item.sharedBy.length,
          ),
        );
      }
    }

    return BillSplit(
      total: bill.subtotal,
      shares: [
        for (final person in bill.people)
          PersonShare(
            person: person,
            lines: lines[person.id]!,
            total: lines[person.id]!.fold(0, (sum, line) => sum + line.amount),
          ),
      ],
    );
  }

  final List<PersonShare> shares;
  final int total;

  @override
  List<Object?> get props => [shares, total];
}

class PersonShare extends Equatable {
  const PersonShare({
    required this.person,
    required this.total,
    this.lines = const [],
  });

  final Person person;
  final int total;

  /// The items this person shared. Empty when the bill is split equally.
  final List<ShareLine> lines;

  @override
  List<Object?> get props => [person, total, lines];
}

class ShareLine extends Equatable {
  const ShareLine({
    required this.item,
    required this.amount,
    required this.sharedWith,
  });

  final BillItem item;
  final int amount;

  /// Number of people who share the item, including this one.
  final int sharedWith;

  @override
  List<Object?> get props => [item, amount, sharedWith];
}
