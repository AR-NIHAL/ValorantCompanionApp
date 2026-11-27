import '../practice_setup.dart';

const astra = PracticeAgent(
  id: 'astra',
  name: 'Astra',
  role: PracticeRole.controller,
  setups: [
    PracticeSetup(
      id: 'bind-a-sightlines',
      map: PracticeMap.bind,
      title: 'Cut off A Tower and Lamps',
      goal: 'Give teammates coming up A Short two fewer angles to clear.',
      placements: [
        (
          ability: 'Nebula',
          location:
              'In Astral Form, place a star inside the A Tower opening and '
              'a second just inside the site-side exit of Lamps. Smoke both '
              'as your entry reaches the choke.',
        ),
      ],
      holdPosition:
          'Follow the entry from A Short and clear the close side of Truck '
          'first.',
      check:
          'Walk from A Short to Truck. Check that neither opening has a '
          'visible slit onto the crossing.',
    ),
    PracticeSetup(
      id: 'bind-b-hookah-pull',
      map: PracticeMap.bind,
      title: 'Pull the Hookah landing',
      goal:
          'Separate the first player who drops from B Window from the '
          'players behind them.',
      placements: [
        (
          ability: 'Gravity Well',
          location:
              'Place a star slightly site-side of the Hookah landing, close '
              'to the window wall. Activate it as the first attacker lands.',
        ),
      ],
      holdPosition:
          'Hold the landing from the back of B Site and wait out the pull '
          'before repositioning.',
      check:
          'Have a partner drop from Hookah and check that their first step '
          'toward site is inside the pull.',
    ),
    PracticeSetup(
      id: 'bind-b-garden-stun',
      map: PracticeMap.bind,
      title: 'Stun the Garden arch',
      goal: 'Interrupt a B Long push just before it reaches B Site.',
      placements: [
        (
          ability: 'Nova Pulse',
          location:
              'Put a star beneath the B Garden arch on the site edge. '
              'Trigger it as attackers reach the arch, accounting for the '
              'windup.',
        ),
      ],
      holdPosition:
          'Hold from the B Hall side and only swing if a teammate can trade.',
      check:
          'With a partner, time the pulse so it catches a player moving '
          'through the arch at full speed.',
    ),
    PracticeSetup(
      id: 'haven-c-entry',
      map: PracticeMap.haven,
      title: 'Smoke both C rotations',
      goal: 'Let the C Long entry focus on defenders already on C Site.',
      placements: [
        (
          ability: 'Nebula',
          location:
              'Place one star just inside the Garage exit onto C and one in '
              'the defender-side entrance from C Link. Smoke them as your '
              'team reaches the end of Long.',
        ),
      ],
      holdPosition:
          'Follow the entry along the nearest site cover and keep an eye on '
          'both smoke edges.',
      check:
          'From C Long, confirm both rotation openings are blocked without '
          'a large pocket on the site side.',
    ),
    PracticeSetup(
      id: 'haven-b-plant-pull',
      map: PracticeMap.haven,
      title: 'Pull off the B plant spot',
      goal: 'Interrupt a plant beside the B Site center box.',
      placements: [
        (
          ability: 'Gravity Well',
          location:
              'Set a star beside the usual plant face of the center box, '
              'offset toward the front of site. Activate on the plant '
              'sound.',
        ),
      ],
      holdPosition:
          'Listen from A Link. Watch the side of the box a planter can '
          'retreat around after the pull.',
      check:
          'Have a partner start a plant at the marked face. Confirm the '
          'pull makes them leave the plant spot.',
    ),
    PracticeSetup(
      id: 'haven-a-dissipate',
      map: PracticeMap.haven,
      title: 'Cross A Long with a recalled star',
      goal: 'Use the short Dissipate smoke to cross one open angle.',
      placements: [
        (
          ability: 'Dissipate',
          location:
              'Place a star at the mouth of A Long where it opens onto '
              'site. Recall it when ready to cross past that opening.',
        ),
      ],
      holdPosition:
          'Start tight to the Long-side wall and cross to the closest site '
          'cover immediately.',
      check:
          'Compare the crossing time to the temporary smoke. Reach cover '
          'before it clears.',
    ),
  ],
);

