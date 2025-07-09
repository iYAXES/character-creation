import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seepco_house/Screens/Home/character_card.dart';
import 'package:seepco_house/Screens/Create/create.dart';
import 'package:seepco_house/services/character_store.dart';
import 'package:seepco_house/shared/styled_button.dart';
import 'package:seepco_house/shared/styled_text.dart';
import 'package:seepco_house/theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    Provider.of<CharacterStore>(context, listen: false).fetchCharacter();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: StyledTitle('your character'),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        child: Column(
          children: [
            Expanded(child:
                Consumer<CharacterStore>(builder: (context, values, child) {
              return ListView.builder(
                itemCount: values.characters.length,
                itemBuilder: (context, index) {
                  return Dismissible(
                      background: Container(
                        color: AppColors.primaryColor,
                        child: Icon(
                          Icons.delete,
                          size: 30,
                          color: Colors.white,
                        ),
                      ),
                      key: ValueKey(values.characters[index]),
                      onDismissed: (direction) {
                        Provider.of<CharacterStore>(context, listen: false)
                            .deleteCharacter(values.characters[index]);
                      },
                      child:
                          CharacterCard(character: values.characters[index]));
                },
              );
            })),
            StyledButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (ctx) => CreateScreen(),
                      ));
                },
                child: StyledHeading('create new')),
          ],
        ),
      ),
    );
  }
}
