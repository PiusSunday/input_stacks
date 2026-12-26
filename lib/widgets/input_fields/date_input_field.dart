import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../core/models/input_field.dart';

class DateInputField extends StatelessWidget {
  final InputField field;

  const DateInputField({super.key, required this.field});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<dynamic>(
      valueListenable: field.value,
      builder: (context, value, _) {
        final dateValue = value as DateTime?;
        final displayText = dateValue != null
            ? DateFormat('MMM dd, yyyy').format(dateValue)
            : null;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(15),
          ),
          child: GestureDetector(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: dateValue ?? DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
              );
              if (picked != null) {
                field.value.value = picked;
              }
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  displayText ?? 'Select ${field.label}',
                  style: TextStyle(
                    fontSize: 16,
                    color: displayText != null
                        ? Colors.black87
                        : Colors.grey[600],
                  ),
                ),
                Icon(Icons.calendar_today, color: Colors.grey[700], size: 20),
              ],
            ),
          ),
        );
      },
    );
  }
}