const brimstone = PracticeAgent(
  id: 'brimstone',
  name: 'Brimstone',
  role: PracticeRole.controller,
  setups: [
    PracticeSetup(
      id: 'bind-a-exec',
      map: PracticeMap.bind,
      title: 'Smoke the A Short entry',
      goal: 'Block Tower and Lamps so the first player can cross toward Truck.',
      placements: [
        (
          ability: 'Sky Smoke',
          location:
              'From the end of A Short, use the tablet to center one smoke '
              'just inside A Tower and one inside the Lamps exit toward '
              'site.',
        ),
      ],
      holdPosition:
          'Call the smokes and enter once both land. Clear the near face of '
          'Truck.',
      check:
          'Check from A Short that Tower\'s lower edge and both sides of '
          'the Lamps exit are covered.',
    ),
    PracticeSetup(
      id: 'bind-b-exec',
      map: PracticeMap.bind,
      title: 'Cut off B Site rotations',
      goal: 'Give a B Long and Hookah split the same timing.',
      placements: [
        (
          ability: 'Sky Smoke',
          location:
              'From B Garden, mark the defender-side B Hall opening and the '
              'Elbow entrance. Place each center just inside its doorway.',
        ),
      ],
      holdPosition:
          'Call the drop from Hookah when the smokes form and cross the '
          'Garden arch together.',
      check:
          'From the B Site side, confirm the openings are filled and the '
          'smokes leave the crossing route clear.',
    ),
    PracticeSetup(
      id: 'bind-b-plant',
      map: PracticeMap.bind,
      title: 'Molly the spike from B Long',
      goal: 'Delay a defuse on a spike you can see from the Garden arch.',
      placements: [
        (
          ability: 'Incendiary',
          location:
              'Use an open plant visible down B Long. From the protected '
              'edge of the Garden arch, aim a short shot just past the '
              'spike so the grenade settles on the plant.',
        ),
      ],
      holdPosition:
          'Stay behind the arch until you hear the tap. Peek only long '
          'enough to make the direct shot.',
      check:
          'In a custom game, mark the plant with a ping and check that it '
          'is inside the fire after the bounce.',
    ),
    PracticeSetup(
      id: 'haven-a-exec',
      map: PracticeMap.haven,
      title: 'Smoke A Tower and A Link',
      goal: 'Make the first A Long or Sewer entry easier to trade.',
      placements: [
        (
          ability: 'Sky Smoke',
          location:
              'Within tablet range from A Lobby, center a smoke in the A '
              'Tower opening and one just inside the A Link doorway onto '
              'site.',
        ),
      ],
      holdPosition:
          'Call the smoke landing and follow the entry around the near side '
          'of the central boxes.',
      check:
          'Stand at A Long and check that no strip of the Tower opening is '
          'exposed under the first smoke.',
    ),
    PracticeSetup(
      id: 'haven-b-split',
      map: PracticeMap.haven,
      title: 'Close both B Links',
      goal: 'Keep the B entry from being pinched by defender rotations.',
      placements: [
        (
          ability: 'Sky Smoke',
          location:
              'From Mid Courtyard, place one smoke in A Link\'s B doorway '
              'and one in C Link\'s B doorway. Keep their near edges close '
              'to the thresholds.',
        ),
      ],
      holdPosition:
          'Go through B Main after they land and clear the nearest side of '
          'the center box.',
      check:
          'From the B Main doorway, both Link corridors should be hidden '
          'and the close box face should still be visible.',
    ),
    PracticeSetup(
      id: 'haven-c-stim',
      map: PracticeMap.haven,
      title: 'Time the Stim for C entry',
      goal: 'Start the C Long swing while the entry pair is together.',
      placements: [
        (
          ability: 'Stim Beacon',
          location:
              'Throw the beacon onto the ground behind cover at the end of '
              'C Long so both players can touch the field before crossing.',
        ),
      ],
      holdPosition:
          'Wait for your entry partner and cross off the same countdown.',
      check:
          'With a partner, both receive the buff before leaving cover and '
          'arrive at the C Site entrance together.',
    ),
  ],
);

