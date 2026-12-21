import 'package:flutter/material.dart';

import '../logic/cgpa_calculator.dart';

class CgpaScreen extends StatefulWidget {
  const CgpaScreen({super.key});

  @override
  State<CgpaScreen> createState() => _CgpaScreenState();
}

class _CgpaScreenState extends State<CgpaScreen>
    with AutomaticKeepAliveClientMixin<CgpaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _unitsController = TextEditingController();
  final List<Course> _courses = [];
  String _grade = 'A';

  @override
  void dispose() {
    _nameController.dispose();
    _unitsController.dispose();
    super.dispose();
  }

  void _addCourse() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _courses.add(
        Course(
          name: _nameController.text.trim(),
          units: int.parse(_unitsController.text.trim()),
          grade: _grade,
        ),
      );
    });
    _nameController.clear();
    _unitsController.clear();
    _formKey.currentState!.reset();
  }

  void _removeCourse(int index) {
    setState(() => _courses.removeAt(index));
  }

  // Keep the tab's state alive when switching tabs.
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final scheme = Theme.of(context).colorScheme;
    final cgpa = CgpaCalculator.cgpa(_courses);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(
                  labelText: 'Course code / name',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Enter the course name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _unitsController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Units',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) {
                        final units = int.tryParse((v ?? '').trim());
                        if (units == null) return 'Enter a whole number';
                        if (units < 1 || units > 10) return 'Use 1 to 10';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Grade',
                        border: OutlineInputBorder(),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _grade,
                          isExpanded: true,
                          items: [
                            for (final g in CgpaCalculator.gradePoints.keys)
                              DropdownMenuItem(value: g, child: Text(g)),
                          ],
                          onChanged: (v) {
                            if (v != null) setState(() => _grade = v);
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _addCourse,
                  icon: const Icon(Icons.add),
                  label: const Text('Add course'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Card(
          color: scheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your CGPA (5.0 scale)',
                  style: TextStyle(color: scheme.onPrimaryContainer),
                ),
                const SizedBox(height: 4),
                Text(
                  cgpa.toStringAsFixed(2),
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: scheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  _courses.isEmpty
                      ? 'Add a course to begin'
                      : '${CgpaCalculator.totalUnits(_courses)} total units - '
                          '${CgpaCalculator.classification(cgpa)}',
                  style: TextStyle(color: scheme.onPrimaryContainer),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        for (var i = 0; i < _courses.length; i++)
          Card(
            child: ListTile(
              title: Text(_courses[i].name),
              subtitle: Text(
                '${_courses[i].units} units - Grade ${_courses[i].grade}',
              ),
              trailing: IconButton(
                tooltip: 'Remove course',
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _removeCourse(i),
              ),
            ),
          ),
      ],
    );
  }
}
