import 'package:character_creation/screens/create_screen/create_character.dart';
import 'package:character_creation/screens/home/character_card.dart';
import 'package:character_creation/services/character_store.dart';
import 'package:character_creation/theme/styled_button.dart';
import 'package:character_creation/theme/text_style.dart';
import 'package:character_creation/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<CharacterStore>(context, listen: false).fetchToHome();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: StyledTitle('Character Creation')),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          children: [
            Expanded(
              child: Consumer<CharacterStore>(
                builder: (context, value, child) {
                  if (value.isLoading) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    );
                  }
                  if (value.characters.isEmpty) {
                    return Center(child: Text('No Character available'));
                  }
                  return ListView.builder(
                    itemCount: value.characters.length,
                    itemBuilder: (context, index) {
                      return CharacterCard(character: value.characters[index]);
                    },
                  );
                },
              ),
            ),

            StyledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CreateCharacter()),
                );
              },
              child: StyledText('create new'),
            ),
          ],
        ),
      ),
    );
  }
}
