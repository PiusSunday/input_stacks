import 'package:material_ui/material_ui.dart';

class KeyboardToolbar extends StatelessWidget {
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback? onDone;

  const KeyboardToolbar({super.key, this.onPrevious, this.onNext, this.onDone});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(15)),
        border: Border.all(color: Colors.grey.shade400, width: 0.1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: onPrevious,
                icon: Icon(
                  Icons.keyboard_arrow_up,
                  color: onPrevious != null ? Colors.blueAccent[400] : Colors.grey[400],
                  size: 40,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              IconButton(
                onPressed: onNext,
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: onNext != null ?  Colors.blueAccent[400] : Colors.grey[400],
                  size: 40,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ],
          ),
          TextButton(
            onPressed: () {
              FocusScope.of(context).unfocus();
              onDone?.call();
            },
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20),
            ),
            child: Text(
              'Done',
              style: TextStyle(
                color: Colors.blueAccent[400],
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
