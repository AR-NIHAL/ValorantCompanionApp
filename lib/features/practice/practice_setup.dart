enum PracticeMap {
  bind('Bind'),
  haven('Haven');

  const PracticeMap(this.label);

  final String label;
}

enum PracticeRole {
  controller('Controller'),
  duelist('Duelist'),
  initiator('Initiator'),
  sentinel('Sentinel');

  const PracticeRole(this.label);

  final String label;
}

class PracticeAgent {
  const PracticeAgent({
    required this.id,
    required this.name,
    required this.role,
    required this.setups,
  });

  final String id;
  final String name;
  final PracticeRole role;
  final List<PracticeSetup> setups;
}

class PracticeSetup {
  const PracticeSetup({
    required this.id,
    required this.map,
    required this.title,
    required this.goal,
    required this.placements,
    required this.holdPosition,
    required this.check,
  });

  final String id;
  final PracticeMap map;
  final String title;
  final String goal;
  final List<({String ability, String location})> placements;
  final String holdPosition;
  final String check;
}
