import 'package:material_ui/material_ui.dart';

import '../../core/models/input_field.dart';

class ToggleInputField extends StatelessWidget {
  final InputField field;

  const ToggleInputField({super.key, required this.field});

  @override
  Widget build(BuildContext context) {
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  field.label,
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Switch(
                value: value as bool,
                onChanged: (newValue) => field.value.value = newValue,
                activeThumbColor: Colors.white,
                activeTrackColor: Colors.black,
                thumbColor: WidgetStateProperty.all(Colors.white),
                trackColor: WidgetStateProperty.resolveWith<Color?>(
                  (states) {
                    if (states.contains(WidgetState.selected)) {
                      return Colors.black;
                    }
                    return Colors.grey.shade600;
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
