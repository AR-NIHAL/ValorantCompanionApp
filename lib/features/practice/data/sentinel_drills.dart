import '../practice_setup.dart';

const chamber = PracticeAgent(
  id: 'chamber',
  name: 'Chamber',
  role: PracticeRole.sentinel,
  setups: [
    PracticeSetup(
      id: 'bind-a-trademark',
      map: PracticeMap.bind,
      title: 'Watch the Lamps flank',
      goal:
          'Keep your attention on A Short while the trap watches the Lamps turn.',
      placements: [
        (
          ability: 'Trademark',
          location:
              'Place the trap on the floor around the inner bend of Lamps, '
              'where a player pushing through has to round the corner '
              'before seeing it.',
        ),
      ],
      holdPosition:
          'Hold from the site-side exit near Truck and check the trap\'s '
          'status from that spot.',
      check:
          'Have a partner walk through Lamps and see where the trap detects them.',
    ),
    PracticeSetup(
      id: 'bind-b-rendezvous',
      map: PracticeMap.bind,
      title: 'Take a B Long peek with an exit',
      goal: 'Return to cover behind the B container after an opening fight.',
      placements: [
        (
          ability: 'Rendezvous',
          location:
              'Place the anchor next to the site-side cover closest to the '
              'Garden arch. Move just far enough to see Garden while '
              'retaining a valid return.',
        ),
      ],
      holdPosition:
          'Take one peek and teleport back before the second player swings.',
      check:
          'Check that the return lands behind cover and that you stay '
          'inside anchor range at the widest point of your peek.',
    ),
    PracticeSetup(
      id: 'bind-b-hookah-trip',
      map: PracticeMap.bind,
      title: 'Trap the Hookah drop',
      goal: 'Get a warning when an attacker lands from B Window.',
      placements: [
        (
          ability: 'Trademark',
          location:
              'Place the trap beside the landing, close to the window-side '
              'wall. Check that a player inside Hookah cannot easily see it '
              'from the opening.',
        ),
      ],
      holdPosition:
          'Hold the opposite side of the central container and use the cue '
          'to look back toward the drop.',
      check:
          'Have a partner drop from the window and verify the trap catches '
          'the landing route.',
    ),
    PracticeSetup(
      id: 'haven-c-rendezvous',
      map: PracticeMap.haven,
      title: 'Set a C Long first-peek return',
      goal: 'Practice a safe first contact from the front C box.',
      placements: [
        (
          ability: 'Rendezvous',
          location:
              'Place the anchor behind the Long-facing end of the central '
              'boxes. Walk toward the mouth of Long until you have an angle '
              'and check the return indicator.',
        ),
      ],
      holdPosition:
          'Take a short peek and teleport as soon as a partner appears down '
          'Long.',
      check:
          'Repeat and check that your return consistently puts the central '
          'boxes between you and Long.',
    ),
    PracticeSetup(
      id: 'haven-a-trademark',
      map: PracticeMap.haven,
      title: 'Watch Sewer from an A Long hold',
      goal: 'Cover the close Sewer exit while you are watching A Long.',
      placements: [
        (
          ability: 'Trademark',
          location:
              'Hide the trap tight to the wall just site-side of the Sewer '
              'exit, where it can see an attacker after the turn.',
        ),
      ],
      holdPosition:
          'Play from the close side of A Site. Verify the trap is active '
          'before watching Long.',
      check:
          'Have a partner emerge from Sewer and check the trap triggers '
          'before they reach the boxes.',
    ),
    PracticeSetup(
      id: 'haven-b-c-link-return',
      map: PracticeMap.haven,
      title: 'Escape a B Main peek toward C Link',
      goal: 'Pick a B Site angle with a protected fallback.',
      placements: [
        (
          ability: 'Rendezvous',
          location:
              'Place the anchor behind the C Link side of the center box. '
              'Move up to a B Main sightline without leaving the active '
              'area.',
        ),
      ],
      holdPosition:
          'Take one short peek, teleport, and face the Link entrance when '
          'you land.',
      check:
          'Check from B Main that the return position is hidden and stays '
          'reachable from the peek.',
    ),
  ],
);

