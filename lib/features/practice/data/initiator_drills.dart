import '../practice_setup.dart';

const breach = PracticeAgent(
  id: 'breach',
  name: 'Breach',
  role: PracticeRole.initiator,
  setups: [
    PracticeSetup(
      id: 'bind-a-fault',
      map: PracticeMap.bind,
      title: 'Stun the A Short crossing',
      goal:
          'Catch defenders playing the front side of Truck for an A Short entry.',
      placements: [
        (
          ability: 'Fault Line',
          location:
              'From behind the last A Short wall, line the indicator '
              'through the near side of Truck and charge it far enough to '
              'reach the holding spot.',
        ),
      ],
      holdPosition:
          'Call the stun and keep allies off its line until it fires, then '
          'swing with the entry.',
      check:
          'Check with a partner at Truck where the stun ends before '
          'adjusting the charge.',
    ),
    PracticeSetup(
      id: 'bind-b-flash',
      map: PracticeMap.bind,
      title: 'Flash the Hookah drop',
      goal:
          'Blind a defender waiting below B Window while the dropper stays tucked.',
      placements: [
        (
          ability: 'Flashpoint',
          location:
              'Target the solid wall beside B Window so the flash appears '
              'on the site side, outside the dropper\'s cover.',
        ),
      ],
      holdPosition:
          'Have the entry turn away and drop after the flash pops. Follow '
          'from the window edge.',
      check:
          'From B Site, confirm the flash appears on the intended face and '
          'reaches the landing hold.',
    ),
    PracticeSetup(
      id: 'bind-b-aftershock',
      map: PracticeMap.bind,
      title: 'Clear B Elbow through cover',
      goal: 'Force a defender out of the first bend without wide-peeking it.',
      placements: [
        (
          ability: 'Aftershock',
          location:
              'From the site side of Elbow, target the near wall so the '
              'blast reaches the first pocket around the bend.',
        ),
      ],
      holdPosition:
          'Hold the exit of Elbow for movement. Let the bursts finish '
          'before walking in.',
      check:
          'Place a partner in the target pocket and verify the blast reaches them.',
    ),
    PracticeSetup(
      id: 'haven-c-fault',
      map: PracticeMap.haven,
      title: 'Stun the line beside the C boxes',
      goal: 'Clear one side of the C Long entry with a straight Fault Line.',
      placements: [
        (
          ability: 'Fault Line',
          location:
              'From the covered side of C Long, align the charge along the '
              'lane beside the central boxes toward back site.',
        ),
      ],
      holdPosition:
          'Have your duelist wait to one side until it goes off, then '
          'follow the stun together.',
      check:
          'With a partner at back site, check the charge length reaches '
          'their spot without aiming through your entry.',
    ),
    PracticeSetup(
      id: 'haven-a-flash',
      map: PracticeMap.haven,
      title: 'Flash the A Sewer exit',
      goal: 'Give the entry a protected swing onto A Site.',
      placements: [
        (
          ability: 'Flashpoint',
          location:
              'In A Sewer, target the solid panel beside the exit so '
              'Flashpoint appears facing the close site pocket.',
        ),
      ],
      holdPosition:
          'Get out after the flash while your partner clears the first '
          'corner.',
      check:
          'With a partner by the central boxes, test which wall face makes '
          'the flash visible from their angle.',
    ),
    PracticeSetup(
      id: 'haven-b-aftershock',
      map: PracticeMap.haven,
      title: 'Clear the far side of the B box',
      goal:
          'Threaten a post-plant holder across the center box without '
          'peeking them first.',
      placements: [
        (
          ability: 'Aftershock',
          location:
              'From the near side on a B retake, place the cast through the '
              'central box toward the chosen post-plant pocket. Check the '
              'placement indicator before firing.',
        ),
      ],
      holdPosition:
          'Hold the other side of the box for a player escaping the pulses.',
      check:
          'With a partner by the chosen face, check which part of the '
          'pocket the pulses reach.',
    ),
  ],
);

