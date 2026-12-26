import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../core/models/input_field.dart';

class TextInputField extends StatefulWidget {
  final InputField field;
  final FocusNode? focusNode;

  const TextInputField({super.key, required this.field, this.focusNode});

  @override
  State<TextInputField> createState() => _TextInputFieldState();
}

class _TextInputFieldState extends State<TextInputField> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(
      text: widget.field.value.value as String,
    );
    widget.field.value.addListener(_onValueChanged);
  }

  @override
  void dispose() {
    widget.field.value.removeListener(_onValueChanged);
    controller.dispose();
    super.dispose();
  }

  void _onValueChanged() {
    if (controller.text != widget.field.value.value) {
      controller.text = widget.field.value.value as String;
    }
  }

  TextInputType _getKeyboardType() {
    if (widget.field.config?['keyboardType'] != null) {
      return widget.field.config!['keyboardType'] as TextInputType;
    }

    switch (widget.field.type) {
      case InputFieldType.number:
        return TextInputType.number;
      case InputFieldType.text:
      default:
        return TextInputType.text;
    }
  }

  List<TextInputFormatter>? _getInputFormatters() {
    if (widget.field.type == InputFieldType.number) {
      return [FilteringTextInputFormatter.digitsOnly];
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300, width: 2),
      ),
      child: TextField(
        focusNode: widget.focusNode,
        controller: controller,
        onChanged: (text) => widget.field.value.value = text,
        decoration: InputDecoration(
          hintText:
              widget.field.config?['placeholder'] ??
              'Enter ${widget.field.label}',
          border: InputBorder.none,
          hintStyle: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: const TextStyle(
          fontSize: 20,
          color: Colors.black,
          fontWeight: FontWeight.w600,
        ),
        keyboardType: _getKeyboardType(),
        inputFormatters: _getInputFormatters(),
      ),
    );
  }
}
