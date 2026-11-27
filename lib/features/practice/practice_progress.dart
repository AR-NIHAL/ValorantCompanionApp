import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'practice_setup.dart';

enum PracticeResult { gotIt, practiceAgain }

final practiceProgressProvider =
    AsyncNotifierProvider.family<
      PracticeProgress,
      Map<String, PracticeResult>,
      PracticeAgent
    >(PracticeProgress.new);

class PracticeProgress extends AsyncNotifier<Map<String, PracticeResult>> {
  PracticeProgress(this.agent);

  final PracticeAgent agent;

  // This key format also reads the original Killjoy saves.
  String _key(PracticeSetup setup) => '${agent.id}_practice_v1_${setup.id}';

  @override
  Future<Map<String, PracticeResult>> build() async {
    final preferences = await SharedPreferences.getInstance();
    final progress = <String, PracticeResult>{};
    for (final setup in agent.setups) {
      final saved = preferences.get(_key(setup));
      for (final result in PracticeResult.values) {
        if (saved == result.name) progress[setup.id] = result;
      }
    }
    return progress;
  }

  Future<void> record(PracticeSetup setup, PracticeResult result) async {
    await future;
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(_key(setup), result.name);
    if (!saved) throw StateError('Practice progress could not be saved.');

    if (ref.mounted) {
      state = AsyncData({...state.requireValue, setup.id: result});
    }
  }
}

List<PracticeSetup> practiceQueue(
  PracticeAgent agent,
  PracticeMap map,
  Map<String, PracticeResult> progress,
) {
  final setups = agent.setups.where((setup) => setup.map == map);
  return [
    for (final result in [
      PracticeResult.practiceAgain,
      null,
      PracticeResult.gotIt,
    ])
      ...setups.where((setup) => progress[setup.id] == result),
  ];
}
