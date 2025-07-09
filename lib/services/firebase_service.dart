import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:seepco_house/models/character.dart';

class FirestoreService {
  static final ref =
      FirebaseFirestore.instance.collection('characters').withConverter(
            fromFirestore: Character.fromFirestore,
            toFirestore: (Character character, _) => character.toFirestore(),
          );

  static Future<void> addCharactertoStore(Character character) async {
    await ref.doc(character.id).set(character);
  }

  //Get store data once on starting the app
  static Future<QuerySnapshot<Character>> getCharacterData() {
    return ref.get();
  }

  //Update Data in the Character Store
  static Future<void> updateCharacter(Character character) async {
    await ref.doc(character.id).update({
      'isFav': character.isFav,
      'points': character.points,
      'stats': character.statsAsMap,
      'skills': character.skills
          .map(
            (skill) => skill.id,
          )
          .toList(),
    });
  }

  //Delete Character Data from the Firestore
  static Future<void> removeCharacter(Character character) async {
    await ref.doc(character.id).delete();
  }
}
