# Progressive Input Stack Demo

A Flutter demo showcasing a smooth, animated, and Progressive Input Stack UI pattern. This pattern guides users through a multi-step form by visually stacking previous input fields behind the current active field, providing context without clutter.

## Features

- **Animated Stacking**: Seamless transition animations (scaling, fading, and positioning) between active and previous fields.

- **Top-Consistent Display**: Ensures previous fields always stack above the active field, creating a clean, consistent visual depth.

- **Focus Management**: Correctly handles FocusNode to automatically bring up the keyboard for text/number fields upon navigation.

- **Keyboard Toolbar Integration**: Provides "Previous," "Next," and "Done" controls above the native keyboard for easy navigation.

- **Generic Field Handling**: Uses a generic InputField model to support different input types (Text, Toggle, Dropdown) within the same stacking logic.

## Screenshots

![Screenshot 1](/assets/images/1.png)
![Screenshot 2](/assets/images/2.png)
![Screenshot 3](/assets/images/3.png)
![Screenshot 4](/assets/images/4.png)

## Video Demo

![Watch the video](/assets/videos/video1.gif)

## Key Implementation Detail

The smooth stacking effect is managed within **`progressive_input_stack.dart`** by correctly calculating the vertical offset for previous cards:

```dart
// The key calculation for previous cards (where i < current)
final visualStackPosition = offsetFromCurrent.abs(); 

// Calculate vertical offset to push the card UP
final double verticalOffset = visualStackPosition * (cardSpacing + 5.0); 

// The 'top' position is calculated by subtracting the offset from the base active position
top: activeCardTop - verticalOffset,
```

This formula ensures that as a card moves further back in the index (higher visualStackPosition), it receives a proportionally larger negative vertical offset, correctly placing it higher on the screen and behind the cards added later in the list.

## LICENSE

This project is licensed under the MIT License - see the [LICENSE]([LICENSE](https://github.com/PiusSunday/input_stacks?tab=MIT-1-ov-file)) file for details.
