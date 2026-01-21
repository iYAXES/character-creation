import 'package:character_creation/models/character.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CharacterService {
  static final ref = FirebaseFirestore.instance
      .collection('character_create')
      .withConverter(
        fromFirestore: Character.fromFirebaseStore,
        toFirestore: (Character character, _) => character.toFirebaseStore(),
      );

  //Add to FirebaseStore
  static Future<void> addToStore(Character character) async {
    await ref.doc(character.id).set(character);
  }

  //Fetch from the Store
  static Future<QuerySnapshot<Character>> fetchFromStore() {
    return ref.get();
  }

  //Update FirbaseStore data
  static Future<void> updateStore(Character character) async {
    final updateData = {
      "stats": character.statsAsMap,
      "points": character.points,
      "skills": character.skills.map((upskil) => upskil.id),
      "isFav": character.isFav,
    };
    await ref.doc(character.id).update(updateData);
  }
}
