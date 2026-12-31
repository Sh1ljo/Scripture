import '../pen_drawing.dart';
import 'bible_people.dart';
import 'bible_things.dart';
import 'daniel_scenes.dart' show crown;
import 'easter_scenes.dart' show lily, olive, oliveLeaves;
import 'scene_parts.dart';
import 'story_figures.dart';
import 'story_scenery.dart';

// The first Christians, the letters and the Revelation, and the cover.

/// A tongue of fire, 22 high, its lower end at the origin.
const _tongue = [
  PenStroke(
    'M0 0C-8 -2 -8 -10 -3 -15C-2 -12 0 -12 0 -22C7 -16 9 -4 0 0Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .4,
  ),
];

/// A chain with a broken end, hanging down from the origin.
const _chain = [
  PenStroke(
    'O0 4 4O2 11 4O0 18 4O3 25 4O2 32 4',
    width: 1.2,
  ),
];

/// A star of four points around the origin.
const _star = [
  PenStroke(
    'M0 -7L1.6 -1.6L7 0L1.6 1.6L0 7L-1.6 1.6L-7 0L-1.6 -1.6Z',
    width: .9,
    accent: true,
    paper: true,
    tint: .4,
  ),
];

/// The open Bible, for the cover and the first picture.
final openBible = scene([
  glow(180, 176, 180, .62),
], [
  const PenFigure(heavenlyRays, x: 180, y: -20, scale: 1.2, motion: pulse),
  const PenFigure(spiritDove,
      x: 180, y: 78, scale: 1.1, motion: PenMotion(turns: 3, dy: 5)),
  const PenFigure(shine, x: 180, y: 176, scale: 2, motion: pulse),
  sketch(const [
    PenStroke(
      'M180 292C150 268 92 262 34 276L30 290C92 278 150 284 180 306C210 284 268 278'
      ' 330 290L326 276C268 262 210 268 180 292Z',
      width: 1.6,
      accent: true,
      paper: true,
      tint: .2,
    ),
    PenStroke(
      'M180 286C150 262 96 256 42 268L56 164C104 152 154 158 180 180C206 158 256 152'
      ' 304 164L318 268C264 256 210 262 180 286Z',
      width: 1.6,
      paper: true,
    ),
    PenStroke('M180 180L180 286', width: 1.4),
    PenStroke.hatch('M166 172L180 181L180 284L160 272Z', 3, -50, alpha: .5),
    PenStroke.hatch('M194 172L180 181L180 284L196 274Z', 3.4, 50, alpha: .4),
    PenStroke(
      'M74 178C100 172 128 174 154 184M72 192C100 186 128 188 154 198M70 206C98 200'
      ' 128 202 154 212M68 220C98 214 126 216 154 226M66 234C96 228 126 230 152 240'
      'M64 248C96 242 124 244 152 254',
      width: .9,
      alpha: .55,
    ),
    PenStroke(
      'M206 226C234 216 262 214 290 220M206 240C234 230 264 228 292 234M207 254C236'
      ' 244 264 242 294 248',
      width: .9,
      alpha: .55,
    ),
    PenStroke(
      'M246 174L254 173L254 184L264 184L264 191L254 191L254 212L247 212L247 192L237'
      ' 193L237 186L247 185Z',
      width: 1.1,
      accent: true,
      paper: true,
      tint: .3,
    ),
  ]),
  PenFigure(lily, x: 40, y: 334, scale: 1.1, motion: sways(40, 334, 2)),
  PenFigure(lily,
      x: 322, y: 334, scale: 1.1, flip: true, motion: sways(322, 334, 2)),
]);

final pentecost = scene([
  glow(180, 90, 180, .64, turns: 5),
], [
  const PenFigure(room),
  const PenFigure(floor),
  const PenFigure(shine, x: 180, y: 78, scale: 1.7, motion: pulse),
  const PenFigure(spiritDove,
      x: 180, y: 80, scale: 1.2, motion: PenMotion(turns: 3, dy: 4)),
  ...person(raisesArms, manHead, 48, 306, scale: 1.26, nod: -20),
  ...person(stands, hoodedHead, 98, 300, scale: 1.24, nod: -14),
  ...person(raisesArms, manHead, 314, 306, scale: 1.26, flip: true, nod: -20),
  ...person(stands, elderHead, 264, 300, scale: 1.24, flip: true, nod: -14),
  ...person(kneels, maryHead, 176, 316, scale: 1.44, nod: -14),
  ...person(kneels, manHead, 122, 326, scale: 1.14, nod: -14),
  ...person(kneels, manHead, 240, 326, scale: 1.14, flip: true, nod: -14),
  PenFigure(_tongue, x: 50, y: 172, motion: flickers(50, 172)),
  PenFigure(_tongue, x: 100, y: 168, motion: flickers(100, 168)),
  PenFigure(_tongue, x: 182, y: 184, scale: 1.1, motion: flickers(182, 184)),
  PenFigure(_tongue, x: 262, y: 168, motion: flickers(262, 168)),
  PenFigure(_tongue, x: 312, y: 172, motion: flickers(312, 172)),
  PenFigure(_tongue, x: 128, y: 222, scale: .9, motion: flickers(128, 222)),
  PenFigure(_tongue, x: 234, y: 222, scale: .9, motion: flickers(234, 222)),
]);

