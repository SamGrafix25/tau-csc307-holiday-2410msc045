import 'package:flutter/material.dart';

import '../models/note.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key, this.note});

  final Note? note;

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.note?.title);
  late final _body = TextEditingController(text: widget.note?.body);
  late bool _isTask = widget.note?.isTask ?? false;
  late DateTime? _due = widget.note?.dueDate;

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _due ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null && mounted) setState(() => _due = picked);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final now = DateTime.now();
    Navigator.pop(
      context,
      Note(
        id: widget.note?.id ?? now.microsecondsSinceEpoch.toString(),
        title: _title.text.trim(),
        body: _body.text.trim(),
        updatedAt: now,
        isTask: _isTask,
        isDone: _isTask && (widget.note?.isDone ?? false),
        dueDate: _isTask ? _due : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ideas = _isTask
        ? ['Finish assignment', 'Buy data', 'Push to GitHub']
        : ['Design inspiration', 'Portfolio ideas', 'Brain dump'];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'New entry' : 'Edit entry'),
        actions: [
          IconButton(
            tooltip: 'Save',
            icon: const Icon(Icons.check),
            onPressed: _save,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TextFormField(
                    controller: _title,
                    decoration: InputDecoration(
                      hintText: _isTask
                          ? 'What needs doing?'
                          : 'Give your note a title',
                    ),
                    validator: (value) =>
                        (value ?? '').trim().isEmpty ? 'Enter a title' : null,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final idea in ideas)
                        ActionChip(
                          label: Text(idea),
                          shape: const StadiumBorder(),
                          onPressed: () => _title.text = idea,
                        ),
                    ],
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('This is a task'),
                    value: _isTask,
                    onChanged: (value) => setState(() => _isTask = value),
                  ),
                  if (_isTask)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.event),
                      title: Text(
                        _due == null
                            ? 'Add a deadline'
                            : 'Due ${MaterialLocalizations.of(context).formatMediumDate(_due!)}',
                      ),
                      onTap: _pickDate,
                      trailing: _due == null
                          ? null
                          : IconButton(
                              tooltip: 'Remove deadline',
                              icon: const Icon(Icons.close),
                              onPressed: () => setState(() => _due = null),
                            ),
                    ),
                  TextFormField(
                    controller: _body,
                    decoration: InputDecoration(
                      hintText: _isTask
                          ? 'Add steps or a reminder…'
                          : 'Write your thoughts, links or ideas…',
                    ),
                    minLines: 6,
                    maxLines: null,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
