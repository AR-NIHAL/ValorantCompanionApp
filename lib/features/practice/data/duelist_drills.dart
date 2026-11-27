import '../practice_setup.dart';

const hush = PracticeAgent(
  id: 'hush',
  name: 'Hush',
  role: PracticeRole.duelist,
  setups: [
    PracticeSetup(
      id: 'bind-a-flash',
      map: PracticeMap.bind,
      title: 'Redirect a flash past Lamps',
      goal: 'Blind a player holding the Lamps exit from the Truck side.',
      placements: [
        (
          ability: 'Flashbulb',
          location:
              'From the A Short corner, prepare the flash and redirect it '
              'with your crosshair toward a site-side surface just beyond '
              'the Lamps exit.',
        ),
      ],
      holdPosition:
          'Stay behind the corner until the flash pops, then take the first '
          'step toward Truck.',
      check:
          'With a partner at the intended angle, check the flash pops in '
          'their view while your starting spot stays covered.',
    ),
    PracticeSetup(
      id: 'bind-b-garden-pull',
      map: PracticeMap.bind,
      title: 'Pull a defender off Garden cover',
      goal: 'Disrupt a defender playing the wall beside the B Garden arch.',
      placements: [
        (
          ability: 'Displacement',
          location:
              'From B Long cover, throw toward the site-side wall next to '
              'the arch. Redirect toward the pocket if the first path would '
              'hit the arch too early.',
        ),
      ],
      holdPosition:
          'Wait behind the Garden corner until it bursts, then look for the '
          'displaced player.',
      check:
          'Set a partner at the pocket and observe where they finish '
          'relative to the wall.',
    ),
    PracticeSetup(
      id: 'bind-b-flow',
      map: PracticeMap.bind,
      title: 'Use Flow to change position on B',
      goal: 'Practice reaching a protected landing beside the container.',
      placements: [
        (
          ability: 'Flow',
          location:
              'From the site side of the Garden entry, point the Flow '
              'anchor toward open ground beside the near face of the '
              'container. Cast from a clear approach.',
        ),
      ],
      holdPosition:
          'Turn toward Hookah as you land and ready your gun behind the '
          'container.',
      check:
          'Repeat with the same starting spot and check you stop beside '
          'cover each time.',
    ),
    PracticeSetup(
      id: 'haven-a-short-flash',
      map: PracticeMap.haven,
      title: 'Flash out of A Sewer',
      goal: 'Help the Sewer entry clear a defender looking toward the exit.',
      placements: [
        (
          ability: 'Flashbulb',
          location:
              'From the final Sewer bend, aim the throw at a surface '
              'visible to site just beyond the exit. Redirect after the '
              'corner if needed.',
        ),
      ],
      holdPosition: 'Warn the entry and time the swing after the pop.',
      check:
          'A partner holding the exit should see the pop. Your entry should '
          'be able to stay behind the bend until it happens.',
    ),
    PracticeSetup(
      id: 'haven-b-pull',
      map: PracticeMap.haven,
      title: 'Pull a defender off the B box',
      goal: 'Create a brief opening for a teammate entering from Mid.',
      placements: [
        (
          ability: 'Displacement',
          location:
              'From B Main, send and redirect the projectile so it hits the '
              'side wall beside the near face of the center box.',
        ),
      ],
      holdPosition:
          'Let the teammate clear the displaced player while you watch the '
          'opposite side of the box.',
      check:
          'Put a partner on the target face and confirm the pull affects '
          'them before the entry reaches the box.',
    ),
    PracticeSetup(
      id: 'haven-c-suspension',
      map: PracticeMap.haven,
      title: 'Steer Suspension into back C',
      goal: 'Disrupt a defender using the back of C Site as cover.',
      placements: [
        (
          ability: 'Suspension',
          location:
              'In a custom game with the ultimate available, launch from '
              'the C Long mouth. Steer the projectile toward the chosen '
              'side of the back site boxes and detonate beside that pocket.',
        ),
      ],
      holdPosition:
          'Keep the entry behind cover until you call the detonation, then '
          'follow from Long.',
      check:
          'With a partner in the pocket, check the detonation levitates '
          'them without catching a teammate at your starting cover.',
    ),
  ],
);

