import 'package:character_creation/models/character.dart';
import 'package:character_creation/screens/profile/heart.dart';
import 'package:character_creation/screens/profile/skill_list.dart';
import 'package:character_creation/screens/profile/stats_list.dart';
import 'package:character_creation/services/character_store.dart';
import 'package:character_creation/theme/styled_button.dart';
import 'package:character_creation/theme/text_style.dart';
import 'package:character_creation/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: StyledTitle(character.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  color: AppColors.secondaryColor.withValues(alpha: 0.4),
                  width: double.infinity,
                  child: Row(
                    children: [
                      Hero(
                        tag: character.id,
                        child: Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              image: AssetImage(
                                'assets/img/vocations/${character.vocation.image}',
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            StyledTitle(character.vocation.title),
                            StyledText(character.vocation.description),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: Heart(character: character),
                ),
              ],
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withValues(alpha: .15),
                      blurRadius: 0,
                      offset: Offset(0, 4), // x, y
                    ),
                  ],
                  color: AppColors.secondaryColor.withValues(alpha: .45),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StyledHeadline('slogan'),
                    StyledText(character.slogan),
                    SizedBox(height: 5),
                    StyledHeadline('ability'),
                    StyledText(character.vocation.ability),
                    SizedBox(height: 5),
                    StyledHeadline('weapon'),
                    StyledText(character.vocation.weapon),
                  ],
                ),
              ),
            ),

            Container(
              alignment: Alignment.center,
              child: Column(
                children: [StatsList(character), SkillList(character)],
              ),
            ),
            StyledButton(
              onPressed: () async {
                final saves = await Provider.of<CharacterStore>(
                  context,
                  listen: false,
                ).updateToScreen(character);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    showCloseIcon: true,
                    backgroundColor: AppColors.secondaryColor,
                    content: StyledHeadline(
                      saves ? 'Changes saved' : 'no saved changes',
                    ),
                    duration: Duration(seconds: 2),
                    closeIconColor: AppColors.text,
                  ),
                );
              },
              child: StyledText('save'),
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
