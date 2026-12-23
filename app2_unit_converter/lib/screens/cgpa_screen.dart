import 'package:flutter/material.dart';

import '../logic/cgpa_calculator.dart';
import '../models/course.dart';

class CgpaScreen extends StatefulWidget {
  const CgpaScreen({super.key});

  @override
  State<CgpaScreen> createState() => _CgpaScreenState();
}

class _CgpaScreenState extends State<CgpaScreen>
    with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final List<Course> _courses = [Course()];
  double? _result;

  @override
  bool get wantKeepAlive => true;

  // Any change makes the old result out of date
  void _update(VoidCallback change) {
    setState(() {
      change();
      _result = null;
    });
  }

  void _calculate() {
    if (_formKey.currentState!.validate()) {
      setState(() => _result = calculateCgpa(_courses));
    }
  }

  Widget _courseCard(Course course) {
    return Card(
      key: ObjectKey(course),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Course code'),
              onChanged: (text) => _update(() => course.code = text),
              validator: (text) =>
                  (text ?? '').trim().isEmpty ? 'Enter a course code' : null,
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: const InputDecoration(labelText: 'Units'),
                    keyboardType: TextInputType.number,
                    onChanged: (text) => _update(
                      () => course.units = int.tryParse(text.trim()) ?? 0,
                    ),
                    validator: (text) {
                      final units = int.tryParse((text ?? '').trim());
                      if (units == null || units < 1 || units > 6) {
                        return 'Use 1 to 6';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InputDecorator(
                    decoration: const InputDecoration(labelText: 'Grade'),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: course.grade,
                        isDense: true,
                        isExpanded: true,
                        items: [
                          for (final grade in gradePoints.keys)
                            DropdownMenuItem(value: grade, child: Text(grade)),
                        ],
                        onChanged: (grade) =>
                            _update(() => course.grade = grade!),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Remove course',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: _courses.length == 1
                      ? null
                      : () => _update(() => _courses.remove(course)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                for (final course in _courses) _courseCard(course),
                OutlinedButton.icon(
                  onPressed: () => _update(() => _courses.add(Course())),
                  icon: const Icon(Icons.add),
                  label: const Text('Add course'),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: _calculate,
                  child: const Text('Calculate CGPA'),
                ),
                const SizedBox(height: 24),
                if (_result != null)
                  Text(
                    'CGPA: ${_result!.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