const iso = PracticeAgent(
  id: 'iso',
  name: 'Iso',
  role: PracticeRole.duelist,
  setups: [
    PracticeSetup(
      id: 'bind-a-contingency',
      map: PracticeMap.bind,
      title: 'Cross from A Short behind the wall',
      goal: 'Block the first sightline as you approach Truck.',
      placements: [
        (
          ability: 'Contingency',
          location:
              'From the end of A Short, send the moving shield along the '
              'route toward the Short-facing side of Truck. Keep it aimed '
              'away from nearby walls that would spoil its path.',
        ),
      ],
      holdPosition:
          'Walk behind the shield and move into Truck cover before it is '
          'past you.',
      check:
          'Have a partner hold from site and check how much of the crossing '
          'the shield blocks.',
    ),
    PracticeSetup(
      id: 'bind-b-undercut',
      map: PracticeMap.bind,
      title: 'Fragile the Hookah corner',
      goal: 'Assist a teammate clearing a close defender in B Window.',
      placements: [
        (
          ability: 'Undercut',
          location:
              'Align from B Short cover so the bolt passes through the '
              'doorway-side wall into the near Hookah pocket.',
        ),
      ],
      holdPosition:
          'Call the cast before your teammate swings. Follow to trade while '
          'the effect is active.',
      check:
          'Check with a partner in the close pocket and then on the far '
          'side of Hookah to learn the line.',
    ),
    PracticeSetup(
      id: 'bind-b-double-tap',
      map: PracticeMap.bind,
      title: 'Collect a shield after a B Long trade',
      goal:
          'Practice collecting the orb from cover rather than chasing into site.',
      placements: [
        (
          ability: 'Double Tap',
          location:
              'Activate from B Garden cover before a practice duel. After a '
              'qualifying elimination, shoot the resulting orb from behind '
              'the arch or after a small re-peek.',
        ),
      ],
      holdPosition:
          'Duck back into Garden, then use the shield to take the next '
          'measured peek.',
      check:
          'Confirm the shield appears after you shoot the orb and that you '
          'can return to cover before taking the next duel.',
    ),
    PracticeSetup(
      id: 'haven-c-contingency',
      map: PracticeMap.haven,
      title: 'Lead a C Long crossing with Contingency',
      goal: 'Use moving cover to reach the front C boxes.',
      placements: [
        (
          ability: 'Contingency',
          location:
              'At the C Long mouth, launch toward the side of the central '
              'boxes your entry will take. Aim along the run instead of '
              'into the box face.',
        ),
      ],
      holdPosition:
          'Trail the moving shield and stop on the nearest solid cover when '
          'it moves on.',
      check:
          'From back site, have a partner watch the whole crossing and tell '
          'you where they first regain an angle.',
    ),
    PracticeSetup(
      id: 'haven-a-undercut',
      map: PracticeMap.haven,
      title: 'Send Undercut through A Sewer cover',
      goal:
          'Catch the close defender without fully exposing yourself at the exit.',
      placements: [
        (
          ability: 'Undercut',
          location:
              'From the last Sewer bend, line up through the wall toward '
              'the close site pocket beside the exit. Keep allies off the '
              'cast line.',
        ),
      ],
      holdPosition:
          'Wait for the cast, then swing with a partner from the doorway '
          'rather than alone.',
      check:
          'Check with a defender at the chosen spot and adjust the line if '
          'the bolt passes on the wrong side.',
    ),
    PracticeSetup(
      id: 'haven-b-contract',
      map: PracticeMap.haven,
      title: 'Choose a B Site return position',
      goal:
          'Practice where you will return after using Kill Contract on a B retake.',
      placements: [
        (
          ability: 'Kill Contract',
          location:
              'With the ultimate ready, start at the protected side of the '
              'center box. Send the challenge toward a partner on the open '
              'B Main line.',
        ),
      ],
      holdPosition:
          'Before casting, identify the cover you will use the instant you '
          'return.',
      check:
          'Complete the duel and check where you reappear and which angle '
          'is open there.',
    ),
  ],
);

