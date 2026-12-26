import 'package:material_ui/material_ui.dart';

class NavigationControls extends StatelessWidget {
  final int currentIndex;
  final int totalFields;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback? onDone;

  const NavigationControls({
    super.key,
    required this.currentIndex,
    required this.totalFields,
    this.onPrevious,
    this.onNext,
    this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    final isFirstField = currentIndex == 0;
    final isLastField = currentIndex == totalFields - 1;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Back Button
        Center(
          child: AnimatedOpacity(
            opacity: isFirstField ? 0.0 : 1.0,
            duration: const Duration(milliseconds: 200),
            child: AnimatedScale(
              scale: isFirstField ? 0.8 : 1.0,
              duration: const Duration(milliseconds: 200),
              child: IconButton(
                onPressed: isFirstField ? null : onPrevious,
                icon: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.black,
                    size: 30,
                  ),
                ),
              ),
            ),
          ),
        ),

        // Next/Done Button
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          child: GestureDetector(
            onTap: isLastField ? onDone : onNext,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 15,
              ),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isLastField)
                    const Icon(Icons.check, color: Colors.white, size: 30)
                  else
                    const SizedBox.shrink(),
                  if (isLastField) const SizedBox(width: 5),
                  Text(
                    isLastField ? 'Done' : 'Next',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (!isLastField) const SizedBox(width: 5),
                  if (!isLastField)
                    const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 30,
                    )
                  else
                    const SizedBox.shrink(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
