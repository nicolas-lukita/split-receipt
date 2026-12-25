import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/theme.dart';

class TransactionTextfield extends StatelessWidget {
  const TransactionTextfield(
      {super.key,
      required this.prefix,
      required this.controller,
      required this.onChanged,
      this.title,
      this.hint,
      required this.keyboardType});
  final Widget prefix;
  final String? title;
  final String? hint;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final Function(String) onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Text(
            title!,
            style: TextStyles.title03.apply(color: Colors.black),
          ),
        const SizedBox(
          height: 4,
        ),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          onChanged: onChanged,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            errorMaxLines: 3,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            hintStyle: TextStyles.body02.apply(color: Colors.grey),
            hintText: hint,
            border: const OutlineInputBorder(
              gapPadding: 4,
            ),
            focusedBorder: OutlineInputBorder(
                gapPadding: 4, borderSide: BorderSide(color: Colors.black)),
            enabledBorder: OutlineInputBorder(
                gapPadding: 4, borderSide: BorderSide(color: Colors.grey)),
            errorBorder: OutlineInputBorder(
                gapPadding: 4, borderSide: BorderSide(color: Colors.red)),
            disabledBorder: OutlineInputBorder(
              gapPadding: 4,
              borderSide: BorderSide(color: Colors.grey),
            ),
            suffixIconConstraints: const BoxConstraints(maxHeight: 24),
            suffixIconColor: Colors.red,
          ),
        ),
        // Container(
        //   decoration: BoxDecoration(
        //     color: Colors.grey[200],
        //     borderRadius: BorderRadius.circular(8),
        //   ),
        //   height: 50,
        //   child: Row(
        //     crossAxisAlignment: CrossAxisAlignment.center,
        //     children: [
        //       Container(
        //         height: 50,
        //         width: 100,
        //         decoration: BoxDecoration(
        //           color: Colors.amber,
        //           borderRadius: BorderRadius.only(
        //             topLeft: Radius.circular(8),
        //             bottomLeft: Radius.circular(8),
        //           ),
        //         ),
        //         padding: const EdgeInsets.symmetric(horizontal: 12),
        //         child: Center(child: prefix),
        //       ),
        //       Expanded(
        //         child: TextField(
        //           keyboardType: TextInputType.number,
        //           controller: controller,
        //           onChanged: onChanged,
        //           decoration: InputDecoration(
        //             border: InputBorder.none,
        //             contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
      ],
    );
  }
}
