import 'package:flutter/material.dart';
import 'package:seepco_house/models/character.dart';
import 'package:seepco_house/models/skills.dart';
import 'package:seepco_house/shared/styled_text.dart';
import 'package:seepco_house/theme.dart';

class SkillList extends StatefulWidget {
  const SkillList(this.character, {super.key});
  final Character character;
  @override
  State<SkillList> createState() => _SkillListState();
}

class _SkillListState extends State<SkillList> {
  late List<Skill> availableSkill;
  late Skill selectedSkill;

  @override
  void initState() {
    availableSkill = allSkills.where(
      (skil) {
        return skil.vocation == widget.character.vocation;
      },
    ).toList();

    if (widget.character.skills.isEmpty) {
      selectedSkill = availableSkill[0];
    }
    if (widget.character.skills.isNotEmpty) {
      selectedSkill = widget.character.skills.first;
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.secondaryColor.withOpacity(.6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            StyledHeading('choose an active skill'),
            StyledText('Skill are unique to your vocation'),
            SizedBox(
              height: 20,
            ),
            Row(
              children: availableSkill.map(
                (skill) {
                  return Expanded(
                    child: Container(
                      color: skill == selectedSkill
                          ? AppColors.highlightColor
                          : Colors.transparent,
                      padding: EdgeInsets.all(3),
                      margin: EdgeInsets.all(5),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            widget.character.updateSkill(skill);
                            selectedSkill = skill;
                          });
                        },
                        child: Image.asset(
                          'assets/img/skills/${skill.image}',
                          width: 70,
                        ),
                      ),
                    ),
                  );
                },
              ).toList(),
            ),
            SizedBox(
              height: 10,
            ),
            StyledText(selectedSkill.name)
          ],
        ),
      ),
    );
  }
}
