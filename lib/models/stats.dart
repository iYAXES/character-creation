mixin Stats {
  int _points = 10;
  int _defense = 10;
  int _attack = 10;
  int _health = 10;
  int _special = 10;

  //make POINTS available
  int get points => _points;

  //Map available Globally
  Map<String, dynamic> get statsAsMap => {
    "defense": _defense,
    "attack": _attack,
    "health": _health,
    "special": _special,
  };

  //List of Map
  List<Map<String, dynamic>> get listStatsAsMap => [
    {"title": "defense", "value": _defense},
    {"title": "attack", "value": _attack},
    {"title": "health", "value": _health},
    {"title": "special", "value": _special},
  ];

  //Function to increase STATS
  void increaseStats(String stats) {
    if (_points > 0) {
      if (stats == "defense") {
        _defense++;
        _points--;
      }
      if (stats == "attack") {
        _attack++;
        _points--;
      }
      if (stats == "health") {
        _health++;
        _points--;
      }
      if (stats == "special") {
        _special++;
        _points--;
      }
    }
  }

  //Function to decrease STATS
  void decreaseStats(String stats) {
    if (stats == "defense" && _defense > 5) {
      _defense--;
      _points++;
    }
    if (stats == "attack" && _attack > 5) {
      _attack--;
      _points++;
    }
    if (stats == "health" && _health > 5) {
      _health--;
      _points++;
    }
    if (stats == "special" && _special > 5) {
      _special--;
      _points++;
    }
  }

  //
  setStats({required int points, required Map<String, dynamic> stats}) {
    _points = points;

    _defense = stats['defense'];
    _attack = stats['attack'];
    _health = stats['health'];
    _special = stats['special'];
  }
}