const cypher = PracticeAgent(
  id: 'cypher',
  name: 'Cypher',
  role: PracticeRole.sentinel,
  setups: [
    PracticeSetup(
      id: 'bind-a-lamps-wire',
      map: PracticeMap.bind,
      title: 'Trip the Lamps entrance',
      goal: 'Warn your team when an attacker crosses A Short into Lamps.',
      placements: [
        (
          ability: 'Trapwire',
          location:
              'Aim between the two solid sides just inside the Lamps '
              'doorway and set the beam near waist height. Tuck it far '
              'enough inside that it is hard to see from Short.',
        ),
      ],
      holdPosition:
          'Play the site side of Lamps and wait for the catch before '
          'showing yourself.',
      check:
          'Have a partner crouch and jump at the doorway in separate tries '
          'to test the wire height.',
    ),
    PracticeSetup(
      id: 'bind-b-hookah-camera',
      map: PracticeMap.bind,
      title: 'Watch the Hookah landing on camera',
      goal: 'See when an attacker drops without exposing your B Site position.',
      placements: [
        (
          ability: 'Spycam',
          location:
              'From site, mount the camera high on a wall with a clear view '
              'of the B Window landing and the near side of the container.',
        ),
      ],
      holdPosition:
          'Use it from cover at the back of site. Exit the camera as soon '
          'as you have the timing.',
      check:
          'Check from the camera that you can follow a partner from the '
          'window to their first cover.',
    ),
    PracticeSetup(
      id: 'bind-b-garden-cage',
      map: PracticeMap.bind,
      title: 'Cage the B Garden arch',
      goal: 'Break the sightline when attackers walk out of Garden.',
      placements: [
        (
          ability: 'Cyber Cage',
          location:
              'Throw the cage disk at the middle of the arch near its '
              'site-side edge. Note where the ground prompt is visible from '
              'your cover.',
        ),
      ],
      holdPosition:
          'Play along the central container and activate on the first sign '
          'of a Garden push.',
      check:
          'Check that the cage covers the opening and that you can still '
          'see your chosen side of the container.',
    ),
    PracticeSetup(
      id: 'haven-c-garage-wire',
      map: PracticeMap.haven,
      title: 'Trip the Garage exit onto C',
      goal: 'Watch Garage while holding the C Long approach.',
      placements: [
        (
          ability: 'Trapwire',
          location:
              'Stretch a wire across the Garage-to-C doorway between the '
              'solid jambs, slightly inside the exit so the mounts are less '
              'exposed from site.',
        ),
      ],
      holdPosition:
          'Play behind the C boxes and use the trip cue rather than '
          'swinging Garage early.',
      check:
          'Have a partner cross the threshold and confirm the wire sits '
          'where they cannot simply walk under it.',
    ),
    PracticeSetup(
      id: 'haven-a-long-camera',
      map: PracticeMap.haven,
      title: 'Check A Long from site cover',
      goal: 'See the approach before committing your own body to the angle.',
      placements: [
        (
          ability: 'Spycam',
          location:
              'Place the camera on a high surface beside the Long entrance '
              'that can see down the approach without staring into the '
              'nearest wall.',
        ),
      ],
      holdPosition:
          'Use it from the protected side of the A Site boxes. Call contact '
          'and leave the view to re-equip.',
      check:
          'Watch a partner walk from A Long toward site and see when they '
          'first enter the camera\'s view.',
    ),
    PracticeSetup(
      id: 'haven-b-cage',
      map: PracticeMap.haven,
      title: 'Cage the Mid entrance to B',
      goal: 'Delay the B Main player during a Link-side hold.',
      placements: [
        (
          ability: 'Cyber Cage',
          location:
              'Drop the disk on the Mid edge of the B doorway. Learn to '
              'target it from the A Link side of the center box.',
        ),
      ],
      holdPosition:
          'Trigger when the attacker reaches the doorway, then watch the '
          'side of the box they can cross to.',
      check:
          'Check from site that the cage fills the doorway without hiding '
          'both sides of the center box.',
    ),
  ],
);