const clove = PracticeAgent(
  id: 'clove',
  name: 'Clove',
  role: PracticeRole.controller,
  setups: [
    PracticeSetup(
      id: 'bind-a-exec',
      map: PracticeMap.bind,
      title: 'Smoke A for the second player',
      goal: 'Cover the two defender angles on an A Short entry.',
      placements: [
        (
          ability: 'Ruse',
          location:
              'From A Short, mark A Tower and the site-side Lamps exit, '
              'using the inner edge of each opening as your smoke center.',
        ),
      ],
      holdPosition:
          'Let the entry cross first. Move up to the near side of Truck '
          'once both smokes are up.',
      check:
          'From the A Short crossing, check that Tower stays hidden and '
          'that the Lamps smoke does not cover your own route.',
    ),
    PracticeSetup(
      id: 'bind-b-meddle',
      map: PracticeMap.bind,
      title: 'Decay the Hookah pocket',
      goal: 'Help a teammate clear a close defender inside B Window.',
      placements: [
        (
          ability: 'Meddle',
          location:
              'From the B Short side, lob the fragment through the Hookah '
              'doorway into the pocket immediately behind its near cover.',
        ),
      ],
      holdPosition:
          'Stay behind the doorway edge. Have a teammate swing as the '
          'fragment erupts.',
      check:
          'With a partner in the pocket, check that decay applies before '
          'your teammate gets to the door.',
    ),
    PracticeSetup(
      id: 'bind-b-after-death',
      map: PracticeMap.bind,
      title: 'Re-smoke Garden after a trade',
      goal: 'Protect a surviving teammate from the B Long sightline.',
      placements: [
        (
          ability: 'Ruse',
          location:
              'In a custom game, have a partner eliminate you near the back '
              'of B Site. Open Ruse after death and select the B Garden '
              'arch if it is in range.',
        ),
      ],
      holdPosition:
          'Call the smoke for a teammate crossing beside the central '
          'container.',
      check:
          'Check that the Garden opening is targetable from the death '
          'position and invisible from the crossing.',
    ),
    PracticeSetup(
      id: 'haven-c-smokes',
      map: PracticeMap.haven,
      title: 'Seal C Link and Garage',
      goal: 'Protect the C Long plant from both rotation paths.',
      placements: [
        (
          ability: 'Ruse',
          location:
              'From cover at the end of C Long, mark the Defender Spawn '
              'entrance via C Link and the Garage exit onto C Site. Confirm '
              'as the entry begins.',
        ),
      ],
      holdPosition:
          'Move up on the C Long side of the central boxes while the entry '
          'clears back site.',
      check:
          'From the open planting lane, check that each smoke sits flush '
          'with the mouth of its corridor.',
    ),
    PracticeSetup(
      id: 'haven-a-meddle',
      map: PracticeMap.haven,
      title: 'Break the A Sewer close hold',
      goal: 'Make a defender holding the Sewer exit easier to trade.',
      placements: [
        (
          ability: 'Meddle',
          location:
              'From the covered bend in A Sewer, throw through the exit '
              'into the close side of A Site beside the doorway.',
        ),
      ],
      holdPosition: 'Call the throw and wait behind the bend until the burst.',
      check:
          'Put a partner in the close site pocket and check that the burst '
          'reaches them without decaying your entry behind cover.',
    ),
    PracticeSetup(
      id: 'haven-b-replace',
      map: PracticeMap.haven,
      title: 'Refresh one B Link at a time',
      goal: 'Keep one side of a B plant screened while allies hold the other.',
      placements: [
        (
          ability: 'Ruse',
          location:
              'From Mid Courtyard, smoke the Link your team cannot watch. '
              'Let a partner call when it is about to clear and replace it '
              'if a charge is ready.',
        ),
      ],
      holdPosition:
          'Hold the opposite Link from the front edge of the center box.',
      check:
          'From the plant spot, check whether your second smoke landed '
          'before the covered corridor became visible.',
    ),
  ],
);

