import 'package:character_creation/models/character.dart';
import 'package:character_creation/services/character_service.dart';
import 'package:flutter/material.dart';

class CharacterStore extends ChangeNotifier {
  //for loading screen
  bool isLoading = true;
  final List<Character> _characters = [];

  //make characters available globally

  List get characters => _characters;

  Future<void> addCharacter(Character character) async {
    await CharacterService.addToStore(character);

    _characters.add(character);
    notifyListeners();
  }

  //Fetch for the home screen
  void fetchToHome() async {
    isLoading = true;
    notifyListeners();
    //
    _characters.clear();
    final snapshot = await CharacterService.fetchFromStore();
    for (var doc in snapshot.docs) {
      _characters.add(doc.data());
    }

    isLoading = false;
    notifyListeners();
  }

  //update to screen
  Future<bool> updateToScreen(Character character) async {
    await CharacterService.updateStore(character);

    notifyListeners();
    return true;
  }
}
