import 'package:flutter/material.dart';

class ToggleButton extends StatefulWidget {
  final List<String> options;
  final ValueChanged<int> onSelected;

  const ToggleButton({
    super.key,
    required this.options,
    required this.onSelected,
  });

  @override
  State<ToggleButton> createState() => _ToggleButtonState();
}

class _ToggleButtonState extends State<ToggleButton> {
  int activeIndex = 0; // Default first button is active

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: widget.options
          .asMap()
          .entries
          .map((entry) => _buildButton(entry.value, entry.key))
          .toList(),
    );
  }

  Widget _buildButton(String text, int index) {
    bool isActive = activeIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          activeIndex = index;
        });
        widget.onSelected(index);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: TextStyle(
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                fontSize: 20,
                color: isActive ? Colors.blueGrey : Colors.black
              ),
            ),
            const SizedBox(height: 4),
            if (isActive)
              Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: isActive ? Colors.blueGrey : Colors.black,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}