const fade = PracticeAgent(
  id: 'fade',
  name: 'Fade',
  role: PracticeRole.initiator,
  setups: [
    PracticeSetup(
      id: 'bind-a-haunt',
      map: PracticeMap.bind,
      title: 'Scan the Truck side of A',
      goal: 'Get information on open A Site angles before crossing from Short.',
      placements: [
        (
          ability: 'Haunt',
          location:
              'From A Short, toss onto a visible flat surface on the Truck '
              'side or a nearby ledge. Use the drop command once it is '
              'above the chosen surface.',
        ),
      ],
      holdPosition:
          'Stay tucked until the scan, then tell your entry which box faces '
          'it could not see.',
      check:
          'In a custom game, compare a partner in the open by Truck with '
          'one hidden behind it.',
    ),
    PracticeSetup(
      id: 'bind-b-prowler',
      map: PracticeMap.bind,
      title: 'Sweep Hookah with a Prowler',
      goal:
          'Check the right or left close pocket before committing to B Window.',
      placements: [
        (
          ability: 'Prowler',
          location:
              'Send it from B Short and guide it around the entry corner '
              'toward the pocket your gun cannot clear from cover.',
        ),
      ],
      holdPosition:
          'Follow behind it and clear the opposite corner with your gun.',
      check:
          'Watch the path to confirm it makes the turn without clipping the '
          'doorway.',
    ),
    PracticeSetup(
      id: 'bind-b-seize',
      map: PracticeMap.bind,
      title: 'Hold attackers at the Garden arch',
      goal:
          'Keep a B Long attacker inside a tight space long enough for your '
          'partner to react.',
      placements: [
        (
          ability: 'Seize',
          location:
              'From behind the B container, throw the knot so it lands just '
              'site-side of the Garden arch. Drop it early if the arc '
              'carries it too deep.',
        ),
      ],
      holdPosition:
          'Wait behind cover and have your partner take the angle on the '
          'tether cue.',
      check:
          'Have a partner walk through the arch to check whether their '
          'first step is inside the catch area.',
    ),
    PracticeSetup(
      id: 'haven-c-haunt',
      map: PracticeMap.haven,
      title: 'Scan the front of C Site',
      goal:
          'Reveal an open defender and learn which sides of the boxes stay hidden.',
      placements: [
        (
          ability: 'Haunt',
          location:
              'From the C Long mouth, toss the eye toward a visible surface '
              'near the front of the central boxes. Drop it onto the '
              'intended surface rather than behind the box.',
        ),
      ],
      holdPosition:
          'Call the result and let the entry clear the unscanned side by '
          'hand.',
      check:
          'Place a partner on each side of the boxes and compare whether '
          'the eye can see them.',
    ),
    PracticeSetup(
      id: 'haven-a-prowler',
      map: PracticeMap.haven,
      title: 'Clear the near A Sewer pocket',
      goal: 'Check close site cover while your entry waits in Sewer.',
      placements: [
        (
          ability: 'Prowler',
          location:
              'Release from the last Sewer bend and steer through the exit '
              'toward the corner immediately outside.',
        ),
      ],
      holdPosition:
          'Follow at trade distance with a teammate covering the alternate '
          'site angle.',
      check:
          'Check the Prowler turns past the frame and takes the defender\'s path.',
    ),
    PracticeSetup(
      id: 'haven-b-seize',
      map: PracticeMap.haven,
      title: 'Tether the B default pocket',
      goal: 'Deny an easy retreat around the center box during a retake.',
      placements: [
        (
          ability: 'Seize',
          location:
              'From A Link, throw the knot beside the open side of the B '
              'center box where you expect the post-plant holder. Drop it '
              'as it reaches the near edge of that space.',
        ),
      ],
      holdPosition: 'Hold their route around the box after the knot activates.',
      check:
          'Test with a partner in the pocket and adjust if the knot catches '
          'only the open site floor.',
    ),
  ],
);

