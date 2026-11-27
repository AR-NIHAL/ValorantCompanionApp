import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'practice_progress.dart';
import 'practice_setup.dart';

class PracticeSessionScreen extends ConsumerStatefulWidget {
  const PracticeSessionScreen({
    super.key,
    required this.agent,
    required this.map,
    required this.setups,
  });

  final PracticeAgent agent;
  final PracticeMap map;
  final List<PracticeSetup> setups;

  @override
  ConsumerState<PracticeSessionScreen> createState() =>
      _PracticeSessionScreenState();
}

class _PracticeSessionScreenState extends ConsumerState<PracticeSessionScreen> {
  static const _accent = Color(0xFFF4D46C);

  int _index = 0;
  int _gotIt = 0;
  bool _revealed = false;
  bool _saving = false;
  bool _saveFailed = false;

  Future<void> _recordResult(PracticeResult result) async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _saveFailed = false;
    });

    try {
      await ref
          .read(practiceProgressProvider(widget.agent).notifier)
          .record(widget.setups[_index], result);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _saveFailed = true;
      });
      return;
    }

    if (!mounted) return;
    setState(() {
      if (result == PracticeResult.gotIt) _gotIt++;
      _index++;
      _revealed = false;
      _saving = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.setups.length;
    final finished = _index == total;
    final setup = finished ? null : widget.setups[_index];
    return PopScope(
      canPop: !_saving,
      child: Scaffold(
        appBar: AppBar(
          title: Text('${widget.agent.name} · ${widget.map.label}'),
        ),
        body: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: ListView(
                key: ValueKey(setup?.id ?? 'summary'),
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                children: [
                  LinearProgressIndicator(
                    value: _index / total,
                    color: _accent,
                    semanticsLabel: 'Setups completed',
                  ),
                  const SizedBox(height: 18),
                  if (setup == null) ...[
                    Text(
                      'Session complete',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$_gotIt got it · ${total - _gotIt} to practice again',
                    ),
                    const SizedBox(height: 6),
                    const Text('Your progress is saved on this device.'),
                    const SizedBox(height: 20),
                    FilledButton(
                      style: _actionStyle,
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Back to maps'),
                    ),
                  ] else ...[
                    Text('Setup ${_index + 1} of $total'),
                    const SizedBox(height: 6),
                    Text(
                      setup.title,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      setup.goal,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 18),
                    if (_revealed) ...[
                      _SetupAnswer(setup: setup),
                      const SizedBox(height: 16),
                      if (_saveFailed) ...[
                        const Text(
                          'Couldn’t save your result. Choose it again to retry.',
                        ),
                        const SizedBox(height: 8),
                      ],
                      FilledButton(
                        style: _actionStyle,
                        onPressed: _saving
                            ? null
                            : () => _recordResult(PracticeResult.gotIt),
                        child: Text(_saving ? 'Saving…' : 'Got it'),
                      ),
                      OutlinedButton(
                        onPressed: _saving
                            ? null
                            : () => _recordResult(PracticeResult.practiceAgain),
                        child: const Text('Practice again'),
                      ),
                    ] else ...[
                      const Text(
                        'Reveal the placements to learn the setup, or try it '
                        'from memory in a custom game first.',
                        style: TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        style: _actionStyle,
                        onPressed: () => setState(() => _revealed = true),
                        icon: const Icon(Icons.visibility_outlined),
                        label: const Text('Reveal setup'),
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  ButtonStyle get _actionStyle => FilledButton.styleFrom(
    backgroundColor: _accent,
    foregroundColor: const Color(0xFF242014),
  );
}

class _SetupAnswer extends StatelessWidget {
  const _SetupAnswer({required this.setup});

  final PracticeSetup setup;

  @override
  Widget build(BuildContext context) {
    final headingStyle = Theme.of(context).textTheme.titleMedium;
    final details = [
      for (final placement in setup.placements)
        (placement.ability, placement.location),
      ('Where to play', setup.holdPosition),
      ('Check the setup', setup.check),
    ];

    return Card(
      color: const Color(0xFF182633),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (index, (label, description)) in details.indexed) ...[
              if (index > 0) const Divider(height: 24),
              Text(label, style: headingStyle),
              const SizedBox(height: 4),
              Text(description),
            ],
          ],
        ),
      ),
    );
  }
}
