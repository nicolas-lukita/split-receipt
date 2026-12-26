import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'bill_extras.g.dart';

/// What is added to or taken off the price of the items.
///
/// Rates are in thousandths of a percent, so 8.875% is 8875.
@JsonSerializable()
class BillExtras extends Equatable {
  const BillExtras({
    this.discount = 0,
    this.serviceRate = 0,
    this.taxRate = 0,
    this.tipRate = 0,
  });

  factory BillExtras.fromJson(Map<String, dynamic> json) =>
      _$BillExtrasFromJson(json);

  /// Amount in minor units.
  final int discount;
  final int serviceRate;
  final int taxRate;
  final int tipRate;

  Map<String, dynamic> toJson() => _$BillExtrasToJson(this);

  BillExtras copyWith({
    int? discount,
    int? serviceRate,
    int? taxRate,
    int? tipRate,
  }) {
    return BillExtras(
      discount: discount ?? this.discount,
      serviceRate: serviceRate ?? this.serviceRate,
      taxRate: taxRate ?? this.taxRate,
      tipRate: tipRate ?? this.tipRate,
    );
  }

  /// The amounts these extras add to [subtotal], leaving out those that are
  /// zero.
  ///
  /// The discount comes off first. Service and tip are charged on what
  /// remains, and tax on what remains plus the service charge.
  List<Adjustment> adjustmentsFor(int subtotal) {
    final discounted = subtotal - discount.clamp(0, subtotal);
    final service = _portion(discounted, serviceRate);

    return [
      Adjustment(AdjustmentKind.discount, discounted - subtotal),
      Adjustment(AdjustmentKind.service, service, rate: serviceRate),
      Adjustment(
        AdjustmentKind.tax,
        _portion(discounted + service, taxRate),
        rate: taxRate,
      ),
      Adjustment(
        AdjustmentKind.tip,
        _portion(discounted, tipRate),
        rate: tipRate,
      ),
    ].where((adjustment) => adjustment.amount != 0).toList();
  }

  static int _portion(int amount, int rate) => (amount * rate / 100000).round();

  @override
  List<Object?> get props => [discount, serviceRate, taxRate, tipRate];
}

enum AdjustmentKind {
  discount('Discount'),
  service('Service'),
  tax('Tax'),
  tip('Tip');

  const AdjustmentKind(this.label);

  final String label;
}

class Adjustment extends Equatable {
  const Adjustment(this.kind, this.amount, {this.rate});

  final AdjustmentKind kind;

  /// Minor units; negative for a discount.
  final int amount;

  /// The rate behind [amount], when it was calculated from one.
  final int? rate;

  @override
  List<Object?> get props => [kind, amount, rate];
}