const gekko = PracticeAgent(
  id: 'gekko',
  name: 'Gekko',
  role: PracticeRole.initiator,
  setups: [
    PracticeSetup(
      id: 'bind-a-dizzy',
      map: PracticeMap.bind,
      title: 'Toss a recoverable Dizzy for A Short',
      goal: 'Check the Truck crossing without leaving the orb deep on site.',
      placements: [
        (
          ability: 'Dizzy',
          location:
              'From the end of A Short, send Dizzy up near the doorway so '
              'it gets a view toward Truck. Use a short throw on the entry '
              'side.',
        ),
      ],
      holdPosition:
          'Wait for its shots and call the direction. Pick it up once your '
          'team has cleared the landing.',
      check: 'Track both the sightline and the pickup spot in a custom game.',
    ),
    PracticeSetup(
      id: 'bind-b-wingman',
      map: PracticeMap.bind,
      title: 'Plant with Wingman from B Garden',
      goal: 'Send the spike across while a teammate holds B Hall.',
      placements: [
        (
          ability: 'Wingman',
          location:
              'Carry the spike to the Garden arch. Select a legal site '
              'plant beside the central container and use Wingman\'s plant '
              'command.',
        ),
      ],
      holdPosition:
          'Watch the route from the arch instead of following right behind '
          'him. Let a teammate cover the angle he passes.',
      check:
          'Use a custom game to confirm Wingman can path to the selected '
          'spot and finish the plant.',
    ),
    PracticeSetup(
      id: 'bind-b-mosh',
      map: PracticeMap.bind,
      title: 'Clear the Hookah landing with Mosh',
      goal: 'Clear a defender under B Window before the drop.',
      placements: [
        (
          ability: 'Mosh Pit',
          location:
              'From the inside window edge, throw down to the floor beside '
              'the landing, favoring the side a defender would use for '
              'cover.',
        ),
      ],
      holdPosition:
          'Wait for Mosh to burst, then drop toward the container with a '
          'teammate.',
      check:
          'Check that the landing-side cover sits inside the final affected area.',
    ),
    PracticeSetup(
      id: 'haven-a-dizzy',
      map: PracticeMap.haven,
      title: 'Clear A Sewer with a high Dizzy toss',
      goal:
          'See whether the close A Site peeker reacts before your entry swings.',
      placements: [
        (
          ability: 'Dizzy',
          location:
              'From the last Sewer bend, toss up through the opening so '
              'Dizzy can see the nearby site pocket. Keep the throw short '
              'enough to recover later.',
        ),
      ],
      holdPosition:
          'Call any shot direction. Wait for the entry to clear the exit '
          'before retrieving it.',
      check:
          'Have a partner hold the exit and test whether Dizzy sees them '
          'before hitting the far box.',
    ),
    PracticeSetup(
      id: 'haven-c-wingman',
      map: PracticeMap.haven,
      title: 'Use Wingman for a C retake defuse',
      goal: 'Give your team a way to cover a defuse from two angles.',
      placements: [
        (
          ability: 'Wingman',
          location:
              'After a partner plants on the C Long-facing side of the '
              'boxes, select the planted spike and send Wingman with the '
              'defuse command from site cover.',
        ),
      ],
      holdPosition:
          'Hold C Long yourself while a teammate watches the Garage side.',
      check:
          'Verify Wingman reaches the spike and you can watch Long without '
          'standing on the defuse spot.',
    ),
    PracticeSetup(
      id: 'haven-b-mosh',
      map: PracticeMap.haven,
      title: 'Delay a plant at the B box',
      goal: 'Make a planter move away from the side of the B center box.',
      placements: [
        (
          ability: 'Mosh Pit',
          location:
              'From A Link, throw at the floor beside the chosen default '
              'plant face, aiming clear of the Link doorway frame.',
        ),
      ],
      holdPosition:
          'Hold the escape path around the box and use the burst as the '
          'timing cue for your retake.',
      check:
          'Place a marker at the plant spot and verify the Mosh area reaches it.',
    ),
  ],
);

