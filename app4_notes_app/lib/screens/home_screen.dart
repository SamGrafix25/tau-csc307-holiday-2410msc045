import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/note_storage.dart';
import '../widgets/note_tile.dart';
import 'editor_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _storage = NoteStorage();
  List<Note> _notes = [];
  String _query = '';
  String _filter = 'All';
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      _notes = await _storage.load();
    } catch (_) {
      _failed = true;
    }
    if (mounted) setState(() => _loading = false);
  }

  void _update(VoidCallback change) {
    setState(change);
    _storage.save(_notes);
  }

  Future<void> _openEditor([Note? note]) async {
    final result = await Navigator.push<Note>(
      context,
      MaterialPageRoute(builder: (_) => EditorScreen(note: note)),
    );
    if (result == null || !mounted) return;
    _update(() {
      _notes.removeWhere((n) => n.id == result.id);
      _notes.insert(0, result);
    });
  }

  void _delete(Note note) {
    final index = _notes.indexOf(note);
    _update(() => _notes.removeAt(index));
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: const Text('Entry deleted'),
          showCloseIcon: true,
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              if (!mounted) return;
              _update(() => _notes.insert(index.clamp(0, _notes.length), note));
            },
          ),
        ),
      );
  }

  Widget _header() {
    final tasks = _notes.where((n) => n.isTask).toList();
    final done = tasks.where((n) => n.isDone).length;
    final left = tasks.length - done;
    final headline = tasks.isEmpty
        ? 'What’s on\nyour mind?'
        : left == 0
            ? 'All tasks\ndone!'
            : '$left ${left == 1 ? 'task' : 'tasks'}\nto go';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Notes & Tasks 📌',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Color(0xFFFF7A59),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          headline,
          style: const TextStyle(
            fontSize: 44,
            height: 1.05,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.5,
          ),
        ),
        if (tasks.isNotEmpty) ...[
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: done / tasks.length,
            minHeight: 10,
            borderRadius: BorderRadius.circular(10),
            color: const Color(0xFFFF7A59),
          ),
        ],
      ],
    );
  }

  Widget _board() {
    final visible = _notes
        .where((n) =>
            n.matches(_query) &&
            (_filter == 'All' || n.isTask == (_filter == 'Tasks')))
        .toList();

    if (visible.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 64),
        child: Text(
          _notes.isEmpty
              ? 'Your board is empty. Tap New entry to pin something.'
              : 'Nothing to show here.',
          textAlign: TextAlign.center,
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, size) {
        final count = size.maxWidth >= 700
            ? 3
            : size.maxWidth >= 320
                ? 2
                : 1;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var column = 0; column < count; column++)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = column; i < visible.length; i += count)
                      _tile(visible[i]),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _tile(Note note) => NoteTile(
        key: ValueKey(note.id),
        note: note,
        onTap: () => _openEditor(note),
        onDelete: () => _delete(note),
        onToggle: (done) => _update(() {
          _notes[_notes.indexOf(note)] = note.copyWith(isDone: done);
        }),
      );

  Widget _content() {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_failed) {
      return const Center(child: Text('Could not load your saved entries.'));
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 96),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _header(),
              const SizedBox(height: 24),
              TextField(
                decoration: const InputDecoration(
                  hintText: 'Search your board',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (value) => setState(() => _query = value),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  for (final name in ['All', 'Notes', 'Tasks'])
                    ChoiceChip(
                      label: Text(name),
                      shape: const StadiumBorder(),
                      showCheckmark: false,
                      selected: _filter == name,
                      onSelected: (_) => setState(() => _filter = name),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              _board(),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _content()),
      floatingActionButton: _loading || _failed
          ? null
          : FloatingActionButton.extended(
              onPressed: _openEditor,
              icon: const Icon(Icons.add),
              label: const Text('New entry'),
            ),
    );
  }
}