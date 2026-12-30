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

  static const _ink = Color(0xFF17161F);
  static const _papers = [
    Color(0xFFFFD966),
    Color(0xFFFFB3C7),
    Color(0xFFA8E6CF),
    Color(0xFFB8C9FF),
    Color(0xFFFFC49B),
  ];

  @override
  Widget build(BuildContext context) {
    final paper = _papers[(int.parse(note.id) ~/ 1000) % _papers.length];
    final localizations = MaterialLocalizations.of(context);
    final date = localizations.formatShortMonthDay(note.updatedAt);
    final due = note.dueDate;
    final overdue =
        due != null &&
        !note.isDone &&
        due.isBefore(DateUtils.dateOnly(DateTime.now()));

    return Padding(
      padding: const EdgeInsets.all(6),
      child: Material(
        color: note.isDone ? paper.withAlpha(140) : paper,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(6),
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 8, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  note.title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _ink,
                    fontSize: 19,
                    height: 1.2,
                    fontWeight: FontWeight.w800,
                    decoration: note.isDone ? TextDecoration.lineThrough : null,
                  ),
                ),
                if (note.body.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    note.body,
                    maxLines: 6,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: _ink, height: 1.4),
                  ),
                ],
                if (due != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    '${overdue ? 'Overdue' : 'Due'} '
                    '${localizations.formatShortMonthDay(due)}',
                    style: TextStyle(
                      color: overdue ? const Color(0xFF9B0000) : _ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                Row(
                  children: [
                    if (note.isTask)
                      Checkbox(
                        value: note.isDone,
                        activeColor: _ink,
                        checkColor: paper,
                        side: const BorderSide(color: _ink, width: 2),
                        shape: const CircleBorder(),
                        onChanged: (value) => onToggle(value ?? false),
                      ),
                    Expanded(
                      child: Text(
                        date,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: _ink, fontSize: 12),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Delete',
                      color: _ink,
                      icon: const Icon(Icons.delete_outline, size: 20),
                      onPressed: onDelete,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