const kayo = PracticeAgent(
  id: 'kayo',
  name: 'KAY/O',
  role: PracticeRole.initiator,
  setups: [
    PracticeSetup(
      id: 'bind-a-knife',
      map: PracticeMap.bind,
      title: 'Suppress the Truck-side hold',
      goal: 'Check for nearby defenders on A before the first A Short cross.',
      placements: [
        (
          ability: 'ZERO/point',
          location:
              'From A Short, stick the knife to a reachable wall by Truck '
              'or the site-side Lamps opening. Place it where it can scan '
              'the hold without being easy to shoot from Short.',
        ),
      ],
      holdPosition:
          'Push as your partner reacts to the detection result. Clear '
          'pockets outside the scan normally.',
      check:
          'With a partner on site, check the detection at Truck and then '
          'farther toward Showers.',
    ),
    PracticeSetup(
      id: 'bind-b-flash',
      map: PracticeMap.bind,
      title: 'Short-toss FLASH/drive below Hookah',
      goal:
          'Pop a flash in a site defender\'s sightline while the entry '
          'stays inside B Window.',
      placements: [
        (
          ability: 'FLASH/drive',
          location:
              'From inside Hookah, use the short throw toward the site '
              'floor by the window landing. Aim away from the wall '
              'immediately behind you.',
        ),
      ],
      holdPosition:
          'Call the pop and turn away before dropping. Trade the entry on '
          'the closest angle.',
      check:
          'Test with a partner by the B container and confirm they see it '
          'before you leave cover.',
    ),
    PracticeSetup(
      id: 'bind-b-frag',
      map: PracticeMap.bind,
      title: 'Clear B Elbow\'s first pocket',
      goal: 'Make a defender give up the close Elbow hold.',
      placements: [
        (
          ability: 'FRAG/ment',
          location:
              'From B Site cover, throw to the floor just around the Elbow '
              'corner so the pulses center on the pocket.',
        ),
      ],
      holdPosition:
          'Wait out the pulses and then clear the rest of Elbow with a '
          'teammate.',
      check:
          'Verify the center sits past the doorway and that the close '
          'corner is hit.',
    ),
    PracticeSetup(
      id: 'haven-c-suppress',
      map: PracticeMap.haven,
      title: 'Suppress the front C Site hold',
      goal:
          'Check whether defenders are close enough to contest the C Long rush.',
      placements: [
        (
          ability: 'ZERO/point',
          location:
              'From Long cover, stick the knife to a wall or face near the '
              'front of the C Site boxes. Keep the placement close to the '
              'spot you want to scan.',
        ),
      ],
      holdPosition:
          'Call the knife result before the entry turns the corner. Check '
          'the far corners separately.',
      check:
          'Test one setup with a partner close to the boxes and another '
          'with them playing deep in Garage.',
    ),
    PracticeSetup(
      id: 'haven-a-pop',
      map: PracticeMap.haven,
      title: 'Flash through the A Sewer exit',
      goal: 'Blind the close site angle before a two-player swing.',
      placements: [
        (
          ability: 'FLASH/drive',
          location:
              'From the final Sewer bend, underhand the flash through the '
              'exit at an angle that pops on the site side.',
        ),
      ],
      holdPosition:
          'Call for the entry to stay behind the bend until the flash pops, '
          'then follow their path.',
      check:
          'Verify a defender outside the exit sees the pop while your '
          'teammate behind the bend does not.',
    ),
    PracticeSetup(
      id: 'haven-b-deny',
      map: PracticeMap.haven,
      title: 'FRAG the B default plant',
      goal: 'Push a planter out from beside the center box.',
      placements: [
        (
          ability: 'FRAG/ment',
          location:
              'Throw from the B end of A Link so the grenade lands at the '
              'exposed plant spot rather than striking the box face.',
        ),
      ],
      holdPosition:
          'Hold the escape around that side instead of walking through the '
          'pulses.',
      check:
          'Check the grenade remains beside the plant mark after the throw '
          'and covers the intended floor.',
    ),
  ],
);

