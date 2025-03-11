import 'package:flutter/material.dart';

class AlfaTextField extends StatefulWidget {
  final Color borderColor;
  final String errorMsg;
  final String placeholder;
  final ValueChanged<String> onTextChanged;
  final bool? protected;

  const AlfaTextField({
    super.key,
    required this.borderColor,
    required this.errorMsg,
    required this.placeholder,
    required this.onTextChanged,
    this.protected,
  });

  @override
  State<AlfaTextField> createState() => AlfaTextFieldState();
}

class AlfaTextFieldState extends State<AlfaTextField> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          obscureText: widget.protected ?? false,
          controller: _controller,
          onChanged: (text) {
            widget.onTextChanged(text);
          },
          decoration: InputDecoration(
            hintText: widget.placeholder,
            filled: true,
            fillColor: Colors.grey[100], // Faint grey background
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: widget.borderColor, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: widget.borderColor, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: widget.borderColor, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: widget.borderColor, width: 2),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            widget.errorMsg,
            style: const TextStyle(color: Colors.red, fontSize: 12),
          ),
        ),
      ],
    );
  }
}