const deadlock = PracticeAgent(
  id: 'deadlock',
  name: 'Deadlock',
  role: PracticeRole.sentinel,
  setups: [
    PracticeSetup(
      id: 'bind-a-lamps-mesh',
      map: PracticeMap.bind,
      title: 'Close the Lamps exit to site',
      goal: 'Buy time against a player coming out of Lamps during an A hit.',
      placements: [
        (
          ability: 'Barrier Mesh',
          location:
              'Throw the mesh at the floor in the middle of the site-side '
              'Lamps exit. Center its lines on the opening rather than deep '
              'on site.',
        ),
      ],
      holdPosition:
          'Hold from Truck-side cover while watching for players who switch '
          'to the Short route.',
      check:
          'Walk the doorway from both sides and check that the mesh spans '
          'it without a walkable gap.',
    ),
    PracticeSetup(
      id: 'bind-b-drop-sensor',
      map: PracticeMap.bind,
      title: 'Hear the Hookah landing',
      goal: 'Use the landing sound as the trigger for a concuss.',
      placements: [
        (
          ability: 'Sonic Sensor',
          location:
              'Place the sensor on a wall beside the B Window landing, with '
              'its detection area under the drop.',
        ),
      ],
      holdPosition:
          'Hold from the container and time your swing off the sensor '
          'detonation.',
      check:
          'Have a partner drop normally and then approach quietly from site '
          'to compare the triggers.',
    ),
    PracticeSetup(
      id: 'bind-b-garden-net',
      map: PracticeMap.bind,
      title: 'Net the front of a B Long rush',
      goal: 'Slow the first attacker where the Garden arch opens onto site.',
      placements: [
        (
          ability: 'GravNet',
          location:
              'Throw to the floor just inside the Garden arch as a partner '
              'reaches it. Keep the landing far enough from your cover to '
              'avoid catching yourself.',
        ),
      ],
      holdPosition:
          'Play behind the container until the net goes off, then check the '
          'arch with a teammate.',
      check:
          'Test where the net catches a partner and identify a route '
          'outside its area.',
    ),
    PracticeSetup(
      id: 'haven-c-garage-mesh',
      map: PracticeMap.haven,
      title: 'Seal the Garage exit during a C hold',
      goal: 'Delimit the Garage route while your teammates contest Long.',
      placements: [
        (
          ability: 'Barrier Mesh',
          location:
              'From C Site, throw the mesh to center at the Garage exit. '
              'Adjust the landing if a segment reaches too far into the C '
              'Long entry path.',
        ),
      ],
      holdPosition:
          'Play on the Long-facing side of the boxes and keep an eye on the '
          'blocked doorway.',
      check:
          'Have a partner try to walk onto site through Garage while you '
          'check the C Long path is still usable.',
    ),
    PracticeSetup(
      id: 'haven-b-plant-sensor',
      map: PracticeMap.haven,
      title: 'Use the B plant sound as a cue',
      goal: 'Catch players making noise while securing the center box.',
      placements: [
        (
          ability: 'Sonic Sensor',
          location:
              'Attach the sensor to a valid surface by the chosen default '
              'plant face. Point its coverage toward the plant, out of the '
              'direct B Main peek.',
        ),
      ],
      holdPosition:
          'Hold a side of the box from A Link and react when the sensor '
          'winds up.',
      check:
          'Have a partner test planting at the marked spot and then walking '
          'quietly around the other side.',
    ),
    PracticeSetup(
      id: 'haven-a-long-net',
      map: PracticeMap.haven,
      title: 'Net the A Long exit during a retake',
      goal: 'Keep a Long-side defender from easily retreating into the lane.',
      placements: [
        (
          ability: 'GravNet',
          location:
              'From the site side, lob the net so it lands near the Long '
              'doorway on the side the defender will cross.',
        ),
      ],
      holdPosition:
          'Hold the mouth of Long from the A Site boxes while your teammate '
          'watches Sewer.',
      check:
          'Check with a partner whether the effect reaches the doorway '
          'without affecting your site-side position.',
    ),
  ],
);

