import 'package:flutter/material.dart';
import 'package:seepco_house/Screens/Profile/profile_screen.dart';
import 'package:seepco_house/models/character.dart';
import 'package:seepco_house/shared/styled_text.dart';
import 'package:seepco_house/theme.dart';

class CharacterCard extends StatelessWidget {
  const CharacterCard({super.key, required this.character});

  final Character character;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Row(
          children: [
            Hero(
              tag: character.id.toString(),
              child: Image.asset(
                'assets/img/vocations/${character.vocation.image}',
                width: 80,
              ),
            ),
            SizedBox(
              width: 20,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StyledHeading(character.name),
                StyledText(character.vocation.name),
              ],
            ),
            Expanded(child: SizedBox()),
            IconButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProfileScreen(character: character),
                      ));
                },
                icon: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: AppColors.textColor,
                )),
          ],
        ),
      ),
    );
  }
}