const harbor = PracticeAgent(
  id: 'harbor',
  name: 'Harbor',
  role: PracticeRole.controller,
  setups: [
    PracticeSetup(
      id: 'bind-a-tide',
      map: PracticeMap.bind,
      title: 'Screen the A Short crossing',
      goal:
          'Keep Tower and the Lamps exit out of sight during the Truck cross.',
      placements: [
        (
          ability: 'High Tide',
          location:
              'From A Short, guide the wall across the defender-facing side '
              'of Truck toward the Lamps exit. Use your crosshair to bend '
              'the far section away from the route your team will take.',
        ),
      ],
      holdPosition:
          'Cross on the A Short side of the wall and stop at the nearest '
          'Truck cover.',
      check:
          'Walk the crossing and adjust the bend until both Tower and the '
          'Lamps exit are hidden from it.',
    ),
    PracticeSetup(
      id: 'bind-b-cove',
      map: PracticeMap.bind,
      title: 'Shield a B Site plant',
      goal: 'Give a planter brief bullet cover at the central container.',
      placements: [
        (
          ability: 'Cove',
          location:
              'From cover on B Site, place the smoke centered on the '
              'planned spike spot next to the container. Reactivate to '
              'shield it just as the planter enters.',
        ),
      ],
      holdPosition:
          'Cover the B Hall approach while the planter finishes. Call if '
          'the shield breaks.',
      check:
          'With a partner firing from B Hall, confirm the shield intercepts '
          'incoming shots and that the planter is centered inside it.',
    ),
    PracticeSetup(
      id: 'bind-hookah-surge',
      map: PracticeMap.bind,
      title: 'Delay a Hookah drop',
      goal: 'Slow attackers at the B Window landing as they start to fall.',
      placements: [
        (
          ability: 'Storm Surge',
          location:
              'From B Site, throw the orb under the window so the whirlpool '
              'centers on the landing rather than deep in front of it.',
        ),
      ],
      holdPosition:
          'Play behind the central container and wait for the burst before '
          'checking the window.',
      check:
          'Use a partner to test whether their landing is inside the '
          'delayed slowing area.',
    ),
    PracticeSetup(
      id: 'haven-c-tide',
      map: PracticeMap.haven,
      title: 'Curve a wall through C rotations',
      goal:
          'Put the Garage and defender-side entrances on the far side of the wall.',
      placements: [
        (
          ability: 'High Tide',
          location:
              'From the C Long mouth, guide the wall across C Site past the '
              'front of Garage, then curve the far section toward the '
              'Defender Spawn opening.',
        ),
      ],
      holdPosition:
          'Cross with the team on the Long side of the wall. Avoid running '
          'through it before the plant.',
      check:
          'From the Long-side plant spot, check both entrances and adjust '
          'the curve if either has a clear view.',
    ),
    PracticeSetup(
      id: 'haven-a-cove',
      map: PracticeMap.haven,
      title: 'Shield an A retake defuse',
      goal:
          'Give the defuser a protected spot after your team clears the spike.',
      placements: [
        (
          ability: 'Cove',
          location:
              'From site cover, place the smoke directly over the planted '
              'spike. Reactivate it when your partner begins to defuse.',
        ),
      ],
      holdPosition:
          'Watch the smoke edge that faces A Long while the defuser taps.',
      check:
          'Have an opponent fire from Long and check that the shield blocks '
          'the line to the defuser while intact.',
    ),
    PracticeSetup(
      id: 'haven-b-surge',
      map: PracticeMap.haven,
      title: 'Clear close B Site cover',
      goal:
          'Force a defender at the front of the central box to move or face '
          'the whirlpool.',
      placements: [
        (
          ability: 'Storm Surge',
          location:
              'From the Mid Courtyard doorway, throw into the site pocket '
              'beside the central box so the orb lands on the contested '
              'side.',
        ),
      ],
      holdPosition:
          'Send a teammate around that side as the effect bursts, or take '
          'the opposite side with them.',
      check:
          'Place a partner in the pocket and check where the slowing area '
          'ends before committing.',
    ),
  ],
);

