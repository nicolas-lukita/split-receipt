import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:split_receipt/components/receipt/receipt_barcode.dart';
import 'package:split_receipt/components/receipt/receipt_paper.dart';
import 'package:split_receipt/components/receipt/settled_stamp.dart';
import 'package:split_receipt/helpers/money.dart';
import 'package:split_receipt/helpers/rate.dart';
import 'package:split_receipt/models/bill.dart';
import 'package:split_receipt/models/bill_extras.dart';
import 'package:split_receipt/models/bill_split.dart';

/// A [Bill] printed as a paper receipt.
class Receipt extends StatelessWidget {
  const Receipt({super.key, required this.bill});

  static const width = 340.0;

  final Bill bill;

  static const _body = TextStyle(
    fontFamily: 'IBMPlexMono',
    fontSize: 14,
    height: 1.45,
    color: ReceiptColors.ink,
  );
  static const _strong = TextStyle(fontWeight: FontWeight.w600);
  static const _faded = TextStyle(fontSize: 12, color: ReceiptColors.inkFaded);

  @override
  Widget build(BuildContext context) {
    final split = BillSplit.of(bill);

    return SizedBox(
      width: width,
      child: ReceiptPaper(
        seed: bill.createdAt.millisecondsSinceEpoch,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: DefaultTextStyle(
            style: _body,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _header(),
                const _Rule(),
                for (final item in bill.items)
                  _Line(item.name, _amount(item.amount)),
                const _Rule(),
                ..._adjustments(),
                _total(split.total),
                const _Rule(),
                ..._shares(split),
                const _Rule(),
                const SizedBox(height: 14),
                ReceiptBarcode(data: bill.id),
                const SizedBox(height: 10),
                if (bill.isSettled)
                  const Center(child: SettledStamp())
                else
                  const Text(
                    'THANK YOU, COME AGAIN',
                    textAlign: TextAlign.center,
                    style: _faded,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() {
    final title = bill.title.trim();
    final date = DateFormat('d MMM yyyy  HH:mm', 'en_US');

    return Column(
      children: [
        Text(
          title.isEmpty ? 'SPLIT BILLS' : title.toUpperCase(),
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 26,
            height: 1.2,
            letterSpacing: 2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(date.format(bill.createdAt), style: _faded),
        Text(switch (bill.mode) {
          SplitMode.equal => 'Split equally by ${bill.people.length}',
          SplitMode.byItem => 'Split by item, ${bill.people.length} people',
        }, style: _faded),
      ],
    );
  }

  Iterable<Widget> _adjustments() sync* {
    if (bill.adjustments.isEmpty) return;
    yield _Line('Subtotal', _amount(bill.subtotal));
    for (final Adjustment(:kind, :amount, :rate) in bill.adjustments) {
      final label = rate == null
          ? kind.label
          : '${kind.label} ${formatRate(rate)}%';
      yield _Line(label, _amount(amount));
    }
    yield const SizedBox(height: 6);
  }

  Widget _total(int total) {
    return _Line(
      'TOTAL',
      formatMoney(total, bill.currency),
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
    );
  }

  Iterable<Widget> _shares(BillSplit split) sync* {
    for (final (index, share) in split.shares.indexed) {
      if (index > 0 && share.lines.isNotEmpty) yield const SizedBox(height: 10);
      final isPaid = bill.paidBy.contains(share.person.id);
      yield _Line(
        '${bill.nameOf(share.person).toUpperCase()}${isPaid ? ' - PAID' : ''}',
        formatMoney(share.total, bill.currency),
        style: _strong,
      );
      for (final line in share.lines) {
        final part = line.sharedWith == 1 ? '' : ' 1/${line.sharedWith}';
        yield _Line(
          '  ${line.item.name}$part',
          _amount(line.amount),
          style: _faded,
        );
      }
      if (share.extras != 0) {
        yield _Line('  $_extrasLabel', _amount(share.extras), style: _faded);
      }
    }
  }

  /// Names what is in a person's extras, such as "Tax, tip".
  String get _extrasLabel {
    final labels = bill.adjustments.map((a) => a.kind.label.toLowerCase());
    final text = labels.join(', ');
    return text[0].toUpperCase() + text.substring(1);
  }

  String _amount(int amount) {
    final sign = amount < 0 ? '-' : '';
    return '$sign${formatAmount(amount.abs(), bill.currency)}';
  }
}

/// A label with an amount aligned to the right edge.
class _Line extends StatelessWidget {
  const _Line(this.label, this.amount, {this.style});

  final String label;
  final String amount;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Text(label, style: style)),
        const SizedBox(width: 12),
        Text(amount, style: style),
      ],
    );
  }
}

/// A dashed line across the receipt.
class _Rule extends StatelessWidget {
  const _Rule();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: CustomPaint(
        size: Size(double.infinity, 1.5),
        painter: _DashPainter(),
      ),
    );
  }
}

class _DashPainter extends CustomPainter {
  const _DashPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const dash = 6.0;
    // Fit whole dashes, so that the line ends flush with the text.
    final gaps = (size.width - dash) ~/ (dash + 4);
    final step = (size.width - dash) / gaps;
    final paint = Paint()..color = ReceiptColors.inkFaded;
    for (var i = 0; i <= gaps; i++) {
      canvas.drawRect(Rect.fromLTWH(i * step, 0, dash, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(_DashPainter oldDelegate) => false;
}