const jett = PracticeAgent(
  id: 'jett',
  name: 'Jett',
  role: PracticeRole.duelist,
  setups: [
    PracticeSetup(
      id: 'bind-a-dash',
      map: PracticeMap.bind,
      title: 'Dash into a Truck-side smoke',
      goal: 'Reach cover from A Short without stopping in the open.',
      placements: [
        (
          ability: 'Cloudburst',
          location:
              'Place a smoke just off the near side of Truck, steering it '
              'away from the Truck face.',
        ),
        (
          ability: 'Tailwind',
          location:
              'Prime the dash from A Short cover and dash into the smoke '
              'along the open crossing.',
        ),
      ],
      holdPosition:
          'Stop against the near side of Truck and pick which smoke edge to '
          'leave from.',
      check:
          'Repeat until both feet finish inside the smoke without hitting '
          'Truck early.',
    ),
    PracticeSetup(
      id: 'bind-b-drop',
      map: PracticeMap.bind,
      title: 'Land safely from Hookah',
      goal: 'Reduce exposure during the B Window drop toward the container.',
      placements: [
        (
          ability: 'Cloudburst',
          location:
              'Throw a smoke at the floor on your Hookah-side landing '
              'route.',
        ),
        (
          ability: 'Tailwind',
          location:
              'Prime before exposing. Drop from the window, then dash in '
              'the direction of the smoke and container cover.',
        ),
      ],
      holdPosition:
          'Choose one side of the container and call it for the teammate '
          'trading the drop.',
      check:
          'Check your landing from B Hall with a partner and adjust the '
          'dash if you exit the smoke early.',
    ),
    PracticeSetup(
      id: 'bind-b-updraft',
      map: PracticeMap.bind,
      title: 'Find height over the B container',
      goal: 'Take a short off-angle on B Long from valid elevated cover.',
      placements: [
        (
          ability: 'Updraft',
          location:
              'From beside the central container, test a jump and Updraft '
              'toward a flat top you can land on. Steer toward it during '
              'the lift.',
        ),
      ],
      holdPosition:
          'Set up away from the B Garden player\'s sightline and settle '
          'before aiming at the arch.',
      check:
          'Land without falling off and confirm the Garden arch is visible '
          'from the position.',
    ),
    PracticeSetup(
      id: 'haven-c-dash',
      map: PracticeMap.haven,
      title: 'Dash to the front C boxes',
      goal: 'Give your team a safe first landing from C Long.',
      placements: [
        (
          ability: 'Cloudburst',
          location: 'Smoke the Long-side corner of the central boxes.',
        ),
        (
          ability: 'Tailwind',
          location:
              'Prime Tailwind before crossing the choke and dash down the '
              'clear side into the smoke.',
        ),
      ],
      holdPosition:
          'Make room for the second player by clearing one side of the box '
          'after you land.',
      check:
          'Check you can reach the marked corner without colliding with the '
          'box or leaving the smoke.',
    ),
    PracticeSetup(
      id: 'haven-a-updraft',
      map: PracticeMap.haven,
      title: 'Jump to an A Site off-angle',
      goal: 'Practice reaching elevated A Site cover when the exit is clear.',
      placements: [
        (
          ability: 'Updraft',
          location:
              'From beside a climbable central A Site box, jump and cast to '
              'gain the extra height. Steer toward the flat top rather than '
              'toward Tower.',
        ),
      ],
      holdPosition:
          'Land facing the approach you want to hold and get down after the '
          'first peek.',
      check:
          'Make the same landing consistently and identify which parts of A '
          'Long or Sewer you can see.',
    ),
    PracticeSetup(
      id: 'haven-b-exit',
      map: PracticeMap.haven,
      title: 'Dash out after a B Main peek',
      goal: 'Return to cover before a second opponent can trade.',
      placements: [
        (
          ability: 'Tailwind',
          location:
              'Prime from the site side of the B entrance. Pick a sideways '
              'escape toward the face of the center box, then take a short '
              'peek into Mid.',
        ),
      ],
      holdPosition:
          'Use your escape as soon as the practice target appears. Finish '
          'with the box between you and Mid.',
      check:
          'With a partner in Mid, check that they lose sight of you before '
          'they can follow the dash line.',
    ),
  ],
);