const miks = PracticeAgent(
  id: 'miks',
  name: 'Miks',
  role: PracticeRole.controller,
  setups: [
    PracticeSetup(
      id: 'bind-a-waveform',
      map: PracticeMap.bind,
      title: 'Cover A Tower and Lamps with Waveform',
      goal: 'Give an A Short crossing cover from the two deeper angles.',
      placements: [
        (
          ability: 'Waveform',
          location:
              'From A Short, use the targeting display to center smokes '
              'just inside A Tower and the site-side Lamps exit as allies '
              'step up.',
        ),
      ],
      holdPosition:
          'Wait for the smokes, then help the entry player clear the near '
          'side of Truck.',
      check: 'Walk the route to Truck and verify both openings are hidden.',
    ),
    PracticeSetup(
      id: 'bind-b-pulse',
      map: PracticeMap.bind,
      title: 'Concuss the Hookah landing',
      goal: 'Interrupt a B Window drop with the Concuss setting.',
      placements: [
        (
          ability: 'M-Pulse',
          location:
              'Toggle to Concuss and throw the device on the site floor '
              'just below B Window. Aim for the landing rather than the '
              'middle of the site.',
        ),
      ],
      holdPosition:
          'Play from behind the central container and take the peek on a '
          'pulse.',
      check:
          'With a partner, check that landing directly below the window '
          'puts them inside a pulse.',
    ),
    PracticeSetup(
      id: 'bind-b-harmonize',
      map: PracticeMap.bind,
      title: 'Stim a B Long entry pair',
      goal:
          'Give yourself and your entry teammate the stim before the Garden swing.',
      placements: [
        (
          ability: 'Harmonize',
          location:
              'From B Garden cover, target the ally you will enter with and '
              'cast before either player steps into the arch.',
        ),
      ],
      holdPosition:
          'Call a countdown and follow the ally through the arch while the '
          'buff is active.',
      check: 'Both players should see the buff before the first exposed step.',
    ),
    PracticeSetup(
      id: 'haven-c-waveform',
      map: PracticeMap.haven,
      title: 'Smoke C\'s two rotation paths',
      goal: 'Give the C Long team a clean route toward the plant.',
      placements: [
        (
          ability: 'Waveform',
          location:
              'From in-range cover at C Long, mark the Garage exit and the '
              'defender-side C entrance. Place centers inside the openings.',
        ),
      ],
      holdPosition:
          'Play on the C Long side of the boxes and hold the Garage smoke '
          'edge.',
      check:
          'Check that the open plant is screened from both rotation angles '
          'when the smokes form.',
    ),
    PracticeSetup(
      id: 'haven-b-heal',
      map: PracticeMap.haven,
      title: 'Heal the B entry pair behind cover',
      goal: 'Practice choosing Healing before throwing M-Pulse to teammates.',
      placements: [
        (
          ability: 'M-Pulse',
          location:
              'Toggle to Healing. Throw the device beside the protected '
              'face of the center box where injured allies can step into '
              'its pulses.',
        ),
      ],
      holdPosition:
          'Guard the exposed side of the box instead of standing in the '
          'healing area with both allies.',
      check:
          'With a damaged partner, confirm their health changes while '
          'staying behind the box.',
    ),
    PracticeSetup(
      id: 'haven-a-pulse',
      map: PracticeMap.haven,
      title: 'Concuss the A Sewer exit',
      goal: 'Help an A Sewer entry clear the close site pocket.',
      placements: [
        (
          ability: 'M-Pulse',
          location:
              'Select Concuss mode and throw through the Sewer exit toward '
              'the first site corner a defender can stand in.',
        ),
      ],
      holdPosition:
          'Keep the entry behind the doorway during the first pulse, then '
          'trade from the Sewer side.',
      check:
          'Check the first pulse from both the target corner and your '
          'starting cover with a partner.',
    ),
  ],
);