const sage = PracticeAgent(
  id: 'sage',
  name: 'Sage',
  role: PracticeRole.sentinel,
  setups: [
    PracticeSetup(
      id: 'bind-a-lamps-wall',
      map: PracticeMap.bind,
      title: 'Wall the Lamps approach',
      goal: 'Buy time against the A Short player pushing through Lamps.',
      placements: [
        (
          ability: 'Barrier Orb',
          location:
              'Rotate the placement preview so a segment spans the A '
              'Short-side Lamps doorway, then cast from the sheltered Lamps '
              'side.',
        ),
      ],
      holdPosition:
          'Play from site-side Lamps cover and listen for wall damage '
          'before returning to the entrance.',
      check:
          'Walk up from A Short to check for a player-sized gap at either '
          'side of the wall.',
    ),
    PracticeSetup(
      id: 'bind-b-hookah-slow',
      map: PracticeMap.bind,
      title: 'Slow the Hookah landing',
      goal: 'Delay attackers after they drop from B Window.',
      placements: [
        (
          ability: 'Slow Orb',
          location:
              'From behind the container, aim so the orb bounces or lands '
              'on the floor just below the window, not inside Hookah.',
        ),
      ],
      holdPosition:
          'Hold the landing from cover and keep a teammate available for B '
          'Long.',
      check:
          'Have a partner drop and see whether the field covers their '
          'landing and first step toward site.',
    ),
    PracticeSetup(
      id: 'bind-b-garden-wall',
      map: PracticeMap.bind,
      title: 'Close the Garden arch before planting',
      goal:
          'Protect a teammate planting beside the container from a B Long swing.',
      placements: [
        (
          ability: 'Barrier Orb',
          location:
              'Once on B Site, rotate the preview across the B Garden arch. '
              'Check the site-side edge leaves a retreat path behind the '
              'container.',
        ),
      ],
      holdPosition:
          'Cover B Hall while the planter uses the delay. Call when the '
          'wall starts taking damage.',
      check:
          'Check that a player in Garden must break a segment to reach site '
          'while the planted side remains usable.',
    ),
    PracticeSetup(
      id: 'haven-b-main-wall',
      map: PracticeMap.haven,
      title: 'Wall the B Main doorway',
      goal: 'Force a team in Mid to spend time getting onto B.',
      placements: [
        (
          ability: 'Barrier Orb',
          location:
              'From B Site, rotate the wall so it spans the opening to Mid '
              'Courtyard. Keep the preview close to the threshold before '
              'casting.',
        ),
      ],
      holdPosition:
          'Fall toward one Link and keep a teammate watching the other side '
          'of the center box.',
      check:
          'Walk up from Mid in a custom game and inspect both outside edges '
          'for gaps.',
    ),
    PracticeSetup(
      id: 'haven-c-garage-slow',
      map: PracticeMap.haven,
      title: 'Keep Garage players off C Site',
      goal: 'Create a delay at the Garage exit while your team holds C Long.',
      placements: [
        (
          ability: 'Slow Orb',
          location:
              'From beside the C boxes, throw at the ground just past the '
              'Garage doorway so the field covers the exit and nearest site '
              'floor.',
        ),
      ],
      holdPosition:
          'Play the Long side of cover and only watch the Garage edge when '
          'your teammate can cover Long.',
      check:
          'Check the field from inside Garage and the Long lane. It should '
          'cover the exit while leaving Long-side footing clear.',
    ),
    PracticeSetup(
      id: 'haven-a-heal',
      map: PracticeMap.haven,
      title: 'Heal a teammate after the A Long trade',
      goal: 'Restore a hurt teammate before either player re-peeks Long.',
      placements: [
        (
          ability: 'Healing Orb',
          location:
              'Once the teammate breaks the Long sightline, target them '
              'from the protected side of the A Site boxes and cast.',
        ),
      ],
      holdPosition:
          'Hold your side of the box while they recover, leaving the Sewer '
          'angle to another teammate if available.',
      check:
          'Have the ally take damage in a custom round and confirm they can '
          'be targeted from the covered positions.',
    ),
  ],
);