const neon = PracticeAgent(
  id: 'neon',
  name: 'Neon',
  role: PracticeRole.duelist,
  setups: [
    PracticeSetup(
      id: 'bind-a-fast-lane',
      map: PracticeMap.bind,
      title: 'Run the A Short crossing',
      goal: 'Create a visual corridor to Truck for the entry pair.',
      placements: [
        (
          ability: 'Fast Lane',
          location:
              'From the end of A Short, aim down the open run beside Truck '
              'so the walls straddle the route without ending on the '
              'nearest wall.',
        ),
      ],
      holdPosition:
          'Follow the lane to Truck cover and tell your teammate which side '
          'you leave through.',
      check:
          'Walk the path from the defenders\' side during the cast and '
          'identify any gap onto the run.',
    ),
    PracticeSetup(
      id: 'bind-b-hookah-stun',
      map: PracticeMap.bind,
      title: 'Bounce a stun under Hookah',
      goal:
          'Concuss a defender near the B Window landing without standing in '
          'the opening.',
      placements: [
        (
          ability: 'Relay Bolt',
          location:
              'From the Hookah window edge, aim the first impact at the '
              'side wall below the opening so the rebound continues onto '
              'the site-side landing.',
        ),
      ],
      holdPosition:
          'Wait for the pulse before dropping. Move toward the nearest side '
          'of the container.',
      check:
          'Check both impact circles and adjust the bounce until one covers '
          'the landing.',
    ),
    PracticeSetup(
      id: 'bind-b-garden-slide',
      map: PracticeMap.bind,
      title: 'Slide from Garden to cover',
      goal: 'Practice breaking the B Long sightline without oversliding.',
      placements: [
        (
          ability: 'High Gear',
          location:
              'Sprint from Garden cover, pick a diagonal through the arch, '
              'and initiate the slide before stepping into the wide site '
              'lane.',
        ),
      ],
      holdPosition:
          'Aim at the near side of the container as you slide and stop with '
          'cover beside you.',
      check:
          'Mark the landing with a ping and finish on the same side of the '
          'container three times.',
    ),
    PracticeSetup(
      id: 'haven-c-fast-lane',
      map: PracticeMap.haven,
      title: 'Sprint C Long into site',
      goal: 'Screen the wide entry so you can reach the near boxes.',
      placements: [
        (
          ability: 'Fast Lane',
          location:
              'Cast straight through the Long mouth along the clear side of '
              'the C boxes.',
        ),
        (
          ability: 'High Gear',
          location:
              'Sprint inside the lane and slide toward the box side before '
              'you leave it.',
        ),
      ],
      holdPosition:
          'Clear the near pocket first. Let the second player watch Garage.',
      check:
          'Check where both walls end and whether your slide finishes '
          'behind solid cover.',
    ),
    PracticeSetup(
      id: 'haven-a-sewer-stun',
      map: PracticeMap.haven,
      title: 'Bank Relay Bolt out of Sewer',
      goal: 'Hit the close site pocket without a wide swing.',
      placements: [
        (
          ability: 'Relay Bolt',
          location:
              'At the final Sewer bend, bounce the bolt off the far side of '
              'the doorway toward the close corner on site.',
        ),
      ],
      holdPosition:
          'Hold the corner during the burst, then move out to the side of '
          'the central boxes.',
      check:
          'Use a partner in the pocket to confirm which impact catches the hold.',
    ),
    PracticeSetup(
      id: 'haven-b-slide',
      map: PracticeMap.haven,
      title: 'Slide across a B Link sightline',
      goal: 'Learn a short escape from A Link cover to the B center box.',
      placements: [
        (
          ability: 'High Gear',
          location:
              'Start from the protected side of A Link and face the nearest '
              'solid side of the B center box. Start the slide as you leave '
              'the opening.',
        ),
      ],
      holdPosition:
          'Keep the slide shallow so you tuck behind the box rather than '
          'passing into the opposite Link\'s view.',
      check:
          'Have a partner watch from C Link and confirm they lose sight '
          'once you stop.',
    ),
  ],
);

