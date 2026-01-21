import 'package:character_creation/models/character.dart';
import 'package:character_creation/theme/text_style.dart';
import 'package:character_creation/theme/theme.dart';
import 'package:flutter/material.dart';

class StatsList extends StatefulWidget {
  const StatsList(this.character, {super.key});

  final Character character;

  @override
  State<StatsList> createState() => _StatsListState();
}

class _StatsListState extends State<StatsList> {
  double rotation = 0.5;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10),
        Container(
          color: AppColors.secondaryColor,
          padding: EdgeInsets.all(8),
          child: Row(
            children: [
              AnimatedRotation(
                turns: rotation,
                duration: Duration(milliseconds: 300),
                child: Icon(Icons.star, color: AppColors.highlight),
              ),
              SizedBox(width: 20),
              StyledText(' your available points'),
              Expanded(child: SizedBox()),
              StyledHeadline('${widget.character.points}'),
            ],
          ),
        ),

        Table(
          children: widget.character.listStatsAsMap.map((stat) {
            return TableRow(
              decoration: BoxDecoration(
                color: AppColors.secondaryColor.withValues(alpha: 0.3),
              ),
              children: [
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 5,
                    ),
                    child: StyledHeadline(stat['title']),
                  ),
                ),
                //  SizedBox(width: 2),
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 5,
                    ),
                    child: StyledText('${stat['value']}'),
                  ),
                ),
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: IconButton(
                    onPressed: () {
                      setState(() {
                        widget.character.increaseStats(stat['title']);

                        if (widget.character.points > 0) {
                          rotation += 0.5;
                        } else {
                          rotation = 0.0;
                        }
                      });
                    },
                    icon: Icon(Icons.arrow_upward_rounded),
                  ),
                ),
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.middle,
                  child: IconButton(
                    onPressed: () {
                      setState(() {
                        widget.character.decreaseStats(stat['title']);

                        final value = stat['value'];
                        if (value > 5) {
                          rotation -= 0.5;
                        } else {
                          rotation = 0.0;
                        }
                      });
                    },
                    icon: Icon(Icons.arrow_downward_rounded),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}
