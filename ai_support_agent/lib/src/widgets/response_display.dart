import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/ai_response.dart';

class ResponseDisplay extends StatelessWidget {
  final AIResponse response;

  const ResponseDisplay({required this.response});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Summary', style: headerStyle),
        Text(response.summary),

        SizedBox(height: 10),
        Text('Priority', style: headerStyle),
        Text(response.priority.toUpperCase(), style: TextStyle(
          color: response.priority == 'high' ? Colors.red : Colors.green,
        )),

        SizedBox(height: 10),
        Text('Helpful Notes', style: headerStyle),
        Text(response.helpfulNotes),

        SizedBox(height: 10),
        Text('Related Skills', style: headerStyle),
        Wrap(
          spacing: 6,
          children: response.relatedSkills
              .map((skill) => Chip(label: Text(skill)))
              .toList(),
        ),
      ],
    );
  }

  TextStyle get headerStyle =>
      TextStyle(fontWeight: FontWeight.bold, fontSize: 16);
}