final firstChristians = scene([
  glow(180, 190, 150, .54, turns: 5),
], [
  const PenFigure(room),
  const PenFigure(archWindow, x: 66, y: 140, scale: 1.1),
  PenFigure(lantern, x: 180, y: 34, scale: 1.4, motion: sways(180, 34, 3)),
  const PenFigure(floor),
  ...person(behindEdge, womanHead, 84, 262, scale: 1.34),
  ...person(behindEdge, manHead, 132, 262, scale: 1.34),
  ...person(behindEdge, elderHead, 182, 262, scale: 1.5),
  ...person(behindEdge, womanHead, 234, 262, scale: 1.34, flip: true),
  ...person(behindEdge, hoodedHead, 282, 262, scale: 1.34, flip: true),
  sketch(const [
    PenStroke('M44 254L318 254L318 266L44 266Z', width: 1.4, paper: true),
    PenStroke('M62 266L60 304M302 266L304 304', width: 1.8),
    PenStroke.hatch('M46 266L316 266L314 274L48 274Z', 3, -50, alpha: .5),
  ]),
  const PenFigure(bread, x: 170, y: 254, scale: 1.3, turn: -10),
  const PenFigure(bread, x: 202, y: 254, scale: 1.3, turn: 10),
  const PenFigure(cup, x: 134, y: 254, scale: 1.1),
  const PenFigure(cup, x: 246, y: 254, scale: 1.1),
  ...person(boy, childHead, 120, 326, scale: 1),
  ...person(reaches, womanHead, 60, 326, scale: 1.14, nod: 16),
  ...person(boy, childHead, 278, 328, scale: .94, flip: true),
  const PenFigure(jar, x: 330, y: 326),
]);

final lameManHealed = scene([
  glow(160, 180, 130, .42),
], [
  const PenFigure(sun, x: 48, y: 54),
  const PenFigure(sunRays,
      x: 48, y: 54, motion: PenMotion(sway: 14, x: 48, y: 54)),
  const PenFigure(temple, x: 236, y: 290, scale: 1.1),
  const PenFigure(ground),
  ...person(stands, manHead, 44, 310, scale: 1.36),
  ...person(reaches, manHead, 98, 314, scale: 1.54, nod: 12),
  ...person(begs, hoodedHead, 230, 322, scale: 1.4, flip: true, nod: -20),
  sketch(const [
    PenStroke('M262 332L318 326M276 340L330 332', width: 2),
  ]),
  ...person(stands, womanHead, 320, 308, scale: 1.1, flip: true),
]);

final stephen = scene([
  glow(120, 70, 150, .6),
], [
  const PenFigure(heavenlyRays, x: 116, y: -10, motion: pulse),
  PenFigure(const [
    PenStroke(
      'M40 104C38 86 62 80 74 90C86 76 112 80 120 90C134 76 160 78 168 92C184 84 202'
      ' 92 198 108Z',
      width: 1.1,
      paper: true,
      tint: .06,
    ),
  ], motion: const PenMotion(turns: 2, dx: 4)),
  ...person(opensArms, jesusHead, 118, 94, scale: .76, nod: 6),
  const PenFigure(cityGate, x: 306, y: 270, scale: .7),
  const PenFigure(hills, y: 10),
  const PenFigure(ground),
  ...person(raisesArms, angelHead, 118, 340, scale: 1.44, nod: -30),
  ...person(commands, manHead, 286, 306, scale: 1.24, flip: true),
  ...person(commands, hoodedHead, 330, 312, scale: 1.24, flip: true),
  sketch(const [
    PenStroke('O234 188 7O282 192 7O206 218 6O176 200 5', width: 1.3, paper: true),
    PenStroke('O206 328 6O222 336 5O186 336 5O64 336 5O50 328 6', width: 1.2,
        paper: true),
  ]),
  ...person(stands, manHead, 30, 304, scale: 1.14),
  sketch(const [
    PenStroke(
      'M16 326C18 314 38 310 52 316C62 320 62 328 58 332L18 334Z',
      width: 1.2,
      accent: true,
      paper: true,
      tint: .14,
    ),
  ]),
]);