const veto = PracticeAgent(
  id: 'veto',
  name: 'Veto',
  role: PracticeRole.sentinel,
  setups: [
    PracticeSetup(
      id: 'bind-a-crosscut',
      map: PracticeMap.bind,
      title: 'Build a safe return from the A Short peek',
      goal: 'Take contact near Lamps and return to Truck-side cover.',
      placements: [
        (
          ability: 'Crosscut',
          location:
              'Place a vortex beside the site-side Lamps cover. From the '
              'short peek position, check that you can target its marker '
              'and activate it from within range.',
        ),
      ],
      holdPosition:
          'Peek once, turn toward the vortex, and return behind cover.',
      check:
          'Repeat with a partner in A Short and confirm they cannot see the '
          'arrival spot.',
    ),
    PracticeSetup(
      id: 'bind-b-hookah-trap',
      map: PracticeMap.bind,
      title: 'Catch the first Hookah drop',
      goal:
          'Hold the attacker briefly below B Window for your container-side '
          'teammate.',
      placements: [
        (
          ability: 'Chokehold',
          location:
              'Throw the fragment at the site floor near the landing, '
              'tucked toward the wall but with a view onto the route.',
        ),
      ],
      holdPosition:
          'Watch from the protected side of the container and react to the '
          'trap cue.',
      check:
          'Have a partner drop and step toward site to verify they enter '
          'the trap before reaching the container.',
    ),
    PracticeSetup(
      id: 'bind-b-garden-intercept',
      map: PracticeMap.bind,
      title: 'Protect Garden from incoming utility',
      goal: 'Cover the B Long entry pair from one destructible projectile.',
      placements: [
        (
          ability: 'Interceptor',
          location:
              'Place the device near the covered side of the Garden arch '
              'with sight to the expected projectile path. Activate when '
              'your teammate calls the cast.',
        ),
      ],
      holdPosition:
          'Hold the device angle from cover instead of moving in front of '
          'it.',
      check:
          'Have a partner throw a destroyable grenade across the chosen '
          'path and check it gets intercepted.',
    ),
    PracticeSetup(
      id: 'haven-c-crosscut',
      map: PracticeMap.haven,
      title: 'Return from a C Long hold',
      goal:
          'Take the first Long contact with protected C Site cover available.',
      placements: [
        (
          ability: 'Crosscut',
          location:
              'Place a vortex behind the Long-facing side of the C boxes. '
              'Check that the marker is targetable from your proposed Long '
              'peek while in range.',
        ),
      ],
      holdPosition:
          'Make the first contact, then look toward the vortex and activate '
          'the return before committing to a chase.',
      check:
          'Confirm you end behind the box and the Long attacker loses the '
          'direct angle.',
    ),
    PracticeSetup(
      id: 'haven-b-trap',
      map: PracticeMap.haven,
      title: 'Tether the B Main entry',
      goal:
          'Stop a player crossing the doorway before they can wrap the center box.',
      placements: [
        (
          ability: 'Chokehold',
          location:
              'Plant the trap just inside the B Main doorway, where it has '
              'a clear line to a player stepping toward the box.',
        ),
      ],
      holdPosition:
          'Play from A Link and hold the side they can escape around.',
      check:
          'Have a partner cross from Mid and check the trap can tether them '
          'from the chosen placement.',
    ),
    PracticeSetup(
      id: 'haven-a-intercept',
      map: PracticeMap.haven,
      title: 'Intercept an A Long projectile',
      goal: 'Keep utility out of the close A Site pocket during a hold.',
      placements: [
        (
          ability: 'Interceptor',
          location:
              'Set the device site-side near the A Long entrance, behind '
              'cover from the lane but with sight to the incoming path. '
              'Activate on the call.',
        ),
      ],
      holdPosition:
          'Stay on the protected side of the boxes and watch for opponents '
          'following the utility.',
      check:
          'Have a partner throw a destructible practice projectile from '
          'Long and adjust until the device sees it.',
    ),
  ],
);

