import 'package:character_creation/models/skills.dart';
import 'package:character_creation/models/stats.dart';
import 'package:character_creation/models/vocation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Character with Stats {
  final String id;
  final String name;
  final String slogan;
  final Vocation vocation;
  final Set<Skill> skills = {};
  bool _isFav = false;

  Character({
    required this.id,
    required this.name,
    required this.slogan,
    required this.vocation,
  });

  //update skills
  void updateSkills(Skill skill) {
    skills.clear();
    skills.add(skill);
  }

  //Toggle isFav
  void toggleIsFav() {
    _isFav = !_isFav;
  }

  bool get isFav => _isFav;

  //
  //To firebaseStore
  Map<String, dynamic> toFirebaseStore() {
    return {
      "name": name,
      "slogan": slogan,
      "vocation": vocation.toString(),
      "skills": skills.map((skil) => skil.id).toList(),
      "points": points,
      "isFav": isFav,
      "stats": statsAsMap,
    };
  }

  //From FirebaseStore
  factory Character.fromFirebaseStore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    final data = snapshot.data()!;

    Character character = Character(
      id: snapshot.id,
      name: data['name'],
      slogan: data['slogan'],
      vocation: Vocation.values.firstWhere(
        (voca) => voca.toString() == data['vocation'],
      ),
    );

    //Skills
    for (String id in data['skills']) {
      Skill skill = allSKills.firstWhere((skil) => skil.id == id);
      character.updateSkills(skill);
    }

    //isFav
    if (data["isFav"] == true) {
      character.toggleIsFav();
    }

    character.setStats(points: data['points'], stats: data['stats']);

    return character;

    //Stats
  }
}

////
// List<Character> characters = [
//   Character(
//     id: '1',
//     name: 'Thursday',
//     slogan: 'This is a new hero',
//     vocation: Vocation.ninja,
//   ),
//   Character(
//     id: '2',
//     name: 'fri',
//     slogan: 'this is test char',
//     vocation: Vocation.raider,
//   ),
//   Character(
//     id: '3',
//     name: 'skibi',
//     slogan: 'this another test char',
//     vocation: Vocation.wizard,
//   ),
//   Character(
//     id: '4',
//     name: 'bane',
//     slogan: 'this a test char',
//     vocation: Vocation.junkie,
//   ),
// ];