const phoenix = PracticeAgent(
  id: 'phoenix',
  name: 'Phoenix',
  role: PracticeRole.duelist,
  setups: [
    PracticeSetup(
      id: 'bind-a-short-flash',
      map: PracticeMap.bind,
      title: 'Curve a flash out of A Short',
      goal: 'Blind a defender watching the Truck crossing.',
      placements: [
        (
          ability: 'Curveball',
          location:
              'Stand inside the last A Short corner. Pick the curve that '
              'carries the orb around the opening toward site, then throw '
              'while tucked behind the wall.',
        ),
      ],
      holdPosition:
          'Swing as the flash pops and clear the near side of Truck before '
          'looking deeper.',
      check:
          'Check with a partner at Truck that the pop is visible to them '
          'while your cast stays behind cover.',
    ),
    PracticeSetup(
      id: 'bind-b-hookah-fire',
      map: PracticeMap.bind,
      title: 'Clear the near floor below Hookah',
      goal: 'Make the usual B Window landing harder for a defender to hold.',
      placements: [
        (
          ability: 'Hot Hands',
          location:
              'From the window edge, place the fire on the floor tight to '
              'the landing-side cover, leaving the route you plan to use '
              'clear.',
        ),
      ],
      holdPosition:
          'Let the fire clear the pocket before dropping to a different '
          'spot by the container.',
      check:
          'Check which patch of floor burns and mark a dry landing beside it.',
    ),
    PracticeSetup(
      id: 'bind-b-blaze',
      map: PracticeMap.bind,
      title: 'Screen the Garden crossing',
      goal:
          'Use Blaze to reach the near B Site container without seeing B Hall.',
      placements: [
        (
          ability: 'Blaze',
          location:
              'Start at the B Garden arch and guide the wall across the '
              'defender-facing side of the container. Bend it away from '
              'your own running lane.',
        ),
      ],
      holdPosition:
          'Cross along the Garden side and stop behind the container rather '
          'than running through the wall.',
      check:
          'Walk the crossing with a partner watching from B Hall and adjust '
          'until the first exposed steps are screened.',
    ),
    PracticeSetup(
      id: 'haven-a-sewer-flash',
      map: PracticeMap.haven,
      title: 'Turn a flash around the Sewer exit',
      goal:
          'Protect yourself from the flash while opening the close site angle.',
      placements: [
        (
          ability: 'Curveball',
          location:
              'Stand tight to the last Sewer bend and choose the curve that '
              'sends the flash around the exit. Aim at open space beside '
              'the doorway rather than into the wall.',
        ),
      ],
      holdPosition:
          'Follow the pop with a short swing toward the central boxes.',
      check:
          'Ask a site-side partner whether the flash pops after it passes '
          'the doorway.',
    ),
    PracticeSetup(
      id: 'haven-c-run-it-back',
      map: PracticeMap.haven,
      title: 'Scout C Site with a safe return',
      goal:
          'Use the ultimate to identify a defender and return behind Long cover.',
      placements: [
        (
          ability: 'Run it Back',
          location:
              'Set the return marker behind the final solid cover on C Long '
              'with the ultimate ready. Use the empowered life to check the '
              'near box, then one back site angle.',
        ),
      ],
      holdPosition:
          'Tell your partner where the marker is so they can protect it if '
          'a defender pushes Long.',
      check:
          'When the ultimate ends, confirm you return outside the sightline '
          'from C Site.',
    ),
    PracticeSetup(
      id: 'haven-b-retake-fire',
      map: PracticeMap.haven,
      title: 'Force a B plant player off the box',
      goal: 'Clear the near spike pocket from A Link before you retake.',
      placements: [
        (
          ability: 'Hot Hands',
          location:
              'From the A Link doorway, throw toward the floor at the side '
              'of the center box where the planted spike or holder is '
              'visible.',
        ),
      ],
      holdPosition:
          'Hold the escape around the box instead of walking into your own '
          'fire while retaking with a teammate.',
      check:
          'Check that the fire reaches the chosen box corner without '
          'forcing your partner into it.',
    ),
  ],
);

const raze = PracticeAgent(
  id: 'raze',
  name: 'Raze',
  role: PracticeRole.duelist,
  setups: [
    PracticeSetup(
      id: 'bind-a-lamps-clear',
      map: PracticeMap.bind,
      title: 'Send Boom Bot through Lamps',
      goal: 'Scout the hallway before you follow the A Short entry.',
      placements: [
        (
          ability: 'Boom Bot',
          location:
              'Set up at the A Short-side Lamps entrance. Aim down the '
              'hall, adjusting the first wall bounce so the bot continues '
              'toward the bend.',
        ),
      ],
      holdPosition: 'Peek with the bot and check the corner it cannot see.',
      check:
          'Follow the bot in a custom game and verify it travels past the '
          'first bend without bouncing back at you.',
    ),
    PracticeSetup(
      id: 'bind-b-hookah-satchel',
      map: PracticeMap.bind,
      title: 'Satchel from Hookah to container',
      goal: 'Use a single Blast Pack to reach cover from B Window.',
      placements: [
        (
          ability: 'Blast Pack',
          location:
              'Place the pack on the floor just inside the window. Jump '
              'forward and detonate when the pack is behind and below you, '
              'steering toward the near side of the container.',
        ),
      ],
      holdPosition:
          'Pick a landing you can trade from and get your gun out after the '
          'movement.',
      check:
          'Mark the spot and repeat until you land next to cover instead of '
          'crossing into B Hall\'s view.',
    ),
    PracticeSetup(
      id: 'bind-b-garden-nade',
      map: PracticeMap.bind,
      title: 'Grenade the Garden choke',
      goal: 'Stall attackers as they exit B Long onto site.',
      placements: [
        (
          ability: 'Paint Shells',
          location:
              'From behind the B container, throw through or just under the '
              'Garden arch so the first explosion lands near its site-side '
              'edge.',
        ),
      ],
      holdPosition:
          'Hold the next safe peek and wait until the cluster explosions '
          'finish before swinging.',
      check:
          'Check in a custom game that the first burst and clusters cover '
          'the arch rather than all landing behind it.',
    ),
    PracticeSetup(
      id: 'haven-a-sewer-bot',
      map: PracticeMap.haven,
      title: 'Scout the A Sewer exit',
      goal: 'Send the bot into the near site pocket before the entry crosses.',
      placements: [
        (
          ability: 'Boom Bot',
          location:
              'From the final Sewer bend, aim the bot out of the exit '
              'toward the wall that guides it past the close site corner.',
        ),
      ],
      holdPosition:
          'Follow the bot far enough to trade, leaving a second player to '
          'watch A Long.',
      check:
          'Track the bot\'s turn and adjust the angle if it misses the '
          'doorway or returns toward Sewer.',
    ),
    PracticeSetup(
      id: 'haven-c-paint',
      map: PracticeMap.haven,
      title: 'Clear the back C box pocket',
      goal:
          'Force a defender away from the back site cover before the C Long '
          'team crosses.',
      placements: [
        (
          ability: 'Paint Shells',
          location:
              'From the C Long mouth, arc the grenade around the side of '
              'the central boxes into the chosen back-site pocket.',
        ),
      ],
      holdPosition:
          'Let the cluster finish before your teammate swings into that '
          'side.',
      check:
          'Stand in the target pocket during a safe custom check and verify '
          'where the blasts land.',
    ),
    PracticeSetup(
      id: 'haven-b-satchel',
      map: PracticeMap.haven,
      title: 'Take space beside the B center box',
      goal: 'Practice a short, controlled satchel entry from Mid.',
      placements: [
        (
          ability: 'Blast Pack',
          location:
              'Drop a pack just before the B Main threshold. Move past it '
              'and pop it with a low forward jump toward the near face of '
              'the center box.',
        ),
      ],
      holdPosition:
          'Stop at the face your teammates can see. Clear the adjacent Link '
          'only after landing.',
      check:
          'Repeat without touching the doorway frame or landing on the far '
          'side of the center box.',
    ),
  ],
);