final damascus = scene([
  glow(120, 90, 190, .74, turns: 5),
], [
  const PenFigure(shine, x: 110, y: 54, scale: 1.8, motion: pulse),
  sketch(const [
    PenStroke(
      'M100 40L60 300M116 44L132 300M130 38L212 280M150 32L286 210',
      width: 1.1,
      accent: true,
      alpha: .7,
    ),
  ], motion: twinkle2),
  const PenFigure(farCity, x: 298, y: 222, scale: .8),
  const PenFigure(hills, y: 4),
  const PenFigure(ground),
  const PenFigure(horse, x: 248, y: 300, scale: 1.3, turn: -14),
  ...person(begs, manHead, 118, 326, scale: 1.44, flip: true, nod: -30),
  sketch(const [
    PenStroke('M150 336L196 330', width: 1.8),
    PenStroke('M190 324L204 326L198 336L186 336Z', width: 1.1, accent: true,
        paper: true, tint: .2),
  ]),
]);

final cornelius = scene([
  glow(180, 100, 150, .5),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  const PenFigure(spiritDove,
      x: 180, y: 106, motion: PenMotion(turns: 3, dy: 4)),
  const PenFigure(shine, x: 180, y: 104, scale: 1.4, motion: pulse),
  ...person(reaches, manHead, 92, 312, scale: 1.52, nod: 8),
  ...person(kneels, soldierHead, 198, 320, scale: 1.24, flip: true, nod: 20),
  ...person(kneels, womanHead, 266, 320, scale: 1.26, flip: true, nod: 10),
  ...person(boy, childHead, 298, 324, scale: 1, flip: true),
  ...person(guard, soldierHead, 330, 306, scale: 1.2, flip: true),
  ...person(stands, hoodedHead, 40, 306, scale: 1.3),
]);

final peterFreed = scene([
  glow(118, 130, 160, .62),
], [
  sketch(const [
    PenStroke('M-10 26L370 26M-10 40L370 40', width: 1.2),
    PenStroke.hatch('M0 26L360 26L360 40L0 40Z', 4, -50, alpha: .5),
    PenStroke(
      'M20 74L62 74M90 60L128 60M200 74L250 74M300 58L346 58M24 148L52 148M300 130'
      'L340 130M210 116L246 116M312 196L352 196',
      width: .9,
      alpha: .5,
    ),
    PenStroke('M206 296L206 130L294 130L294 296Z', width: 1.5, paper: true),
    PenStroke(
      'M222 130L222 296M236 130L236 296M250 130L250 296M264 130L264 296M278 130L278'
      ' 296M206 180L294 180M206 244L294 244',
      width: 1.4,
    ),
  ]),
  const PenFigure(shine, x: 104, y: 160, scale: 2, motion: pulse),
  const PenFigure(floor),
  PenFigure(wing,
      x: 74, y: 196, scale: 1.3, flip: true, motion: sways(74, 196, -2.4)),
  PenFigure(wing,
      x: 70,
      y: 202,
      scale: 1.1,
      flip: true,
      turn: -30,
      motion: sways(74, 196, -2.4)),
  ...person(reaches, angelHead, 84, 312, scale: 1.5, nod: 8),
  ...person(begs, manHead, 202, 320, scale: 1.4, flip: true, nod: -20),
  const PenFigure(_chain, x: 146, y: 296, turn: 60),
  const PenFigure(_chain, x: 234, y: 318, turn: 74),
  ...person(sits, soldierHead, 314, 320, scale: 1.34, flip: true, nod: 28),
  sketch(const [
    PenStroke('M340 330L352 170M348 172L352 152L358 172Z', width: 1.4),
  ]),
]);