const vyse = PracticeAgent(
  id: 'vyse',
  name: 'Vyse',
  role: PracticeRole.sentinel,
  setups: [
    PracticeSetup(
      id: 'bind-a-lamps-shear',
      map: PracticeMap.bind,
      title: 'Isolate the first Lamps player',
      goal: 'Cut off a trade from A Short when an attacker enters Lamps.',
      placements: [
        (
          ability: 'Shear',
          location:
              'Place the trap across the A Short-side Lamps doorway so the '
              'preview spans the opening behind the first player crossing.',
        ),
      ],
      holdPosition:
          'Play just past the inside bend and take contact only after the '
          'wall rises.',
      check:
          'Use two custom partners to check the first can cross and the '
          'second is stopped by the wall.',
    ),
    PracticeSetup(
      id: 'bind-b-hookah-rose',
      map: PracticeMap.bind,
      title: 'Flash the Hookah landing on command',
      goal: 'Blind a player looking toward site after dropping from B Window.',
      placements: [
        (
          ability: 'Arc Rose',
          location:
              'Mount the rose on a site surface visible from the landing, '
              'offset from where you will peek. Activate as the attacker '
              'turns to face the container.',
        ),
      ],
      holdPosition:
          'Stay behind the container or turn away until the flash fires.',
      check:
          'Have a partner drop and confirm the rose is visible from their '
          'landing position.',
    ),
    PracticeSetup(
      id: 'bind-b-garden-vines',
      map: PracticeMap.bind,
      title: 'Slow a B Garden follow-up',
      goal: 'Delay the second attacker coming through the arch.',
      placements: [
        (
          ability: 'Razorvine',
          location:
              'Throw the trap onto the floor close to the site-side edge of '
              'the B Garden arch and activate after first contact.',
        ),
      ],
      holdPosition:
          'Hold a different angle by the central container while the vines '
          'cover the arch.',
      check:
          'Check that an attacker continuing through Garden has to cross '
          'the active area.',
    ),
    PracticeSetup(
      id: 'haven-c-garage-shear',
      map: PracticeMap.haven,
      title: 'Separate the first Garage attacker',
      goal: 'Cut off a follower entering C Site from Garage.',
      placements: [
        (
          ability: 'Shear',
          location:
              'Place the trap at the Garage exit facing the site so the '
              'wall spans the threshold when the lead player crosses.',
        ),
      ],
      holdPosition:
          'Hold from the Garage-facing side of the C boxes, close enough to '
          'react to the wall cue.',
      check:
          'Check with two partners that the second player\'s route is cut '
          'when the first triggers it.',
    ),
    PracticeSetup(
      id: 'haven-a-long-rose',
      map: PracticeMap.haven,
      title: 'Flash the A Long player entering site',
      goal:
          'Contest the Long entrance without standing in its sightline '
          'while you set up.',
      placements: [
        (
          ability: 'Arc Rose',
          location:
              'Place the rose on a wall visible from the site-side mouth of '
              'A Long, away from your planned peek line.',
        ),
      ],
      holdPosition:
          'Play behind the A boxes and turn away as you activate it, then '
          'swing with the timing.',
      check:
          'Have a partner hold Long and verify the rose first becomes '
          'visible where you expect.',
    ),
    PracticeSetup(
      id: 'haven-b-vines',
      map: PracticeMap.haven,
      title: 'Slow the B default pocket',
      goal:
          'Make it harder for a B plant holder to rotate around the center box.',
      placements: [
        (
          ability: 'Razorvine',
          location:
              'From the A Link side, throw the trap beside the chosen plant '
              'face. Wait until the player enters the pocket before '
              'activating.',
        ),
      ],
      holdPosition:
          'Hold the opposite side of the box so you and your teammate cover '
          'both exits.',
      check:
          'Walk both sides of the box and see which path crosses the '
          'triggered vines.',
    ),
  ],
);
