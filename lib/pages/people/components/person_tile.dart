import 'package:material_ui/material_ui.dart';
import 'package:split_receipt/components/app_surface.dart';
import 'package:split_receipt/components/person_avatar.dart';
import 'package:split_receipt/models/person.dart';

class PersonTile extends StatefulWidget {
  const PersonTile({
    super.key,
    required this.person,
    required this.label,
    required this.placeholder,
    required this.onRenamed,
    required this.onRemove,
  });

  final Person person;
  final String label;
  final String placeholder;
  final ValueChanged<String> onRenamed;

  /// Null when this person cannot be removed.
  final VoidCallback? onRemove;

  @override
  State<PersonTile> createState() => _PersonTileState();
}

class _PersonTileState extends State<PersonTile> {
  late final _name = TextEditingController(text: widget.person.name);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppSurface(
      padding: const EdgeInsets.fromLTRB(16, 6, 4, 6),
      child: Row(
        children: [
          PersonAvatar(name: widget.label),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _name,
              onChanged: widget.onRenamed,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.done,
              style: Theme.of(context).textTheme.titleMedium,
              decoration: InputDecoration(
                hintText: widget.placeholder,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Remove ${widget.label}',
            onPressed: widget.onRemove,
            icon: const Icon(Icons.close),
          ),
        ],
      ),
    );
  }
}