final philippiPrison = scene([
  glow(100, 190, 130, .5, turns: 6),
], [
  sketch(const [
    PenStroke('M-10 30L150 30L160 44L148 60L156 72L-10 72Z', width: 1.3,
        paper: true),
    PenStroke.hatch('M-10 32L148 32L154 70L-10 70Z', 4, -50, alpha: .5),
    PenStroke('M200 26L370 40L370 78L206 66L214 50Z', width: 1.3, paper: true),
    PenStroke.hatch('M204 28L370 42L370 76L208 64Z', 4, -50, alpha: .5),
    PenStroke('M20 72L18 298M340 78L346 298', width: 1.2),
    PenStroke('M176 40L170 70L184 96L172 124L180 150', width: 1.6),
    PenStroke('M190 110L206 102L212 116L198 122ZM150 96L162 92L164 106L152 106Z'
        'M196 142L206 140L206 150L196 150Z', width: 1.1, paper: true),
    PenStroke('M286 296L290 150L342 158L342 296Z', width: 1.3, paper: true),
    PenStroke('M286 296L250 312L254 146L290 150Z', width: 1.4, paper: true),
    PenStroke('M264 154L262 302M276 152L274 300M256 210L288 208M254 260L286 256',
        width: 1.3),
  ]),
  const PenFigure(starsA, x: 150, y: 130, scale: .5, motion: twinkle),
  const PenFigure(floor),
  ...person(raisesArms, manHead, 60, 312, scale: 1.4, nod: -18),
  ...person(reaches, hoodedHead, 118, 316, scale: 1.4, nod: 10),
  const PenFigure(_chain, x: 38, y: 318, turn: -70),
  const PenFigure(_chain, x: 96, y: 326, turn: 80),
  ...person(begs, manHead, 236, 324, scale: 1.34, flip: true, nod: -16),
  PenFigure(torch, x: 300, y: 262, scale: 1.3, motion: flickers(300, 262)),
  sketch(const [
    PenStroke('M288 306L292 262L310 262L314 306Z', width: 1.2, paper: true),
  ]),
]);

final athens = scene([
  glow(110, 130, 140, .4),
], [
  const PenFigure(sun, x: 54, y: 54),
  const PenFigure(sunRays,
      x: 54, y: 54, motion: PenMotion(sway: 14, x: 54, y: 54)),
  sketch(const [
    PenStroke(
      'M120 252C150 226 176 206 200 200L352 200C362 214 370 230 372 252Z',
      width: 1.2,
      paper: true,
    ),
    PenStroke('M196 200L196 192L352 192L352 200ZM200 130L348 130L274 96ZM200 142'
        'L200 130L348 130L348 142Z', width: 1.3, paper: true),
    PenStroke(
      'M208 142L208 192L218 192L218 142ZM234 142L234 192L244 192L244 142ZM260 142'
      'L260 192L270 192L270 142ZM286 142L286 192L296 192L296 142ZM310 142L310 192'
      'L320 192L320 142ZM332 142L332 192L342 192L342 142Z',
      width: 1.1,
      paper: true,
    ),
    PenStroke.hatch('M214 142L218 142L218 192L214 192ZM240 142L244 142L244 192'
        'L240 192ZM266 142L270 142L270 192L266 192ZM292 142L296 142L296 192L292'
        ' 192ZM316 142L320 142L320 192L316 192ZM338 142L342 142L342 192L338 192Z',
        2.4, -48),
    PenStroke.hatch('M300 204L352 204L368 248L290 248Z', 4.2, -50, alpha: .4),
  ]),
  const PenFigure(ground, y: -10),
  sketch(const [
    PenStroke('M66 308L64 292L156 292L158 308Z', width: 1.3, paper: true),
    PenStroke.hatch('M66 306L66 294L90 294L88 306Z', 2.8, -50),
  ]),
  ...person(commands, manHead, 108, 294, scale: 1.52),
  ...person(stands, elderHead, 224, 314, scale: 1.2, flip: true, nod: -6),
  ...person(stands, womanHead, 262, 318, scale: 1.14, flip: true, nod: -6),
  ...person(stands, hoodedHead, 300, 312, scale: 1.2, flip: true, nod: -6),
  ...person(sits, manHead, 192, 332, scale: 1.24, flip: true, nod: -14),
  ...person(stands, manHead, 338, 316, scale: 1.2, flip: true, nod: -6),
]);

