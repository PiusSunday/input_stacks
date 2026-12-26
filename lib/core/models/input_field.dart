import 'package:material_ui/material_ui.dart';

enum InputFieldType { text, toggle, dropdown, date, number }

class InputField {
  final String id;
  final String label;
  final InputFieldType type;
  final ValueNotifier<dynamic> value;
  final Map<String, dynamic>? config;

  InputField({
    required this.id,
    required this.label,
    required this.type,
    dynamic initialValue,
    this.config,
  }) : value = ValueNotifier(initialValue);

  void dispose() {
    value.dispose();
  }
}