const reyna = PracticeAgent(
  id: 'reyna',
  name: 'Reyna',
  role: PracticeRole.duelist,
  setups: [
    PracticeSetup(
      id: 'bind-a-leer',
      map: PracticeMap.bind,
      title: 'Place Leer high for A Short',
      goal: 'Divide a defender\'s attention from the Truck crossing.',
      placements: [
        (
          ability: 'Leer',
          location:
              'From A Short cover, send the eye into open space above the A '
              'Site entry route, away from the exact height of your '
              'teammate\'s peek.',
        ),
      ],
      holdPosition:
          'Swing with the entry once the eye is visible from site. Clear '
          'the close Truck angle first.',
      check:
          'Check from the defender\'s view that the eye can be seen and '
          'sits away from your body line.',
    ),
    PracticeSetup(
      id: 'bind-b-hookah-leer',
      map: PracticeMap.bind,
      title: 'Send Leer through Hookah cover',
      goal: 'Give your teammate a window to drop toward B Site.',
      placements: [
        (
          ability: 'Leer',
          location:
              'From inside Hookah, cast through the window-side wall so the '
              'eye settles over the landing and is visible from B Hall or '
              'the container.',
        ),
      ],
      holdPosition: 'Call the cast, then drop or trade with the first player.',
      check:
          'Place a defender near the container and verify the eye appears '
          'in their sightline before you drop.',
    ),
    PracticeSetup(
      id: 'bind-b-dismiss',
      map: PracticeMap.bind,
      title: 'Dismiss back behind Garden cover',
      goal: 'Practice escaping after an opening B Long duel.',
      placements: [
        (
          ability: 'Dismiss',
          location:
              'In a custom duel, start beside the B Garden arch with a '
              'clear retreat. After earning a Soul Orb, trigger Dismiss and '
              'move back through the arch.',
        ),
      ],
      holdPosition:
          'Finish behind the Garden wall with your crosshair ready for a '
          'chase.',
      check:
          'Confirm the effect ends after you break the site sightline, '
          'rather than in the doorway.',
    ),
    PracticeSetup(
      id: 'haven-c-leer',
      map: PracticeMap.haven,
      title: 'Float Leer above the C entry',
      goal: 'Challenge a defender looking down C Long while your team crosses.',
      placements: [
        (
          ability: 'Leer',
          location:
              'From the end of C Long, aim the eye above and slightly to '
              'the side of your crossing route so the central boxes do not '
              'hide it.',
        ),
      ],
      holdPosition:
          'Swing just after it appears and help trade around the front of '
          'the boxes.',
      check:
          'Check from back site that the eye is visible without forcing '
          'your teammate to peek first.',
    ),
    PracticeSetup(
      id: 'haven-a-devour',
      map: PracticeMap.haven,
      title: 'Heal behind the A Site boxes',
      goal:
          'Practice resetting after a fight without retreating out of the '
          'orb\'s line.',
      placements: [
        (
          ability: 'Devour',
          location:
              'Set up a custom duel beside the central A Site boxes. After '
              'earning an orb near the box edge, activate Devour only if '
              'you can keep the required line while staying protected.',
        ),
      ],
      holdPosition:
          'Use the box to break the second defender\'s angle. Avoid walking '
          'back into A Long to keep the heal going.',
      check:
          'Compare the heal from partial cover and from fully behind the '
          'box to learn when the tether breaks.',
    ),
    PracticeSetup(
      id: 'haven-b-dismiss',
      map: PracticeMap.haven,
      title: 'Exit a B peek through A Link',
      goal: 'Use Dismiss to avoid a trade after a B Site duel.',
      placements: [
        (
          ability: 'Dismiss',
          location:
              'Start on the A Link side of the center box. After a '
              'qualifying elimination, Dismiss and take the short route '
              'through the A Link doorway.',
        ),
      ],
      holdPosition:
          'Release the angle once deep enough in Link to avoid a second B '
          'Main player.',
      check:
          'Use a custom partner to check where the effect ends relative to '
          'the doorway.',
    ),
  ],
);