final shipwreck = scene([
  glow(76, 230, 100, .4),
], [
  const PenFigure(clouds, motion: PenMotion(dx: 6)),
  const PenFigure(rain, motion: PenMotion.fall(-24, 80, turns: 10)),
  const PenFigure(rain,
      x: 12, y: 30, motion: PenMotion.fall(-24, 80, turns: 10, phase: .5)),
  const PenFigure(mast,
      x: 244,
      y: 248,
      scale: 1.3,
      turn: 20,
      motion: PenMotion(turns: 3, sway: 2, x: 240, y: 260)),
  ...person(behindEdge, manHead, 222, 224,
      scale: 1.1,
      flip: true,
      turn: 14,
      motion: const PenMotion(turns: 3, sway: 2, x: 240, y: 260)),
  ...person(behindEdge, soldierHead, 270, 236,
      scale: 1.1,
      flip: true,
      turn: 14,
      motion: const PenMotion(turns: 3, sway: 2, x: 240, y: 260)),
  const PenFigure(hull,
      x: 246,
      y: 254,
      scale: 1.2,
      turn: 14,
      motion: PenMotion(turns: 3, sway: 2, x: 240, y: 260)),
  PenFigure(const [
    PenStroke(
      'M60 280C80 250 110 250 126 268C116 266 110 272 112 280C140 256 180 252 200'
      ' 274C190 272 184 278 188 286C220 262 262 262 282 284C272 282 266 288 270 294'
      'C300 272 340 272 380 290L380 350L20 350Z',
      width: 1.4,
      paper: true,
    ),
    PenStroke.hatch('M70 292L112 284L188 290L270 298L370 296L370 344L60 344Z',
        4.6, -20, alpha: .36),
  ], motion: const PenMotion(turns: 3, dx: 8, dy: 3)),
  sketch(const [
    PenStroke(
      'M-10 290C30 278 80 284 104 300C118 312 122 330 120 350L-10 350Z',
      width: 1.4,
      paper: true,
    ),
    PenStroke.hatch('M0 296L70 292L106 308L112 338L20 340L0 330Z', 4.4, -18,
        alpha: .34),
  ]),
  ...person(reaches, manHead, 40, 316, scale: 1.4, nod: 4),
  ...person(behindEdge, hoodedHead, 146, 312,
      scale: 1.1,
      flip: true,
      nod: -20,
      motion: const PenMotion(turns: 3, dy: 3)),
  PenFigure(const [
    PenStroke('M116 312L190 304L192 312L118 320Z', width: 1.3, paper: true),
    PenStroke('M110 326C130 318 160 324 200 316', width: 1.1, accent: true),
  ], motion: const PenMotion(turns: 3, dy: 3)),
]);

final paulWrites = scene([
  glow(238, 190, 120, .56, turns: 7),
], [
  const PenFigure(room),
  const PenFigure(archWindow, x: 236, y: 138, scale: 1.3),
  sketch(const [
    PenStroke('M225 134L225 82M247 134L247 82', width: 1.4),
  ]),
  const PenFigure(floor),
  const PenFigure(seatStone, x: 126, y: 312, scale: 1.6),
  ...person(sitsUpright, manHead, 126, 312, scale: 1.7, nod: 16),
  const PenFigure(table, x: 232, y: 316, scale: 1.3),
  const PenFigure(scroll, x: 212, y: 236, scale: 1.3, turn: -6),
  sketch(const [
    PenStroke('M184 216C190 200 200 190 212 186C210 200 200 212 188 220L184 228',
        width: 1.2, accent: true, paper: true, tint: .2),
  ], motion: sways(184, 226, 5)),
  PenFigure(torch, x: 276, y: 258, scale: 1, motion: flickers(276, 258)),
  ...person(guard, soldierHead, 332, 308, scale: 1.3, flip: true),
  const PenFigure(_chain, x: 158, y: 296, turn: 50),
  const PenFigure(scroll, x: 40, y: 326, scale: .8),
]);

final greatestIsLove = scene([
  glow(180, 180, 160, .58),
], [
  const PenFigure(risingSun, x: 180, y: 226, scale: 1.8),
  const PenFigure(risingRays, x: 180, y: 226, scale: 1.8, motion: pulse),
  const PenFigure(hills, y: 6),
  const PenFigure(ground),
  const PenFigure(embrace, x: 164, y: 316, scale: 1.6),
  const PenFigure(womanHead, x: 205, y: 199, scale: 1.56, flip: true, turn: -4),
  const PenFigure(elderHead, x: 172, y: 178, scale: 1.56, turn: 12),
  ...person(reaches, childHead, 68, 322, scale: 1, nod: -4),
  const PenFigure(bread, x: 114, y: 260, scale: 1.1),
  ...person(begs, hoodedHead, 308, 326, scale: 1.14, flip: true, nod: -14),
  PenFigure(lily, x: 34, y: 332, scale: 1.1, motion: sways(34, 332, 2)),
]);

