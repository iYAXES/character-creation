import 'package:character_creation/models/character.dart';
import 'package:character_creation/screens/profile/profile_screen.dart';

import 'package:character_creation/theme/text_style.dart';
import 'package:character_creation/theme/theme.dart';
import 'package:flutter/material.dart';

class CharacterCard extends StatelessWidget {
  const CharacterCard({super.key, required this.character});

  final Character character;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Hero(
              tag: character.id,
              child: Image.asset(
                'assets/img/vocations/${character.vocation.image}',
                width: 70,
              ),
            ),
            SizedBox(width: 20),
            StyledHeadline(character.name),
            Expanded(child: SizedBox()),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfileScreen(character: character),
                  ),
                );
              },
              icon: Icon(Icons.arrow_forward_ios),
              color: AppColors.primaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