const waylay = PracticeAgent(
  id: 'waylay',
  name: 'Waylay',
  role: PracticeRole.duelist,
  setups: [
    PracticeSetup(
      id: 'bind-a-refract',
      map: PracticeMap.bind,
      title: 'Return to A Short after a probe',
      goal: 'Spot the near Truck defender and return to cover.',
      placements: [
        (
          ability: 'Refract',
          location:
              'Set your return point behind the last A Short corner. Peek '
              'toward the near side of Truck, then reactivate within the '
              'window.',
        ),
      ],
      holdPosition:
          'Land behind the corner and call the position before the team '
          'enters.',
      check:
          'Repeat while a partner holds Truck. Confirm your return point is '
          'screened from that angle.',
    ),
    PracticeSetup(
      id: 'bind-b-saturate',
      map: PracticeMap.bind,
      title: 'Hinder the Hookah landing defender',
      goal: 'Give the B Window drop a short opening.',
      placements: [
        (
          ability: 'Saturate',
          location:
              'From the window edge, throw at the site floor by the closest '
              'defender pocket beside the container.',
        ),
      ],
      holdPosition:
          'Wait for the burst, then drop to the side of the landing away '
          'from the effect\'s center.',
      check:
          'Have a partner hold the intended pocket and verify they are '
          'affected while your starting spot is clear.',
    ),
    PracticeSetup(
      id: 'bind-b-lightspeed',
      map: PracticeMap.bind,
      title: 'Dash from Garden to the B container',
      goal:
          'Enter on a controlled two-part path rather than through the '
          'center of site.',
      placements: [
        (
          ability: 'Lightspeed',
          location:
              'Start at the Garden arch. Aim the first dash along the open '
              'site lane and angle the second toward the near face of the '
              'central container.',
        ),
      ],
      holdPosition:
          'Turn toward Hookah after landing and hold until the second '
          'player arrives.',
      check:
          'Check that neither dash hits the arch frame and the landing is '
          'out of B Hall\'s direct view.',
    ),
    PracticeSetup(
      id: 'haven-c-entry-return',
      map: PracticeMap.haven,
      title: 'Probe the C boxes and return',
      goal: 'Get early information without committing to the back site fight.',
      placements: [
        (ability: 'Refract', location: 'Anchor behind the final C Long cover.'),
        (
          ability: 'Lightspeed',
          location:
              'Dash along the clear side of the front boxes, check the '
              'first angle, then trigger Refract while it is active.',
        ),
      ],
      holdPosition:
          'Call the defender\'s location from behind the Long cover before '
          'repeating the entry.',
      check:
          'Verify the anchor is safe and that you see the intended side of '
          'the boxes on the outbound path.',
    ),
    PracticeSetup(
      id: 'haven-a-saturate',
      map: PracticeMap.haven,
      title: 'Hinder the A Sewer close hold',
      goal:
          'Keep a near-site defender from comfortably following the Sewer swing.',
      placements: [
        (
          ability: 'Saturate',
          location:
              'At the final Sewer bend, throw the cluster at the floor just '
              'outside the exit on the defender\'s side.',
        ),
      ],
      holdPosition:
          'Follow your teammate through the side of the doorway that keeps '
          'their trade clear.',
      check:
          'Check with a partner at the close corner that the burst reaches them.',
    ),
    PracticeSetup(
      id: 'haven-b-return',
      map: PracticeMap.haven,
      title: 'Refract out after checking B Link',
      goal: 'Probe a rotation angle and return to Mid-side cover.',
      placements: [
        (
          ability: 'Refract',
          location:
              'Put the return point behind the Mid Courtyard doorway. Step '
              'to the near face of the B center box, look toward the chosen '
              'Link and return before the anchor ends.',
        ),
      ],
      holdPosition:
          'Tell the team which Link you checked and which one is still open.',
      check:
          'Mark the point and verify you return out of both Link sightlines.',
    ),
  ],
);

