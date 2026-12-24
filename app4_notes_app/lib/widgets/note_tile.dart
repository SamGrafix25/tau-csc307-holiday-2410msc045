import 'package:flutter/material.dart';

import '../models/note.dart';

class NoteTile extends StatelessWidget {
  const NoteTile({
    super.key,
    required this.note,
    required this.onTap,
    required this.onToggle,
    required this.onDelete,
  });

  final Note note;
  final VoidCallback onTap;
  final ValueChanged<bool> onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final date = MaterialLocalizations.of(context)
        .formatMediumDate(note.updatedAt);
    final colors = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      color: note.isTask
          ? colors.secondaryContainer
          : colors.surfaceContainerHighest,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
        onTap: onTap,
        leading: note.isTask
            ? Checkbox(
                value: note.isDone,
                onChanged: (value) => onToggle(value ?? false),
              )
            : Icon(Icons.sticky_note_2_outlined, color: colors.primary),
        title: Text(
          note.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            decoration: note.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          note.body.isEmpty ? date : '${note.body}\n$date',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          tooltip: 'Delete',
          icon: const Icon(Icons.delete_outline),
          onPressed: onDelete,
        ),
      ),
    );
  }
}