const skye = PracticeAgent(
  id: 'skye',
  name: 'Skye',
  role: PracticeRole.initiator,
  setups: [
    PracticeSetup(
      id: 'bind-a-hawk',
      map: PracticeMap.bind,
      title: 'Curve a hawk around A Short',
      goal:
          'Flash defenders on the Truck crossing while staying in Short cover.',
      placements: [
        (
          ability: 'Guiding Light',
          location:
              'Guide the hawk through the site mouth and off to the Truck '
              'side. Detonate once it is visible from the long site angle.',
        ),
      ],
      holdPosition:
          'Make a call before the pop so your entry can turn away, then '
          'swing with them.',
      check:
          'With two players, confirm the flash reaches a defender by Truck '
          'and does not catch the entry behind cover.',
    ),
    PracticeSetup(
      id: 'bind-b-dog',
      map: PracticeMap.bind,
      title: 'Scout Hookah before entering',
      goal:
          'Clear B Window\'s close corners without committing your player model.',
      placements: [
        (
          ability: 'Trailblazer',
          location:
              'Launch from B Short cover. Steer through the doorway and '
              'check each close pocket before making the leap if a defender '
              'is there.',
        ),
      ],
      holdPosition:
          'Save enough time to call where teammates should clear before you '
          'take control again.',
      check:
          'Use a partner in an inside corner and check you can see their '
          'spot on the route.',
    ),
    PracticeSetup(
      id: 'bind-b-heal',
      map: PracticeMap.bind,
      title: 'Heal the B Garden entry pair',
      goal:
          'Restore injured teammates while both keep their cover before a '
          'second push.',
      placements: [
        (
          ability: 'Regrowth',
          location:
              'Gather behind one of the B Garden walls, with visible hurt '
              'allies in range, and hold the heal while your uninjured '
              'player watches the arch.',
        ),
      ],
      holdPosition:
          'Call when the heal finishes so the team can retake position '
          'together.',
      check:
          'Have a teammate take damage in a custom game and confirm they '
          'heal without stepping into the arch.',
    ),
    PracticeSetup(
      id: 'haven-a-dog',
      map: PracticeMap.haven,
      title: 'Clear the A Sewer exit with Trailblazer',
      goal: 'Scout the close site pocket before heading through the doorway.',
      placements: [
        (
          ability: 'Trailblazer',
          location:
              'Launch from behind the last Sewer bend. Steer through the '
              'exit and use the leap for the selected close pocket if '
              'contested.',
        ),
      ],
      holdPosition:
          'Call whether the pocket is clear. Re-equip before the team '
          'pushes past your cover.',
      check:
          'Practice tracing the route without the animal slowing at the '
          'doorway frame.',
    ),
    PracticeSetup(
      id: 'haven-c-hawk',
      map: PracticeMap.haven,
      title: 'Pop a hawk beside the C boxes',
      goal: 'Flash back site from C Long without exposing yourself to cast.',
      placements: [
        (
          ability: 'Guiding Light',
          location:
              'From the mouth of C Long, steer around the side of the '
              'central boxes and detonate where a back-site defender can '
              'see it.',
        ),
      ],
      holdPosition:
          'Warn teammates on the C site side and cross with the entry once '
          'the flash goes off.',
      check:
          'Put a partner by back-site cover and check which side of the '
          'boxes offers a clear flash line.',
    ),
    PracticeSetup(
      id: 'haven-b-heal',
      map: PracticeMap.haven,
      title: 'Reset behind the B Site box',
      goal: 'Help your entry pair recover without giving up the box.',
      placements: [
        (
          ability: 'Regrowth',
          location:
              'Use the sheltered face of the central B Site box. Keep '
              'injured allies visible and close as you channel, with a '
              'teammate watching the open Link.',
        ),
      ],
      holdPosition:
          'Hold until the heal reaches your teammates, then split to cover '
          'each Link again.',
      check:
          'With an injured custom partner, confirm they can keep cover '
          'while remaining in range.',
    ),
  ],
);

