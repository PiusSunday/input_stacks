import 'package:material_ui/material_ui.dart';

import '../core/components/keyboard_toolbar.dart';
import '../core/models/input_field.dart';
import '../widgets/progressive_input_stack.dart';
import '../widgets/navigation_controls.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final ValueNotifier<int> currentIndex;
  late final List<InputField> fields;
  final FocusNode textFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    currentIndex = ValueNotifier(0);

    fields = [
      InputField(
        id: 'name',
        label: 'Full Name',
        type: InputFieldType.text,
        initialValue: '',
        config: {
          'placeholder': 'Friend\'s Name',
          'keyboardType': TextInputType.name,
        },
      ),
      InputField(
        id: 'email',
        label: 'Email Address',
        type: InputFieldType.text,
        initialValue: '',
        config: {
          'placeholder': 'Friend\'s Email',
          'keyboardType': TextInputType.emailAddress,
        },
      ),
      InputField(
        id: 'reminder',
        label: 'Send a reminder in 5 days',
        type: InputFieldType.toggle,
        initialValue: false,
      ),
      InputField(
        id: 'country',
        label: 'Country',
        type: InputFieldType.dropdown,
        initialValue: null,
        config: {
          'items': ['Algeria', 'Germany', "Nigeria", "Palestine", 'USA'],
        },
      ),
    ];
  }

  @override
  void dispose() {
    currentIndex.dispose();
    textFocusNode.dispose();
    for (var field in fields) {
      field.dispose();
    }
    super.dispose();
  }

  void _navigateToNext() {
    if (currentIndex.value < fields.length - 1) {
      currentIndex.value++;
      if (fields[currentIndex.value].type == InputFieldType.text) {
        Future.delayed(const Duration(milliseconds: 260), () {
          textFocusNode.requestFocus();
        });
      } else {
        FocusScope.of(context).unfocus();
      }
    }
  }

  void _navigateToPrevious() {
    if (currentIndex.value > 0) {
      currentIndex.value--;
      if (fields[currentIndex.value].type == InputFieldType.text) {
        Future.delayed(const Duration(milliseconds: 320), () {
          textFocusNode.requestFocus();
        });
      } else {
        FocusScope.of(context).unfocus();
      }
    }
  }

  void _handleDone() {
    // Validate all fields
    bool allValid = true;
    for (var field in fields) {
      if (field.type == InputFieldType.text &&
          field.value.value.toString().isEmpty) {
        allValid = false;
        break;
      }
    }

    if (allValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invitation sent successfully!')),
      );
      // Navigate back or clear form
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all required fields')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Invite a friend',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                // Input Stack
                ProgressiveInputStack(
                  fields: fields,
                  currentIndex: currentIndex,
                  textFocusNode: textFocusNode,
                  height: 130,
                ),

                // Navigation Controls
                ValueListenableBuilder<int>(
                  valueListenable: currentIndex,
                  builder: (context, index, _) {
                    return NavigationControls(
                      currentIndex: index,
                      totalFields: fields.length,
                      onPrevious: _navigateToPrevious,
                      onNext: _navigateToNext,
                      onDone: _handleDone,
                    );
                  },
                ),
              ],
            ),

            // Keyboard Toolbar
            ValueListenableBuilder<int>(
              valueListenable: currentIndex,
              builder: (context, index, _) {
                return KeyboardToolbar(
                  onPrevious: index > 0 ? _navigateToPrevious : null,
                  onNext: index < fields.length - 1 ? _navigateToNext : null,
                  onDone: _handleDone,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