const omen = PracticeAgent(
  id: 'omen',
  name: 'Omen',
  role: PracticeRole.controller,
  setups: [
    PracticeSetup(
      id: 'bind-a-smokes',
      map: PracticeMap.bind,
      title: 'Smoke Tower and Lamps from A Short',
      goal: 'Hide the two deepest A Site angles before an entry.',
      placements: [
        (
          ability: 'Dark Cover',
          location:
              'In the placement view, place the first sphere inside A Tower '
              'at floor height and the second in the exit from Lamps to '
              'site.',
        ),
      ],
      holdPosition:
          'Stay behind A Short cover while placing, then follow your '
          'duelist toward Truck.',
      check:
          'View the crossing from A Short and check both smokes touch the '
          'floors of their openings.',
    ),
    PracticeSetup(
      id: 'bind-b-paranoia',
      map: PracticeMap.bind,
      title: 'Blind the B Garden approach',
      goal:
          'Send Paranoia down the arch while keeping your teammates out of its path.',
      placements: [
        (
          ability: 'Paranoia',
          location:
              'Stand back of the B Garden arch on the site side. Aim '
              'through the center of the arch along B Long and cast through '
              'the opening.',
        ),
      ],
      holdPosition:
          'Warn allies on B Long before casting. Swing from the wall edge '
          'after the projectile passes.',
      check:
          'Have a partner stand in the arch and then just off the path to '
          'learn how wide the blind reaches.',
    ),
    PracticeSetup(
      id: 'bind-b-step',
      map: PracticeMap.bind,
      title: 'Change height beside B container',
      goal:
          'Use a short teleport to take an unexpected angle on the B Window drop.',
      placements: [
        (
          ability: 'Shrouded Step',
          location:
              'From beside the central B Site container, target a valid '
              'flat spot on top of accessible site cover, keeping the '
              'landing inside the placement indicator.',
        ),
      ],
      holdPosition:
          'Cast before attackers can see the landing, and turn to B Window '
          'immediately after arriving.',
      check:
          'Repeat the cast until the landing is reliable and check you can '
          'see the Hookah drop from it.',
    ),
    PracticeSetup(
      id: 'haven-c-smokes',
      map: PracticeMap.haven,
      title: 'Hide Garage and C Link',
      goal: 'Cover both defender routes while a teammate crosses from C Long.',
      placements: [
        (
          ability: 'Dark Cover',
          location:
              'From C Long, place one smoke inside the Garage exit and one '
              'in the defender-side route via C Link at ground level.',
        ),
      ],
      holdPosition:
          'Keep the long angle while the entry clears the near side of the '
          'central boxes.',
      check:
          'Check the C Long approach and the spike spot for any gaps into '
          'the two doorways.',
    ),
    PracticeSetup(
      id: 'haven-a-paranoia',
      map: PracticeMap.haven,
      title: 'Clear the A Sewer line',
      goal: 'Blind defenders waiting on the site side of the Sewer exit.',
      placements: [
        (
          ability: 'Paranoia',
          location:
              'Line up from cover in A Sewer so the cast passes through the '
              'exit and into the near site pocket. Cast while your entry is '
              'out of the path.',
        ),
      ],
      holdPosition:
          'Have the entry swing as it passes the exit. Follow one step '
          'behind for a trade.',
      check:
          'Use a partner at the target pocket and then behind your cover to '
          'confirm who is affected.',
    ),
    PracticeSetup(
      id: 'haven-b-link-smoke',
      map: PracticeMap.haven,
      title: 'Find a tight B Link smoke',
      goal:
          'Practice denying the Link doorway while keeping site space '
          'outside the smoke.',
      placements: [
        (
          ability: 'Dark Cover',
          location:
              'On the placement view, set the smoke center a little inside '
              'the A Link doorway on the floor. Adjust until its site-side '
              'edge barely crosses the opening.',
        ),
      ],
      holdPosition:
          'Hold from behind the B Site center box with another player '
          'watching C Link.',
      check:
          'Walk past the doorway on site and confirm you stay outside the '
          'smoke without seeing into the corridor.',
    ),
  ],
);