const sova = PracticeAgent(
  id: 'sova',
  name: 'Sova',
  role: PracticeRole.initiator,
  setups: [
    PracticeSetup(
      id: 'bind-a-recon',
      map: PracticeMap.bind,
      title: 'Scan A from the Short entrance',
      goal: 'Reveal defenders where they peek Truck before the team crosses.',
      placements: [
        (
          ability: 'Recon Bolt',
          location:
              'From A Short, send a direct arrow to a high, visible wall on '
              'A Site that faces Truck\'s Short side. Start with no bounce '
              'and tune the charge to hit the wall.',
        ),
      ],
      holdPosition:
          'Call which side is seen. Ask the entry to clear the box faces '
          'hidden from the arrow.',
      check:
          'With a partner, compare a spot in front of Truck with a spot '
          'directly behind it.',
    ),
    PracticeSetup(
      id: 'bind-b-drone',
      map: PracticeMap.bind,
      title: 'Drone both Hookah pockets',
      goal: 'Clear the corners on the way from B Short to B Window.',
      placements: [
        (
          ability: 'Owl Drone',
          location:
              'Launch behind cover on B Short. Fly through the Hookah '
              'doorway and pan to each close corner before continuing to '
              'the window.',
        ),
      ],
      holdPosition:
          'Follow the drone with a teammate to trade if a defender shoots '
          'it.',
      check:
          'Place a partner in one corner and try to tag them without '
          'getting stuck on the doorway.',
    ),
    PracticeSetup(
      id: 'bind-b-shock',
      map: PracticeMap.bind,
      title: 'Shock the Garden arch',
      goal:
          'Pressure an attacker crossing from B Garden without taking the '
          'duel first.',
      placements: [
        (
          ability: 'Shock Bolt',
          location:
              'From the B Site face of the container, use a direct low shot '
              'toward the site edge of the Garden arch. Adjust charge to '
              'put the explosion on the floor at the threshold.',
        ),
      ],
      holdPosition:
          'Stay behind cover until the shot lands. Let another defender '
          'hold the angle while you have the bow out.',
      check:
          'Check where the arrow detonates and verify it covers the route '
          'out of Garden.',
    ),
    PracticeSetup(
      id: 'haven-c-recon',
      map: PracticeMap.haven,
      title: 'Get a C Site scan from Long',
      goal: 'Learn which side of the central boxes an open Recon can see.',
      placements: [
        (
          ability: 'Recon Bolt',
          location:
              'From the C Long mouth, hit a high visible surface at the '
              'back of C Site with a direct shot. Use the side of the box '
              'you want to scan as a guide to where the arrow should face.',
        ),
      ],
      holdPosition:
          'Call the scan from Long while your entry clears the blind side '
          'by hand.',
      check:
          'Have a partner move to both sides of the boxes and note where '
          'line of sight is blocked.',
    ),
    PracticeSetup(
      id: 'haven-a-drone',
      map: PracticeMap.haven,
      title: 'Scout the first A Sewer site angles',
      goal: 'Reveal close cover from behind the Sewer bend.',
      placements: [
        (
          ability: 'Owl Drone',
          location:
              'Launch from the last protected Sewer bend. Fly through the '
              'opening and look along the close face of the central boxes '
              'before turning toward Tower.',
        ),
      ],
      holdPosition:
          'Call the first contact for your entry. Keep a teammate nearby '
          'while you steer.',
      check:
          'Check that you can see and tag a partner near the site-side '
          'Sewer corner without bumping into the exit.',
    ),
    PracticeSetup(
      id: 'haven-b-shock',
      map: PracticeMap.haven,
      title: 'Check a B default from A Link',
      goal:
          'Practice a direct Shock Bolt to a spike plant near the center box.',
      placements: [
        (
          ability: 'Shock Bolt',
          location:
              'From the A Link doorway, target the floor by the exposed '
              'plant position beside the box. Use a direct shot with enough '
              'charge to clear the doorway.',
        ),
      ],
      holdPosition:
          'Return to Link cover when the bolt lands and wait for the next '
          'tap or your teammate\'s swing.',
      check: 'Use a spike or marker at the plant to check the point of impact.',
    ),
  ],
);

