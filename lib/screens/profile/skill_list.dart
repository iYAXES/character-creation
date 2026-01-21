import 'package:character_creation/models/character.dart';
import 'package:character_creation/models/skills.dart';
import 'package:character_creation/theme/text_style.dart';
import 'package:character_creation/theme/theme.dart';
import 'package:flutter/material.dart';

class SkillList extends StatefulWidget {
  const SkillList(this.character, {super.key});

  final Character character;
  @override
  State<SkillList> createState() => _SkillListState();
}

class _SkillListState extends State<SkillList> {
  late List<Skill> availableSkills;
  late Skill selectedSkill;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    availableSkills = allSKills
        .where((skil) => skil.vocation == widget.character.vocation)
        .toList();

    if (widget.character.skills.isEmpty) {
      selectedSkill = availableSkills[0];
    }

    if (widget.character.skills.isNotEmpty) {
      selectedSkill = widget.character.skills.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 16),
          Center(child: StyledHeadline('Choose an active skill')),
          Center(child: StyledText('skill are unique to vocation')),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: availableSkills.map((skills) {
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      widget.character.updateSkills(skills);
                      selectedSkill = skills;
                    });
                  },
                  child: Container(
                    color: skills == selectedSkill
                        ? AppColors.highlight
                        : Colors.transparent,
                    margin: EdgeInsets.only(right: 4),
                    padding: EdgeInsets.all(3),
                    child: Image.asset(
                      'assets/img/skills/${skills.image}',
                      width: 60,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
