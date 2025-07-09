import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:seepco_house/models/skills.dart';
import 'package:seepco_house/models/stats.dart';
import 'package:seepco_house/models/vocation.dart';

class Character with Stats {
  final String name;
  final String id;
  final String slogan;
  bool _isFav = false;
  final Vocation vocation;
  final Set<Skill> skills = {};

  Character(
      {required this.name,
      required this.slogan,
      required this.id,
      required this.vocation});

//Use isFav globally
  get isFav => _isFav;

  //Toggle Favourite Character
  void toggleIsfav() {
    _isFav = !_isFav;
  }

  //Update Skills Funtion
  void updateSkill(Skill skill) {
    skills.clear();
    skills.add(skill);
  }

//Character Data to the Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'slogan': slogan,
      'vocation': vocation.toString(),
      'isFav': _isFav,
      'points': points,
      'stats': statsAsMap,
      'skills': skills.map((skil) => skil.id).toList(),
    };
  }

//Character Data from the Firestore
  factory Character.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> snapshot,
      SnapshotOptions? options) {
    //Store the snapshots in Data variable
    final data = snapshot.data()!;

    Character character = Character(
        name: data['name'],
        slogan: data['slogan'],
        id: snapshot.id,
        vocation: Vocation.values.firstWhere(
          (voca) => voca.toString() == data['vocation'],
        ));

    //Set up skill data from the firestore
    for (String id in data['skills']) {
      Skill skill = allSkills.firstWhere(
        (skil) => skil.id == id,
      );
      character.updateSkill(skill);
    }

    //set Stats Data from the Firestore
    character.setStats(points: data['points'], stats: data['stats']);

    //Set isFavourite Data
    if (data['isFav'] == true) {
      character.toggleIsfav();
    }
    return character;
  }
}
