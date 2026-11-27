import '../practice_setup.dart';

const killjoy = PracticeAgent(
  id: 'killjoy',
  name: 'Killjoy',
  role: PracticeRole.sentinel,
  setups: [
    PracticeSetup(
      id: 'bind-a-lamps',
      map: PracticeMap.bind,
      title: 'Hold A Lamps',
      goal: 'Delay an A Short push that cuts through Lamps (U-Hall).',
      placements: [
        (
          ability: 'Alarmbot',
          location:
              'Hide it on the floor just inside the A Short entrance to '
              'Lamps, tucked against the inside wall.',
        ),
        (
          ability: 'Nanoswarms',
          location:
              'Drop one beside the bot. Place the second inside the far '
              'doorway, where Lamps leads back out onto A Site.',
        ),
      ],
      holdPosition:
          'Stand on the A Site side of Lamps, behind cover by the exit. '
          'Use the first Nanoswarm on the Alarmbot cue and save the second for '
          'players continuing through the hallway.',
      check:
          'Walk from A Short through Lamps. Check that the first swarm covers '
          'the entry and the second covers the exit to site.',
    ),
    PracticeSetup(
      id: 'bind-b-hookah',
      map: PracticeMap.bind,
      title: 'Catch the Hookah drop',
      goal: 'Delay attackers as they drop from B Window (Hookah) onto B Site.',
      placements: [
        (
          ability: 'Alarmbot',
          location:
              'Place it on the B Site floor below the Hookah window, '
              'close to where players land.',
        ),
        (
          ability: 'Nanoswarm',
          location:
              'Drop it on the site side of the landing, where attackers '
              'step after dropping from the window.',
        ),
      ],
      holdPosition:
          'Play from cover at the back of B Site. Trigger the '
          'Nanoswarm once you hear the Alarmbot go off.',
      check:
          'Drop from Hookah in your custom game. Check that the landing and '
          'first step toward site sit inside the swarm.',
    ),
    PracticeSetup(
      id: 'bind-b-long',
      map: PracticeMap.bind,
      title: 'Delay B Long',
      goal: 'Cover the choke where attackers come out of B Garden onto site.',
      placements: [
        (
          ability: 'Alarmbot',
          location:
              'Place it on the B Site side of the B Garden arch, just '
              'past the threshold.',
        ),
        (
          ability: 'Nanoswarms',
          location:
              'Drop one at the foot of the arch and the other a few steps '
              'farther onto site. Leave some overlap between the two areas.',
        ),
      ],
      holdPosition:
          'Stay on B Site behind the central container. Trigger the '
          'first swarm on the bot cue and save the second for a deeper push.',
      check:
          'Walk in from B Garden and check that the swarms cover both the '
          'arch and the first stretch of the path onto site.',
    ),
    PracticeSetup(
      id: 'haven-a-long',
      map: PracticeMap.haven,
      title: 'Watch the A Long entrance',
      goal: 'Get a warning as attackers leave A Long and step onto A Site.',
      placements: [
        (
          ability: 'Turret',
          location:
              'Place it beside the central A Site boxes on the side '
              'facing A Long. Rotate it toward the mouth of A Long and check '
              'that the boxes leave a clear line of sight.',
        ),
        (
          ability: 'Nanoswarm',
          location:
              'Drop it just inside the A Long entrance, tight to a wall '
              'on the site side of the choke.',
        ),
      ],
      holdPosition:
          'Use the back side of the central boxes for cover. Let the '
          'turret give you the first cue, then trigger the swarm as an attacker '
          'crosses the entrance.',
      check:
          'From A Long, check that the turret can see the entry and that '
          'the swarm reaches the path onto site.',
    ),
    PracticeSetup(
      id: 'haven-b-default',
      map: PracticeMap.haven,
      title: 'Deny the B default plant',
      goal: 'Delay a plant next to the large central box on B Site.',
      placements: [
        (
          ability: 'Alarmbot',
          location:
              'Tuck it along the side of the central box closest to the '
              'B entrance from Mid, where attackers wrap around it.',
        ),
        (
          ability: 'Nanoswarms',
          location:
              'Place one beside the central box at the plant spot. Set '
              'the other around the adjacent corner to cover the alternate '
              'plant position against the box.',
        ),
      ],
      holdPosition:
          'Play from the B Site end of A Link. Use the bot as an '
          'early warning and trigger the swarm on the plant sound.',
      check:
          'Stand against each side of the box where you expect a plant. '
          'Check that each intended plant position is covered.',
    ),
    PracticeSetup(
      id: 'haven-c-garage',
      map: PracticeMap.haven,
      title: 'Cover the C Garage exit',
      goal: 'Catch a Garage push while you hold the C Long side of site.',
      placements: [
        (
          ability: 'Alarmbot',
          location:
              'Tuck it against the wall just outside the Garage exit '
              'onto C Site.',
        ),
        (
          ability: 'Nanoswarm',
          location:
              'Drop it on the C Site side of the doorway, close enough '
              'to cover where an attacker clears the exit.',
        ),
      ],
      holdPosition:
          'Use the central C Site boxes for cover while watching C '
          'Long. Use the Alarmbot cue to time the swarm at Garage.',
      check:
          'Walk out of Garage onto C Site and check that the swarm covers '
          'both the doorway and the first step into site.',
    ),
  ],
);
