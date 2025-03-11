import 'package:flutter/material.dart';

class ShadedSheet extends StatelessWidget {

  final Widget child;

  const ShadedSheet({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(24),
                      topRight: const Radius.circular(24)),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black
                          .withAlpha((0.2 * 255).toInt()), // Shadow color
                      blurRadius: 10, // Softness of the shadow
                      spreadRadius: 0, // How much the shadow spreads
                      offset: Offset(0, -2), // Moves the shadow upwards
                    ),
                  ],
                ),
                child: child
    );
  }
}