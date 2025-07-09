import 'package:flutter/material.dart';
import 'package:seepco_house/models/character.dart';
import 'package:seepco_house/shared/styled_text.dart';
import 'package:seepco_house/theme.dart';

class StatsList extends StatefulWidget {
  const StatsList(this.character, {super.key});

  final Character character;
  @override
  State<StatsList> createState() => _StatsListState();
}

class _StatsListState extends State<StatsList> {
  double turns = 0.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          color: AppColors.secondaryColor.withOpacity(.6),
          child: Row(
            children: [
              AnimatedRotation(
                turns: turns,
                duration: Duration(milliseconds: 300),
                child: Icon(
                  Icons.star,
                  color: AppColors.highlightColor,
                ),
              ),
              SizedBox(
                width: 20,
              ),
              StyledText('Stat point available'),
              Expanded(child: SizedBox()),
              StyledHeading('${widget.character.points}')
            ],
          ),
        ),
        Table(
          children: widget.character.statsAsFormattedList.map(
            (stat) {
              return TableRow(
                decoration: BoxDecoration(
                    color: AppColors.secondaryColor.withOpacity(.4)),
                children: [
                  TableCell(
                      verticalAlignment: TableCellVerticalAlignment.middle,
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: StyledHeading('${stat['title']}'),
                      )),
                  TableCell(
                      verticalAlignment: TableCellVerticalAlignment.middle,
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: StyledHeading('${stat['value']}'),
                      )),
                  TableCell(
                      verticalAlignment: TableCellVerticalAlignment.middle,
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            widget.character.increaseStat('${stat['title']}');
                            turns += 0.5;
                          });
                        },
                        icon: Icon(Icons.arrow_upward_rounded),
                        color: AppColors.textColor,
                      )),
                  TableCell(
                      verticalAlignment: TableCellVerticalAlignment.middle,
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            widget.character.decreaseStat('${stat['title']}');
                            turns -= 0.5;
                          });
                        },
                        icon: Icon(Icons.arrow_downward_rounded),
                        color: AppColors.textColor,
                      ))
                ],
              );
            },
          ).toList(),
        ),
        SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
