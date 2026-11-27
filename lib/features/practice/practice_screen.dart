import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'practice_catalog.dart';
import 'practice_progress.dart';
import 'practice_session_screen.dart';
import 'practice_setup.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  static final _punctuation = RegExp(r'[^a-z0-9]');
  String _query = '';

  String _normalize(String value) =>
      value.toLowerCase().replaceAll(_punctuation, '');

  @override
  Widget build(BuildContext context) {
    final agents = practiceAgents
        .where((agent) => _normalize(agent.name).contains(_query))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Agent practice')),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    onChanged: (value) =>
                        setState(() => _query = _normalize(value)),
                    decoration: const InputDecoration(
                      labelText: 'Search agents',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: agents.isEmpty
                        ? const Center(
                            child: Text('No agents match your search.'),
                          )
                        : ListView.builder(
                            keyboardDismissBehavior:
                                ScrollViewKeyboardDismissBehavior.onDrag,
                            itemCount: agents.length,
                            itemBuilder: (context, index) {
                              final agent = agents[index];
                              return ListTile(
                                title: Text(agent.name),
                                subtitle: Text(agent.role.label),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) =>
                                          _PracticeMapsScreen(agent: agent),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PracticeMapsScreen extends ConsumerWidget {
  const _PracticeMapsScreen({required this.agent});

  final PracticeAgent agent;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = practiceProgressProvider(agent);
    final progress = ref.watch(provider);
    return Scaffold(
      appBar: AppBar(title: Text('${agent.name} practice')),
      body: SafeArea(
        child: progress.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Couldn’t load your practice progress.'),
                  TextButton(
                    onPressed: () => ref.invalidate(provider),
                    child: const Text('Try again'),
                  ),
                ],
              ),
            ),
          ),
          data: (progress) => Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                children: [
                  Text(
                    'Choose a map',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Try three setups in a custom game. Setups you mark '
                    'Practice again come first next time.',
                    style: TextStyle(color: Colors.white70),
                  ),
                  for (final map in PracticeMap.values) ...[
                    const SizedBox(height: 16),
                    _MapPracticeCard(
                      agent: agent,
                      map: map,
                      progress: progress,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MapPracticeCard extends StatelessWidget {
  const _MapPracticeCard({
    required this.agent,
    required this.map,
    required this.progress,
  });

  final PracticeAgent agent;
  final PracticeMap map;
  final Map<String, PracticeResult> progress;

  @override
  Widget build(BuildContext context) {
    final setups = practiceQueue(agent, map, progress);
    final gotIt = setups
        .where((setup) => progress[setup.id] == PracticeResult.gotIt)
        .length;

    return Card(
      color: const Color(0xFF182633),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(map.label, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              '$gotIt of ${setups.length} setups marked Got it',
              style: const TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => PracticeSessionScreen(
                    agent: agent,
                    map: map,
                    setups: setups,
                  ),
                ),
              ),
              child: Text('Practice ${map.label}'),
            ),
            const SizedBox(height: 8),
            for (final setup in setups)
              _SetupStatus(title: setup.title, result: progress[setup.id]),
          ],
        ),
      ),
    );
  }
}

class _SetupStatus extends StatelessWidget {
  const _SetupStatus({required this.title, required this.result});

  final String title;
  final PracticeResult? result;

  @override
  Widget build(BuildContext context) {
    final (label, icon, color) = switch (result) {
      PracticeResult.gotIt => (
        'Got it',
        Icons.check_circle_outline,
        const Color(0xFF9DE0BD),
      ),
      PracticeResult.practiceAgain => (
        'Practice again',
        Icons.refresh,
        const Color(0xFFF4D46C),
      ),
      null => ('New', Icons.circle_outlined, Colors.white70),
    };

    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: color),
      title: Text(title),
      subtitle: Text(label, style: TextStyle(color: color)),
    );
  }
}
