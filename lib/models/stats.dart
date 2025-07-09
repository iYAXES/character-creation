mixin Stats {
  int _points = 10;

  int _attack = 10;
  int _defense = 10;
  int _health = 10;
  int _skill = 10;

  //Un-privately points
  int get points => _points;

  //Stats as Map
  Map<String, int> get statsAsMap => {
        'attack': _attack,
        'health': _health,
        'defense': _defense,
        'skill': _skill,
      };

//Stats as LIST of Map
  List<Map<String, String>> get statsAsFormattedList => [
        {'title': 'attack', 'value': _attack.toString()},
        {'title': 'health', 'value': _health.toString()},
        {'title': 'defense', 'value': _defense.toString()},
        {'title': 'skill', 'value': _skill.toString()},
      ];

//Increase Stats Function
  void increaseStat(String stat) {
    if (_points > 0) {
      if (stat == 'attack') {
        _attack++;
      }
      if (stat == 'defense') {
        _defense++;
      }
      if (stat == 'health') {
        _health++;
      }
      if (stat == 'skill') {
        _skill++;
      }
      _points--;
    }
  }

//Decrease Stats Function
  void decreaseStat(String stat) {
    if (stat == 'attack' && _attack > 5) {
      _attack--;
      _points++;
    }
    if (stat == 'defense' && _defense > 5) {
      _defense--;
      _points++;
    }
    if (stat == 'health' && _health > 5) {
      _health--;
      _points++;
    }
    if (stat == 'skill' && _skill > 5) {
      _skill--;
      _points++;
    }
  }

  void setStats({required int points, required Map<String, dynamic> stats}) {
    _points = points;

    _attack = stats['attack'];
    _defense = stats['defense'];
    _health = stats['health'];
    _skill = stats['skill'];
  }
}