final goodFight = scene([
  glow(190, 150, 160, .5),
], [
  const PenFigure(risingSun, x: 180, y: 222, scale: 1.7),
  const PenFigure(risingRays, x: 180, y: 222, scale: 1.7, motion: pulse),
  const PenFigure(mountains, y: 0),
  const PenFigure(ground),
  ...person(armless, soldierHead, 176, 316, scale: 1.9, nod: -4),
  sketch(const [
    PenStroke(
      'M160 170C168 178 196 178 206 170L212 232L158 232Z',
      width: 1.4,
      paper: true,
    ),
    PenStroke('M182 176L182 232M160 190L210 190M159 208L211 208', width: 1,
        alpha: .7),
    PenStroke.hatch('M160 172L170 176L168 230L159 230Z', 2.6, -48),
    PenStroke(
      'M204 178C222 184 236 178 246 160L256 164C250 190 226 202 206 196Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke('M244 166L254 92L262 78L266 94L254 168Z', width: 1.4, paper: true),
    PenStroke('M236 160L266 166M246 168L244 182', width: 2.2),
    PenStroke(
      'M94 184C108 188 128 184 138 176C148 184 168 188 182 184C184 222 170 254 138'
      ' 272C106 254 92 222 94 184Z',
      width: 1.6,
      accent: true,
      paper: true,
      tint: .16,
    ),
    PenStroke(
      'M133 196L144 196L144 212L160 212L160 222L144 222L144 250L133 250L133 222L117'
      ' 222L117 212L133 212Z',
      width: 1.2,
      accent: true,
      paper: true,
      tint: .4,
    ),
  ]),
  PenFigure(wheat, x: 320, y: 326, motion: sways(320, 326, 2)),
  const PenFigure(stones, x: 54, y: 326),
]);

final godIsLove = scene([
  glow(170, 170, 150, .5),
], [
  const PenFigure(olive, x: 290, y: 300, scale: 1.8),
  PenFigure(oliveLeaves,
      x: 290, y: 300, scale: 1.8, motion: sways(290, 220, .8)),
  const PenFigure(hills),
  const PenFigure(ground),
  const PenFigure(seatStone, x: 126, y: 314, scale: 1.7),
  ...person(sitsUpright, elderHead, 126, 314, scale: 1.76, nod: 8),
  ...person(sits, childHead, 236, 326, scale: 1.2, flip: true, nod: -18),
  ...person(boy, childHead, 278, 322, scale: 1.1, flip: true, nod: -14),
  ...person(kneels, womanHead, 324, 326, scale: 1.2, flip: true, nod: -6),
  ...person(sits, childHead, 62, 330, scale: 1.1, nod: -18),
  const PenFigure(dove,
      x: 206, y: 110, scale: .9, motion: PenMotion(turns: 2, dx: 9, dy: 6)),
]);

final patmos = scene([
  glow(240, 80, 180, .62),
], [
  const PenFigure(shine, x: 246, y: 96, scale: 1.9, motion: pulse),
  ...person(opensArms, jesusHead, 246, 168, scale: 1.2),
  PenFigure(const [
    PenStroke(
      'M170 172C172 156 196 154 206 164C218 152 244 154 252 164C266 152 290 154 298'
      ' 166C312 160 328 168 324 180Z',
      width: 1.1,
      paper: true,
      tint: .06,
    ),
  ], motion: const PenMotion(turns: 2, dx: 5)),
  const PenFigure(_star, x: 176, y: 58, motion: twinkle),
  const PenFigure(_star, x: 200, y: 36, motion: twinkle2),
  const PenFigure(_star, x: 230, y: 24, motion: twinkle),
  const PenFigure(_star, x: 262, y: 24, motion: twinkle2),
  const PenFigure(_star, x: 292, y: 36, motion: twinkle),
  const PenFigure(_star, x: 316, y: 58, motion: twinkle2),
  const PenFigure(_star, x: 330, y: 86, motion: twinkle),
  const PenFigure(lake, y: -6),
  PenFigure(const [
    PenStroke(
      'M200 262C222 256 244 266 268 260M280 280C304 274 328 284 352 278M230 304C256'
      ' 298 284 308 310 302',
      width: 1,
      accent: true,
      alpha: .6,
    ),
  ], motion: const PenMotion(turns: 3, dx: 6)),
  sketch(const [
    PenStroke(
      'M-10 236C10 214 30 226 46 244L70 284L150 294C186 300 206 318 214 350L-10 350Z',
      width: 1.5,
      paper: true,
    ),
    PenStroke.hatch('M-6 240L20 226L44 248L60 284L40 320L-6 330Z', 4, -50),
    PenStroke('M46 244L38 276L56 310M150 294L144 320L160 344', width: 1,
        alpha: .6),
  ]),
  const PenFigure(seatStone, x: 98, y: 312, scale: 1.3),
  ...person(sitsUpright, elderHead, 98, 312, scale: 1.44, nod: -22),
  const PenFigure(scroll, x: 146, y: 262, scale: 1, turn: -8),
]);

final knocksAtDoor = scene([
  glow(120, 200, 130, .56, turns: 6),
], [
  const PenFigure(moon, x: 60, y: 62, scale: .9),
  const PenFigure(starsB, motion: twinkle),
  sketch(const [
    PenStroke('M196 300L196 60L370 60L370 300Z', width: 1.4, paper: true),
    PenStroke('M186 60L186 46L370 46L370 60Z', width: 1.3, paper: true),
    PenStroke(
      'M214 86L240 86M320 90L350 90M206 140L216 140M334 150L352 150M206 220L214 220'
      'M338 232L354 232',
      width: .9,
      alpha: .5,
    ),
    PenStroke('M224 300L224 170C224 118 316 118 316 170L316 300Z', width: 1.6,
        accent: true, paper: true, tint: .14),
    PenStroke('M247 136L247 300M270 131L270 300M293 136L293 300', width: 1,
        alpha: .6),
    PenStroke('M224 178L262 178M224 262L262 262', width: 2),
    PenStroke.hatch('M197 62L206 62L206 298L197 298Z', 3, -50),
  ]),
  PenFigure(vine, x: 210, y: 78, scale: 1.1, motion: sways(280, 74, .7)),
  const PenFigure(ground),
  ...person(reaches, jesusHead, 138, 314, scale: 1.76, nod: 6),
  PenFigure(lantern, x: 104, y: 222, scale: 1.6, motion: sways(104, 222, 4)),
  sketch(const [
    PenStroke('M222 196L230 188M226 206L238 204M224 216L234 222', width: 1.4,
        accent: true),
  ], motion: pulse),
  PenFigure(thorns, x: 330, y: 322, scale: .6),
  PenFigure(lily, x: 40, y: 330, motion: sways(40, 330, 2)),
]);

final lambOnThrone = scene([
  glow(180, 120, 190, .74),
], [
  const PenFigure(shine, x: 180, y: 118, scale: 2.4, motion: pulse),
  const PenFigure(shine, x: 180, y: 118, scale: 1.6, motion: twinkle2),
  sketch(const [
    PenStroke(
      'M140 206L140 98C140 66 220 66 220 98L220 206Z',
      width: 1.5,
      accent: true,
      paper: true,
      tint: .1,
    ),
    PenStroke('M124 206L124 152L140 152M220 152L236 152L236 206', width: 1.5),
    PenStroke('M112 206L248 206L248 218L112 218ZM98 218L262 218L262 230L98 230Z',
        width: 1.3, paper: true),
    PenStroke('M130 160L230 160L230 170L130 170Z', width: 1.2, paper: true),
  ]),
  const PenFigure(lamb, x: 176, y: 160, scale: 1.24),
  ...flyingAngel(58, 106, scale: .9),
  ...flyingAngel(302, 106, scale: .9),
  const PenFigure(ground),
  ...person(bows, elderHead, 84, 312, scale: 1.1),
  ...person(bows, elderHead, 276, 312, scale: 1.1, flip: true),
  const PenFigure(crown, x: 150, y: 308, scale: .8),
  const PenFigure(crown, x: 210, y: 308, scale: .8),
  PenFigure(palmBranch, x: 22, y: 292, motion: sways(22, 292, 4)),
  PenFigure(palmBranch, x: 338, y: 292, flip: true, motion: sways(338, 292, -4)),
  const PenFigure(fromBehind, x: 36, y: 342, scale: .8),
  const PenFigure(fromBehind, x: 78, y: 346, scale: .8),
  const PenFigure(fromBehind, x: 126, y: 344, scale: .8),
  const PenFigure(fromBehind, x: 234, y: 344, scale: .8),
  const PenFigure(fromBehind, x: 282, y: 346, scale: .8),
  const PenFigure(fromBehind, x: 324, y: 342, scale: .8),
]);

final womanInTheSun = scene([
  glow(180, 160, 190, .7),
], [
  const PenFigure(shine, x: 180, y: 176, scale: 2.8, motion: pulse),
  const PenFigure(shine, x: 180, y: 176, scale: 2, motion: twinkle2),
  sketch(const [
    PenStroke(
      'M104 262C112 306 146 326 180 326C214 326 248 306 256 262C240 288 212 300 180'
      ' 300C148 300 120 288 104 262Z',
      width: 1.5,
      accent: true,
      paper: true,
      tint: .3,
    ),
  ]),
  ...person(stands, maryHead, 176, 300, scale: 1.9, nod: 6),
  const PenFigure(_star, x: 138, y: 118, scale: .9, motion: twinkle),
  const PenFigure(_star, x: 142, y: 100, scale: .9, motion: twinkle2),
  const PenFigure(_star, x: 152, y: 85, scale: .9, motion: twinkle),
  const PenFigure(_star, x: 166, y: 76, scale: .9, motion: twinkle2),
  const PenFigure(_star, x: 183, y: 72, scale: .9, motion: twinkle),
  const PenFigure(_star, x: 200, y: 76, scale: .9, motion: twinkle2),
  const PenFigure(_star, x: 214, y: 86, scale: .9, motion: twinkle),
  const PenFigure(_star, x: 224, y: 101, scale: .9, motion: twinkle2),
  const PenFigure(_star, x: 228, y: 119, scale: .9, motion: twinkle),
  const PenFigure(_star, x: 224, y: 137, scale: .9, motion: twinkle2),
  const PenFigure(_star, x: 142, y: 136, scale: .9, motion: twinkle2),
  const PenFigure(_star, x: 152, y: 152, scale: .9, motion: twinkle),
  PenFigure(serpent,
      x: 296, y: 332, scale: 1.7, flip: true, motion: sways(296, 332, 1.4)),
  PenFigure(thinClouds, y: 250, motion: const PenMotion(dx: 6)),
]);

final newJerusalem = scene([
  glow(180, 120, 190, .7),
], [
  const PenFigure(heavenlyRays, x: 180, y: -24, scale: 1.4, motion: pulse),
  const PenFigure(shine, x: 180, y: 110, scale: 2.4, motion: twinkle2),
  const PenFigure(farCity, x: 180, y: 160, scale: 1.1),
  const PenFigure(cityGate, x: 180, y: 226, scale: .9),
  PenFigure(const [
    PenStroke(
      'M10 236C14 220 40 216 54 226C70 214 100 214 114 226C132 214 160 214 176 226'
      'C194 214 224 214 238 226C256 214 286 216 300 226C318 216 346 220 350 236Z',
      width: 1.1,
      paper: true,
      tint: .06,
    ),
  ], motion: const PenMotion(turns: 2, dx: 5)),
  const PenFigure(hills, y: 30),
  sketch(const [
    PenStroke(
      'M168 236C150 262 206 272 180 296C160 314 136 330 128 350L254 350C246 328 226'
      ' 312 214 296C200 274 206 256 192 236Z',
      width: 1.3,
      accent: true,
      paper: true,
      tint: .12,
    ),
    PenStroke('M176 254C184 262 192 266 188 276M182 306C176 318 166 326 162 340'
        'M206 310C214 322 220 330 222 342', width: .9, accent: true, alpha: .7),
  ]),
  const PenFigure(tree, x: 74, y: 324, scale: 1.44),
  PenFigure(leaves, x: 74, y: 324, scale: 1.44, motion: sways(74, 324, .8)),
  sketch(const [
    PenStroke(
      'O48 246 4O66 232 4O88 240 4O104 252 4O76 256 4',
      width: 1.1,
      accent: true,
      paper: true,
      tint: .4,
    ),
  ], motion: sways(74, 324, .8)),
  const PenFigure(tree, x: 292, y: 324, scale: 1.44, flip: true),
  PenFigure(leaves,
      x: 292, y: 324, scale: 1.44, flip: true, motion: sways(292, 324, .8)),
  sketch(const [
    PenStroke(
      'O266 250 4O284 236 4O306 240 4O320 252 4O294 256 4',
      width: 1.1,
      accent: true,
      paper: true,
      tint: .4,
    ),
  ], motion: sways(292, 324, .8)),
]);

final comeLordJesus = scene([
  glow(180, 160, 190, .76),
], [
  const PenFigure(risingSun, x: 180, y: 236, scale: 2.2),
  const PenFigure(risingRays, x: 180, y: 236, scale: 2.2, motion: pulse),
  const PenFigure(shine, x: 180, y: 150, scale: 2.4, motion: twinkle2),
  const PenFigure(hills, y: 10),
  ...person(opensArms, jesusHead, 180, 272, scale: 1.54),
  const PenFigure(ground),
  sketch(const [
    PenStroke('M160 302C140 316 120 330 110 350M204 302C224 316 244 330 254 350',
        width: 1.1, alpha: .6),
  ]),
  const PenFigure(fromBehind, x: 52, y: 330, scale: 1.1),
  const PenFigure(fromBehind, x: 92, y: 338, scale: .74),
  const PenFigure(fromBehind, x: 134, y: 340, scale: 1.1),
  const PenFigure(fromBehind, x: 232, y: 340, scale: 1.1),
  const PenFigure(fromBehind, x: 272, y: 338, scale: .7),
  const PenFigure(fromBehind, x: 312, y: 330, scale: 1.1),
  const PenFigure(dove,
      x: 74, y: 90, scale: .9, motion: PenMotion(turns: 2, dx: 9, dy: 6)),
  const PenFigure(dove,
      x: 296,
      y: 72,
      scale: .8,
      flip: true,
      motion: PenMotion(turns: 2, phase: .4, dx: 9, dy: 6)),
]);