const viper = PracticeAgent(
  id: 'viper',
  name: 'Viper',
  role: PracticeRole.controller,
  setups: [
    PracticeSetup(
      id: 'bind-a-screen',
      map: PracticeMap.bind,
      title: 'Divide A Site at Truck',
      goal: 'Hide Tower and the back-side angles from the A Short crossing.',
      placements: [
        (
          ability: 'Toxic Screen',
          location:
              'From A Short, aim the placement line across the defender '
              'side of Truck, using the minimap to keep the crossing on '
              'your side of the wall.',
        ),
      ],
      holdPosition:
          'Activate as the entry reaches the end of Short and call before '
          'you lower it.',
      check:
          'Walk the route to Truck. Verify the wall blocks Tower and leaves '
          'a clear path to the near side of Truck.',
    ),
    PracticeSetup(
      id: 'bind-b-cloud',
      map: PracticeMap.bind,
      title: 'Cloud the Garden arch',
      goal:
          'Delay a B Long push while keeping your B Site teammate\'s view clear.',
      placements: [
        (
          ability: 'Poison Cloud',
          location:
              'During setup, underhand the emitter at the B Garden arch and '
              'adjust it before the round so the near edge sits at the '
              'doorway.',
        ),
      ],
      holdPosition:
          'Play to the side of the container and raise the cloud when '
          'attackers approach the arch.',
      check:
          'Walk both sides of the arch and check that the smoke fills it '
          'without spreading far across the site.',
    ),
    PracticeSetup(
      id: 'bind-b-bite',
      map: PracticeMap.bind,
      title: 'Delay a B Long-visible defuse',
      goal: 'Land a direct Snake Bite on an open plant from Garden.',
      placements: [
        (
          ability: 'Snake Bite',
          location:
              'Practice with the spike planted on the B Long-visible side '
              'of the container. From the Garden arch, aim at the floor by '
              'the spike and take a direct shot.',
        ),
      ],
      holdPosition:
          'Stay behind the arch until the tap, then expose only enough to '
          'see the floor target.',
      check:
          'After firing, verify the acid pool covers the spike before '
          'dropping back into cover.',
    ),
    PracticeSetup(
      id: 'haven-c-screen',
      map: PracticeMap.haven,
      title: 'Split C Site for a Long entry',
      goal: 'Give the C Long team a protected route to the front half of site.',
      placements: [
        (
          ability: 'Toxic Screen',
          location:
              'From the end of Long, angle the wall across the defender '
              'side of the C Site boxes toward the Garage side. Adjust the '
              'line on the minimap to avoid blocking your own entry path.',
        ),
      ],
      holdPosition:
          'Raise the screen as the entry crosses and plant on the Long side '
          'of it.',
      check:
          'Walk from C Long to the planned plant and identify any angles '
          'still exposed around the wall ends.',
    ),
    PracticeSetup(
      id: 'haven-b-cloud',
      map: PracticeMap.haven,
      title: 'Cloud Mid at the B entrance',
      goal: 'Buy time against a Mid push without smoking the whole center box.',
      placements: [
        (
          ability: 'Poison Cloud',
          location:
              'During the buy phase, place the emitter on the Mid side of '
              'the B entrance and use the edge of the doorway to center it.',
        ),
      ],
      holdPosition:
          'Hold the site-side face of the center box and lower the cloud '
          'once a teammate takes over the angle.',
      check:
          'Check that the smoke hides Mid Courtyard while leaving a clear '
          'lane around the center box.',
    ),
    PracticeSetup(
      id: 'haven-a-bite',
      map: PracticeMap.haven,
      title: 'Pressure an open A plant',
      goal:
          'Practice a direct Snake Bite from A Long onto a Long-visible spike.',
      placements: [
        (
          ability: 'Snake Bite',
          location:
              'Plant on the Long-visible side of A Site\'s central boxes. '
              'Use the Long doorway edge to sight the floor next to the '
              'spike and fire.',
        ),
      ],
      holdPosition:
          'Fall back along the Long wall once the pool lands, keeping '
          'enough distance to survive a swing.',
      check:
          'Check from the spike that you stand in the acid when you try to defuse.',
    ),
  ],
);