const yoru = PracticeAgent(
  id: 'yoru',
  name: 'Yoru',
  role: PracticeRole.duelist,
  setups: [
    PracticeSetup(
      id: 'bind-a-blindside',
      map: PracticeMap.bind,
      title: 'Bounce a flash past Truck',
      goal: 'Pop a flash on site before the A Short swing.',
      placements: [
        (
          ability: 'Blindside',
          location:
              'From Short cover, aim the fragment at a hard surface just '
              'past the doorway on the Truck side. Pick a bounce that pops '
              'in site defenders\' view.',
        ),
      ],
      holdPosition:
          'Stay tucked until the pop, then swing with a teammate toward '
          'Truck.',
      check:
          'Have a partner at Truck and confirm the flash windup starts '
          'after contact on the intended surface.',
    ),
    PracticeSetup(
      id: 'bind-b-fakeout',
      map: PracticeMap.bind,
      title: 'Send the clone out of Hookah',
      goal: 'Make a Hookah defender react before you take the real drop.',
      placements: [
        (
          ability: 'Fakeout',
          location:
              'From inside B Window, face the part of the opening where you '
              'want the decoy to move and send it out first.',
        ),
      ],
      holdPosition:
          'Watch from the edge and take a different route off the window '
          'when the defender commits.',
      check:
          'Follow the clone in the custom game and verify it clears the '
          'window route rather than walking into a wall.',
    ),
    PracticeSetup(
      id: 'bind-b-gatecrash',
      map: PracticeMap.bind,
      title: 'Keep a Garden escape anchor',
      goal: 'Take a B Site peek with a safe teleport back to B Long.',
      placements: [
        (
          ability: 'Gatecrash',
          location:
              'Place a stationary tether behind the B Long-side Garden '
              'corner. Check its icon before exposing yourself at the site '
              'arch.',
        ),
      ],
      holdPosition:
          'Peek the near side of the container, then teleport as soon as '
          'you have the information.',
      check:
          'Verify your return is behind the corner and that a defender on '
          'site cannot see the landing.',
    ),
    PracticeSetup(
      id: 'haven-c-blindside',
      map: PracticeMap.haven,
      title: 'Bounce a C Long entry flash',
      goal:
          'Flash a defender at the front boxes while the entry waits behind cover.',
      placements: [
        (
          ability: 'Blindside',
          location:
              'From the C Long mouth, aim at the exposed face or side wall '
              'beside the boxes so the bounce winds up out on site.',
        ),
      ],
      holdPosition:
          'Call the flash and turn away until it pops, then follow the '
          'entry.',
      check:
          'Check from the target angle that the pop is visible and that the '
          'C Long wall covers your starting spot.',
    ),
    PracticeSetup(
      id: 'haven-a-fakeout',
      map: PracticeMap.haven,
      title: 'Send a clone through A Sewer',
      goal:
          'Draw a reaction from a close site defender before the Sewer swing.',
      placements: [
        (
          ability: 'Fakeout',
          location:
              'Align the clone down the open part of the exit. If placing '
              'it first, point it through the doorway before activating '
              'from cover.',
        ),
      ],
      holdPosition:
          'Follow from a different side than the clone once the defender '
          'reacts.',
      check:
          'Check the decoy reaches the site side without stopping on the '
          'Sewer wall.',
    ),
    PracticeSetup(
      id: 'haven-b-gatecrash',
      map: PracticeMap.haven,
      title: 'Set a safe B retake return',
      goal:
          'Use a tether to get back behind A Link after checking a B Site angle.',
      placements: [
        (
          ability: 'Gatecrash',
          location:
              'Place the stationary tether deep enough in A Link to break '
              'the B sightline. Peek to the near edge of the B center box '
              'before using the return.',
        ),
      ],
      holdPosition:
          'Teleport before the chosen angle can be doubly swung. Keep a '
          'teammate watching the Link.',
      check:
          'Verify where you reappear and how quickly you can return to solid cover.',
    ),
  ],
);
