import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seepco_house/Screens/Profile/heart.dart';

import 'package:seepco_house/Screens/Profile/skill_list.dart';
import 'package:seepco_house/Screens/Profile/stats_list.dart';
import 'package:seepco_house/models/character.dart';
import 'package:seepco_house/services/character_store.dart';

import 'package:seepco_house/shared/styled_button.dart';
import 'package:seepco_house/shared/styled_text.dart';
import 'package:seepco_house/theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: StyledHeading(character.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: AppColors.secondaryColor.withOpacity(.5),
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Hero(
                    tag: character.id.toString(),
                    child: Image.asset(
                      'assets/img/vocations/${character.vocation.image}',
                      width: 140,
                      height: 140,
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        StyledHeading(character.vocation.title),
                        StyledText(character.vocation.description),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Heart(character: character),
            SizedBox(
              height: 20,
            ),
            Icon(
              Icons.code,
              color: AppColors.primaryColor,
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Container(
                color: AppColors.secondaryColor.withOpacity(.5),
                width: double.infinity,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StyledHeading('slogan'),
                      StyledText(character.slogan),
                      SizedBox(
                        height: 10,
                      ),
                      StyledHeading('weapon of choice'),
                      StyledText(character.vocation.weapon),
                      SizedBox(
                        height: 10,
                      ),
                      StyledHeading('unique ability'),
                      StyledText(character.vocation.ability),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    StatsList(character),
                    SkillList(character),
                  ],
                ),
              ),
            ),
            StyledButton(
                onPressed: () {
                  Provider.of<CharacterStore>(context, listen: false)
                      .saveCharacter(character);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    backgroundColor: AppColors.secondaryColor,
                    content: StyledHeading('your character is saved'),
                    duration: Duration(seconds: 2),
                    showCloseIcon: true,
                  ));
                },
                child: StyledHeading('save character')),
            SizedBox(
              height: 20,
            )
          ],
        ),
      ),
    );
  }
}
