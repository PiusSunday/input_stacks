import 'package:material_ui/material_ui.dart';

import '../../core/models/input_field.dart';

class DropdownInputField extends StatelessWidget {
  final InputField field;

  const DropdownInputField({super.key, required this.field});

  @override
  Widget build(BuildContext context) {
    final items = field.config?['items'] as List<String>? ?? [];

    return ValueListenableBuilder<dynamic>(
      valueListenable: field.value,
      builder: (context, value, _) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.shade300, width: 2),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value as String?,
              dropdownColor: Colors.white,
              hint: Text(
                'Select ${field.label}',
                style: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              isExpanded: true,
              icon: const Icon(Icons.arrow_drop_down, color: Colors.black87),
              style: const TextStyle(fontSize: 16, color: Colors.black87),
              onChanged: (newValue) => field.value.value = newValue,
              items: items.map<DropdownMenuItem<String>>((String item) {
                return DropdownMenuItem<String>(value: item, child: Text(item));
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}
