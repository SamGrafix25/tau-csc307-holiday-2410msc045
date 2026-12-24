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

  Widget _buildList() {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_failed) {
      return const Center(child: Text('Could not load your saved entries.'));
    }
    final visible = _notes
        .where((n) =>
            n.matches(_query) &&
            (_filter == 'All' || n.isTask == (_filter == 'Tasks')))
        .toList();
    if (visible.isEmpty) {
      return Center(
        child: Text(_notes.isEmpty
            ? 'No entries yet. Tap New entry to add one.'
            : 'Nothing to show here.'),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 88),
      itemCount: visible.length,
      itemBuilder: (context, i) {
        final note = visible[i];
        return NoteTile(
          key: ValueKey(note.id),
          note: note,
          onTap: () => _openEditor(note),
          onDelete: () => _delete(note),
          onToggle: (done) => _update(() {
            _notes[_notes.indexOf(note)] = note.copyWith(isDone: done);
          }),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notes and tasks')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: [
                  TextField(
                    decoration: const InputDecoration(
                      hintText: 'Search',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: (value) => setState(() => _query = value),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final name in ['All', 'Notes', 'Tasks'])
                        ChoiceChip(
                          label: Text(name),
                          selected: _filter == name,
                          onSelected: (_) => setState(() => _filter = name),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Expanded(child: _buildList()),
                ],
              ),
            ),
          ),
        ),
      ),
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