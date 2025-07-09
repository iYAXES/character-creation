import 'package:flutter/material.dart';

class CharacterButton extends StatelessWidget {
  const CharacterButton(this.character, {super.key});

  final String character;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [Text(character)],
        ),
      ),
    );
  }
}
