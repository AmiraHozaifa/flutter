import 'package:flutter/material.dart';

class AlfaPrimaryBtn extends StatefulWidget {
  
  final String btnText;
  final void Function()? onPressed;

  const AlfaPrimaryBtn({super.key, required this.btnText, this.onPressed});

  @override
  State<AlfaPrimaryBtn> createState() => _AlfaPrimaryBtnState();
}

class _AlfaPrimaryBtnState extends State<AlfaPrimaryBtn> {

  @override
  Widget build(BuildContext context) {
    return FilledButton(
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        disabledBackgroundColor: Colors.grey[200],
                        backgroundColor: Colors.blue,
                      ),
                      onPressed: widget.onPressed,
                      child: Text(widget.btnText),
                    );
  }
}