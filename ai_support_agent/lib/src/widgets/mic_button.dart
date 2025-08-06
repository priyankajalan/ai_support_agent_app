import 'package:avatar_glow/avatar_glow.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MicButton extends StatelessWidget {
  final VoidCallback onPressedDown;
  final VoidCallback onReleased;
  final bool isListening;

  const MicButton({
    required this.onPressedDown,
    required this.onReleased,
    required this.isListening,
  });

  @override
  Widget build(BuildContext context) {
    return AvatarGlow(
      animate: isListening,
      glowColor: Colors.blue,
      duration: Duration(milliseconds: 2000),
      repeat: true,
      child: GestureDetector(
        onTapDown: (_) => onPressedDown(),
        onTapUp: (_) => onReleased(),
        onTapCancel: onReleased,
        child: CircleAvatar(
          radius: 30,
          backgroundColor: Colors.blue,
          child: Icon(Icons.mic, color: Colors.white),
        ),
      ),
    );
  }
}
