import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seepco_house/Screens/Create/vocation_card.dart';
import 'package:seepco_house/Screens/Home/home.dart';
import 'package:seepco_house/models/character.dart';
import 'package:seepco_house/models/vocation.dart';
import 'package:seepco_house/services/character_store.dart';
import 'package:seepco_house/shared/styled_button.dart';
import 'package:seepco_house/shared/styled_text.dart';
import 'package:seepco_house/theme.dart';
import 'package:uuid/uuid.dart';

var uuid = const Uuid();

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final _nameController = TextEditingController();
  final _sloganController = TextEditingController();

  Vocation selectedVocation = Vocation.junkie;

  void updateSelection(Vocation vocation) {
    setState(() {
      selectedVocation = vocation;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _sloganController.dispose();
    super.dispose();
  }

  void createCharacter() {
    if (_nameController.text.trim().isEmpty) {
      showDialog(
        context: context,
        builder: (ctx) {
          return AlertDialog(
            backgroundColor: AppColors.secondaryColor,
            title: StyledHeading('Missing character name'),
            content: StyledText('Every great character deserve a great name'),
            actionsAlignment: MainAxisAlignment.center,
            actions: [
              StyledButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                  },
                  child: StyledHeading('close'))
            ],
          );
        },
      );
      return;
    }
    if (_sloganController.text.trim().isEmpty) {
      showDialog(
        context: context,
        builder: (ctx) {
          return AlertDialog(
            backgroundColor: AppColors.secondaryColor,
            title: StyledHeading('Missing character slogan'),
            content: StyledText('Remember to add a catchy slogan..'),
            actionsAlignment: MainAxisAlignment.center,
            actions: [
              StyledButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                  },
                  child: StyledHeading('close'))
            ],
          );
        },
      );
      return;
    }
    Provider.of<CharacterStore>(context, listen: false).addCharacter(Character(
        name: _nameController.text.trim(),
        slogan: _sloganController.text.trim(),
        id: uuid.v4(),
        vocation: selectedVocation));

    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => HomeScreen(),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: StyledTitle('character creation'),
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 20,
            ),
            child: Column(
              children: [
                Center(
                  child: Icon(
                    Icons.code,
                    color: AppColors.primaryColor,
                  ),
                ),
                Center(
                  child: StyledHeading('welcome, new player.'),
                ),
                Center(
                  child:
                      StyledText('Create a name & slogan for your character.'),
                ),
                SizedBox(
                  height: 20,
                ),
                TextField(
                  controller: _nameController,
                  style: TextStyle(color: AppColors.textColor),
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.person_2),
                      label: StyledText('Character name')),
                ),
                SizedBox(
                  height: 20,
                ),
                TextField(
                  controller: _sloganController,
                  style: TextStyle(color: AppColors.textColor),
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.message),
                      label: StyledText('Character slogan')),
                ),
                SizedBox(
                  height: 30,
                ),
                Center(
                  child: Icon(
                    Icons.code,
                    color: AppColors.primaryColor,
                  ),
                ),
                Center(
                  child: StyledHeading('choose a vocation'),
                ),
                Center(
                  child: StyledText('This determines your available skills'),
                ),
                SizedBox(
                  height: 20,
                ),
                VocationCard(
                  vocation: Vocation.junkie,
                  onTap: updateSelection,
                  selected: selectedVocation == Vocation.junkie,
                ),
                VocationCard(
                  vocation: Vocation.wizard,
                  onTap: updateSelection,
                  selected: selectedVocation == Vocation.wizard,
                ),
                VocationCard(
                  vocation: Vocation.raider,
                  onTap: updateSelection,
                  selected: selectedVocation == Vocation.raider,
                ),
                VocationCard(
                  vocation: Vocation.ninja,
                  onTap: updateSelection,
                  selected: selectedVocation == Vocation.ninja,
                ),
                SizedBox(
                  height: 10,
                ),
                Icon(
                  Icons.code,
                  color: AppColors.primaryColor,
                ),
                Center(
                  child: StyledHeading('good luck'),
                ),
                Center(
                  child: StyledText('And enjoy the journey...'),
                ),
                SizedBox(
                  height: 10,
                ),
                StyledButton(
                    onPressed: () {
                      createCharacter();
                    },
                    child: StyledHeading('create character')),
                SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
