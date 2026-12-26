import 'package:split_receipt/helpers/money.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_split.dart';

/// The receipt as a short message, for apps that do not take pictures.
String receiptText(Bill bill) {
  final split = BillSplit.of(bill);

  return [
    '${bill.label}: ${formatMoney(split.total, bill.currency)}',
    for (final share in split.shares)
      '${bill.nameOf(share.person)}: '
          '${formatMoney(share.total, bill.currency)}'
          '${bill.paidBy.contains(share.person.id) ? ' (paid)' : ''}',
  ].join('\n');
}