const tejo = PracticeAgent(
  id: 'tejo',
  name: 'Tejo',
  role: PracticeRole.initiator,
  setups: [
    PracticeSetup(
      id: 'bind-a-salvo',
      map: PracticeMap.bind,
      title: 'Clear a Truck-side defender with Salvo',
      goal: 'Force a player off a specific Truck pocket before A Short swings.',
      placements: [
        (
          ability: 'Guided Salvo',
          location:
              'From cover in casting range at A Short, mark the chosen '
              'Truck pocket on the targeting display and confirm the cast. '
              'Keep it off your entry\'s planned path.',
        ),
      ],
      holdPosition:
          'Tell your teammate which side you marked and swing once the '
          'blast clears.',
      check:
          'Use a partner at the pocket to check the blast reaches the '
          'intended spot in the custom game.',
    ),
    PracticeSetup(
      id: 'bind-b-drone',
      map: PracticeMap.bind,
      title: 'Suppress a Hookah hold with a drone',
      goal: 'Check the first B Window angle while the entry waits in B Short.',
      placements: [
        (
          ability: 'Stealth Drone',
          location:
              'Launch from B Short cover. Steer through the doorway and '
              'pulse from inside Hookah with the target pocket in range.',
        ),
      ],
      holdPosition:
          'Call contact and let the entry go through first while you '
          're-equip.',
      check:
          'Verify with a partner that the pulse reveals and suppresses at '
          'the intended corner.',
    ),
    PracticeSetup(
      id: 'bind-b-delivery',
      map: PracticeMap.bind,
      title: 'Bank a stun into B Garden',
      goal: 'Interrupt a B Long push as it reaches the arch.',
      placements: [
        (
          ability: 'Special Delivery',
          location:
              'From the site side of B, aim past the arch frame toward the '
              'Garden approach. If the direct path is blocked, use the '
              'bounce throw off the wall beside the opening.',
        ),
      ],
      holdPosition:
          'Wait behind the container and contest the arch after the '
          'explosion.',
      check:
          'Check where the projectile ends and whether a partner at the '
          'entrance is concussed.',
    ),
    PracticeSetup(
      id: 'haven-c-salvo',
      map: PracticeMap.haven,
      title: 'Push a player off back C cover',
      goal: 'Free the C Long entry to take one side of the center boxes.',
      placements: [
        (
          ability: 'Guided Salvo',
          location:
              'From Long cover, mark the back-site pocket beside the boxes '
              'within targeting range. Confirm as the entry reaches the '
              'mouth.',
        ),
      ],
      holdPosition:
          'Follow your ally on the side away from the blast once it clears.',
      check:
          'Test a defender in the pocket and see which direction they can '
          'exit toward cover.',
    ),
    PracticeSetup(
      id: 'haven-a-delivery',
      map: PracticeMap.haven,
      title: 'Stun the close A Sewer defender',
      goal:
          'Give the entry time to cross the doorway without a wide dry swing.',
      placements: [
        (
          ability: 'Special Delivery',
          location:
              'From behind the final Sewer bend, aim the shot through the '
              'exit toward the close site pocket. Use the bounce option if '
              'the doorway hides the target surface.',
        ),
      ],
      holdPosition:
          'Tell your teammate when the blast lands and follow them out of '
          'the bend.',
      check:
          'Place a partner in the pocket and confirm the shot ends close '
          'enough to concuss them.',
    ),
    PracticeSetup(
      id: 'haven-b-drone',
      map: PracticeMap.haven,
      title: 'Scout B Site from Mid Courtyard',
      goal: 'Identify a defender playing either side of the B center box.',
      placements: [
        (
          ability: 'Stealth Drone',
          location:
              'Start behind the Mid doorway and drive around the near face '
              'of the box. Pulse when you have reached the side the entry '
              'cannot see.',
        ),
      ],
      holdPosition:
          'Tell teammates which Link still needs to be checked before they '
          'enter.',
      check:
          'Test the route from both sides of the box and check whether the '
          'target is inside the pulse.',
    ),
  ],
);
