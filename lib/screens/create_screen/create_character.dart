import 'package:character_creation/models/character.dart';
import 'package:character_creation/models/vocation.dart';
import 'package:character_creation/screens/create_screen/vocation_card.dart';

import 'package:character_creation/services/character_store.dart';
import 'package:character_creation/theme/styled_button.dart';
import 'package:character_creation/theme/text_style.dart';
import 'package:character_creation/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

var uuid = const Uuid();

class CreateCharacter extends StatefulWidget {
  const CreateCharacter({super.key});

  @override
  State<CreateCharacter> createState() => _CreateCharacterState();
}

class _CreateCharacterState extends State<CreateCharacter> {
  //
  Vocation selectedVocation = Vocation.ninja;
  void updateVocation(Vocation vocation) {
    setState(() {
      selectedVocation = vocation;
    });
  }

  final _formKey = GlobalKey<FormState>();

  final _characterName = TextEditingController();
  final _characterSlogan = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: StyledTitle('create')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            child: Column(
              children: [
                Center(child: StyledHeadline('Welcome')),
                Center(child: StyledText('create your own character')),
                SizedBox(height: 20),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _characterName,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.person_2),
                          label: StyledText('name'),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter a character name";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        controller: _characterSlogan,
                        //keyboardType: TextInputType.multiline,
                        //textInputAction: TextInputAction.newline,
                        maxLines: 1,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.message),
                          label: StyledText('slogan'),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter your slogan";
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 20),
                      Center(
                        child: Icon(
                          Icons.attribution_rounded,
                          size: 30,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      Center(child: StyledText('pick your character-vocation')),
                      SizedBox(height: 10),
                      VocationCard(
                        vocation: Vocation.ninja,
                        selected: selectedVocation == Vocation.ninja,
                        onTap: updateVocation,
                      ),
                      VocationCard(
                        vocation: Vocation.raider,
                        selected: selectedVocation == Vocation.raider,
                        onTap: updateVocation,
                      ),
                      VocationCard(
                        vocation: Vocation.wizard,
                        selected: selectedVocation == Vocation.wizard,
                        onTap: updateVocation,
                      ),
                      VocationCard(
                        vocation: Vocation.junkie,
                        selected: selectedVocation == Vocation.junkie,
                        onTap: updateVocation,
                      ),

                      StyledButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            final newCharacter = Character(
                              id: uuid.v4(),
                              name: _characterName.text.trim(),
                              slogan: _characterSlogan.text.trim(),
                              vocation: selectedVocation,
                            );

                            //
                            Provider.of<CharacterStore>(
                              context,
                              listen: false,
                            ).addCharacter(newCharacter);

                            //Fetch for screen

                            _formKey.currentState!.reset();

                            Navigator.pop(context);
                          }
                        },
                        child: StyledText('create'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
