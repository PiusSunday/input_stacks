// progressive_input_stack.dart

import 'package:material_ui/material_ui.dart';
import '../core/models/input_field.dart';
import 'input_fields/text_input_field.dart';
import 'input_fields/toggle_input_field.dart';
import 'input_fields/dropdown_input_field.dart';

class ProgressiveInputStack extends StatelessWidget {
  final List<InputField> fields;
  final ValueNotifier<int> currentIndex;
  final FocusNode textFocusNode;
  final double height;

  const ProgressiveInputStack({
    super.key,
    required this.fields,
    required this.currentIndex,
    required this.textFocusNode,
    this.height = 200,
  });

  Widget _buildFieldWidget(InputField field, bool isActive, FocusNode? focus) {
    switch (field.type) {
      case InputFieldType.text:
      case InputFieldType.number:
        return TextInputField(
          key: ValueKey(field.id),
          field: field,
          focusNode: focus,
        );
      case InputFieldType.toggle:
        return ToggleInputField(key: ValueKey(field.id), field: field);
      case InputFieldType.dropdown:
        return DropdownInputField(key: ValueKey(field.id), field: field);
      default:
        return Container(
          key: ValueKey(field.id),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(child: Text('Unsupported field type: ${field.type}')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    const double cardSpacing = 5.0; // Space between stacked cards
    const double activeCardTop = 40.0; // Position of the active card from top

    return SizedBox(
      height: height,
      child: ValueListenableBuilder<int>(
        valueListenable: currentIndex,
        builder: (context, current, _) {
          List<Widget> stackChildren = [];

          // 1. Add all previous cards (stacked ABOVE the active card)
          // This loop is core to ensure consistent stacking above the current card.
          for (int i = 0; i < current; i++) {
            final field = fields[i];
            final offsetFromCurrent = i - current; // e.g., -1, -2, -3

            // This is the card's position in the visual stack (1st prev, 2nd prev, etc.)
            final visualStackPosition = offsetFromCurrent.abs();

            // Only show the most recent previous cards to keep the UI clean
            if (visualStackPosition > 3) continue;

            // Define the visual transformation based on stack position
            // The further back the card is (higher visualStackPosition), the smaller and higher it appears.
            final double verticalOffset =
                visualStackPosition * (cardSpacing + 5.0);
            final double scaleFactor = 1.0 - (visualStackPosition * 0.04);
            final double opacity = 1.0 - (visualStackPosition * 0.2);

            stackChildren.add(
              AnimatedPositioned(
                key: ValueKey('field_${field.id}'),
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeInOut,
                top: activeCardTop - verticalOffset,
                left: 0,
                right: 0,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 220),
                  opacity: opacity,
                  child: IgnorePointer(
                    ignoring: true,
                    child: AnimatedScale(
                      scale: scaleFactor,
                      duration: const Duration(milliseconds: 320),
                      curve: Curves.easeInOut,
                      child: _buildFieldWidget(field, false, null),
                    ),
                  ),
                ),
              ),
            );
          }

          // 2. Add the current active card (on top of the previous cards)
          final activeField = fields[current];
          stackChildren.add(
            AnimatedPositioned(
              key: ValueKey('field_${activeField.id}'),
              duration: const Duration(milliseconds: 320),
              curve: Curves.easeInOut,
              // Stays at the bottom visual position (activeCardTop)
              top: activeCardTop,
              left: 0,
              right: 0,
              child: AnimatedScale(
                scale: 1.0,
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeInOut,
                child: _buildFieldWidget(
                  activeField,
                  true,
                  (activeField.type == InputFieldType.text ||
                          activeField.type == InputFieldType.number)
                      ? textFocusNode
                      : null,
                ),
              ),
            ),
          );

          // NOTE: The separate logic for current == 0 and the loop for 'future cards' have been removed,
          // as the combined previous card/active card logic handles all states consistently.

          return Stack(clipBehavior: Clip.none, children: stackChildren);
        },
      ),
    );
  }
}
