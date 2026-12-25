import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:split_receipt/helpers/receipt_text.dart';
import 'package:split_receipt/helpers/widget_image.dart';
import 'package:split_receipt/models/bill.dart';

/// Shares a picture of the receipt behind [receiptKey], with the amounts as
/// text.
class ShareButton extends StatefulWidget {
  const ShareButton({super.key, required this.bill, required this.receiptKey});

  final Bill bill;

  /// Key of the [RepaintBoundary] around the receipt.
  final GlobalKey receiptKey;

  @override
  State<ShareButton> createState() => _ShareButtonState();
}

class _ShareButtonState extends State<ShareButton> {
  bool _isSharing = false;

  Future<void> _share() async {
    final messenger = ScaffoldMessenger.of(context);
    final background = Theme.of(context).scaffoldBackgroundColor;
    // iPads show the share sheet as a popover that points at the button.
    final button = context.findRenderObject()! as RenderBox;
    final origin = button.localToGlobal(Offset.zero) & button.size;
    final boundary =
        widget.receiptKey.currentContext!.findRenderObject()!
            as RenderRepaintBoundary;

    setState(() => _isSharing = true);
    try {
      final png = await capturePng(boundary, background: background);
      await SharePlus.instance.share(
        ShareParams(
          text: receiptText(widget.bill),
          files: [XFile.fromData(png, mimeType: 'image/png')],
          fileNameOverrides: const ['receipt.png'],
          sharePositionOrigin: origin,
        ),
      );
    } on Exception catch (error) {
      debugPrint('Sharing the receipt failed: $error');
      messenger.showSnackBar(
        const SnackBar(
          content: Text('The receipt could not be shared. Try again.'),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: _isSharing ? null : _share,
      child: const Text('Share'),
    );
  }
}
