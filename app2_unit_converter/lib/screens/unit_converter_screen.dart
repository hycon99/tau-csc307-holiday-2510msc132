import 'package:flutter/material.dart';

import '../logic/unit_converter.dart';
import '../utils/format.dart';

class UnitConverterScreen extends StatefulWidget {
  const UnitConverterScreen({super.key});

  @override
  State<UnitConverterScreen> createState() => _UnitConverterScreenState();
}

class _UnitConverterScreenState extends State<UnitConverterScreen>
    with AutomaticKeepAliveClientMixin<UnitConverterScreen> {
  final TextEditingController _controller = TextEditingController(text: '1');

  late String _category = UnitConverter.categories.first;
  late String _from = UnitConverter.unitsOf(_category)[0];
  late String _to = UnitConverter.unitsOf(_category)[1];

  String? _error;
  String _result = '';

  @override
  void initState() {
    super.initState();
    _recalculate();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _recalculate() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      _error = null;
      _result = '';
      return;
    }
    final value = double.tryParse(text);
    if (value == null) {
      _error = 'Enter a valid number';
      _result = '';
      return;
    }
    if (_category != 'Temperature' && value < 0) {
      _error = 'Value cannot be negative';
      _result = '';
      return;
    }
    _error = null;
    _result = formatNumber(UnitConverter.convert(_category, _from, _to, value));
  }

  void _selectCategory(String category) {
    setState(() {
      _category = category;
      final units = UnitConverter.unitsOf(category);
      _from = units[0];
      _to = units[1];
      _recalculate();
    });
  }

  void _swap() {
    setState(() {
      final tmp = _from;
      _from = _to;
      _to = tmp;
      _recalculate();
    });
  }

  Widget _unitPicker(
    String label,
    String value,
    ValueChanged<String> onChanged,
  ) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: [
            for (final u in UnitConverter.unitsOf(_category))
              DropdownMenuItem(
                value: u,
                child: Text(u, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: (v) {
            if (v == null) return;
            setState(() {
              onChanged(v);
              _recalculate();
            });
          },
        ),
      ),
    );
  }

  // Keep the tab's state alive when switching tabs.
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final c in UnitConverter.categories)
              ChoiceChip(
                label: Text(c),
                selected: c == _category,
                onSelected: (_) => _selectCategory(c),
              ),
          ],
        ),
        const SizedBox(height: 20),
        TextField(
          controller: _controller,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          decoration: InputDecoration(
            labelText: 'Value',
            border: const OutlineInputBorder(),
            errorText: _error,
          ),
          onChanged: (_) => setState(_recalculate),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _unitPicker('From', _from, (v) => _from = v),
            ),
            IconButton(
              tooltip: 'Swap units',
              onPressed: _swap,
              icon: const Icon(Icons.swap_horiz),
            ),
            Expanded(
              child: _unitPicker('To', _to, (v) => _to = v),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Card(
          color: scheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Result',
                  style: TextStyle(color: scheme.onPrimaryContainer),
                ),
                const SizedBox(height: 8),
                Text(
                  _result.isEmpty ? '--' : '$_result $_to',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: scheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
