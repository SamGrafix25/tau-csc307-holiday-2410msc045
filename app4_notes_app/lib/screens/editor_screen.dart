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

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: _title,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) => (value ?? '').trim().isEmpty
                    ? 'Enter a title'
                    : null,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('This is a task'),
                value: _isTask,
                onChanged: (value) => setState(() => _isTask = value),
              ),
              TextFormField(
                controller: _body,
                decoration: const InputDecoration(labelText: 'Details'),
                minLines: 6,
                maxLines: null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}