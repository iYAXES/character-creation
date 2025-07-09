import 'package:flutter/material.dart';
import 'package:seepco_house/models/character.dart';
import 'package:seepco_house/services/firebase_service.dart';

class CharacterStore extends ChangeNotifier {
  //Creating Temporary Character Datas
  final List<Character> _characters = [];

  //making character global
  get characters => _characters;

  //add Character Function
  void addCharacter(Character character) async {
    await FirestoreService.addCharactertoStore(character);
    //Adding Character to the Homescreen
    _characters.add(character);
    notifyListeners();
  }

  //Fetch Data on Start
  Future<void> fetchCharacter() async {
    if (characters.length == 0) {
      final snapshot = await FirestoreService.getCharacterData();
      for (var doc in snapshot.docs) {
        _characters.add(doc.data());
      }
      notifyListeners();
    }
  }

  //Make changes to the Firebase Store
  Future<void> saveCharacter(Character character) async {
    await FirestoreService.updateCharacter(character);
    return;
  }

  //Delete Character Record from the App
  Future<void> deleteCharacter(Character character) async {
    await FirestoreService.removeCharacter(character);

    _characters.remove(character);
    notifyListeners();
  }
}
