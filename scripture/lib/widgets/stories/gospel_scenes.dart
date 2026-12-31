import '../pen_drawing.dart';
import 'bible_people.dart';
import 'bible_things.dart';
import 'easter_scenes.dart' show cross, lily, olive, oliveLeaves;
import 'moses_scenes.dart' show fish;
import 'scene_parts.dart';
import 'story_figures.dart';
import 'story_scenery.dart';

// The life of Jesus, except for the pictures of the first drawn stories.

const _boat = PenMotion(turns: 3, sway: 1.2, dy: 2.4, x: 180, y: 260);

/// A child in swaddling clothes, its head on the left.
const _baby = [
  PenStroke(
    'M-14 -4C-10 -12 10 -12 20 -5C22 2 12 6 -2 6C-10 6 -15 2 -14 -4Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke('M-2 -9C2 -4 2 2 -2 6M8 -9C12 -4 12 2 8 5', width: .8, alpha: .7),
  PenStroke('O-16 -3 6', width: 1.1, paper: true),
  PenStroke('M-19 -3L-18 -2M-14 -3L-13 -2', width: .8),
  PenStroke('O-16 -3 11', width: .9, accent: true, alpha: .8),
];

final zechariahTemple = scene([
  glow(258, 130, 140, .5),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  const PenFigure(menorah, x: 324, y: 300),
  const PenFigure(shine, x: 254, y: 120, scale: 1.6, motion: pulse),
  ...flyingAngel(254, 146, scale: 1.1),
  const PenFigure(altar, x: 176, y: 310, scale: 1.1),
  const PenFigure(smoke,
      x: 176, y: 262, scale: 1.5, motion: PenMotion(turns: 3, dx: 4, fade: .3)),
  ...person(begs, priestHead, 82, 316, scale: 1.44, nod: -20),
]);

final annunciation = scene([
  glow(110, 130, 150, .5),
], [
  const PenFigure(room),
  const PenFigure(archWindow, x: 190, y: 146, scale: 1.3),
  PenFigure(spiritDove,
      x: 190,
      y: 108,
      scale: .5,
      motion: const PenMotion(turns: 3, dy: 3)),
  sketch(const [
    PenStroke('M200 126L250 190M192 128L236 200', width: .9, accent: true,
        alpha: .6),
  ], motion: pulse),
  const PenFigure(floor),
  PenFigure(wing,
      x: 86, y: 192, scale: 1.3, flip: true, motion: sways(86, 192, -2.4)),
  PenFigure(wing,
      x: 82,
      y: 198,
      scale: 1.1,
      flip: true,
      turn: -30,
      motion: sways(86, 192, -2.4)),
  ...person(reaches, angelHead, 96, 312, scale: 1.52, nod: 6),
  const PenFigure(lily, x: 162, y: 228, scale: 1.1, turn: 12),
  ...person(kneels, maryHead, 272, 316, scale: 1.52, flip: true, nod: 12),
  const PenFigure(jar, x: 326, y: 320, scale: .9),
]);

final visitation = scene([
  glow(186, 200, 130, .44),
], [
  const PenFigure(sun, x: 60, y: 62),
  const PenFigure(sunRays,
      x: 60, y: 62, motion: PenMotion(sway: 14, x: 60, y: 62)),
  const PenFigure(mountains, y: -14),
  const PenFigure(house, x: 292, y: 304, scale: 1.7),
  const PenFigure(ground),
  const PenFigure(embrace, x: 166, y: 314, scale: 1.56),
  const PenFigure(womanHead, x: 206, y: 200, scale: 1.52, flip: true, turn: -4),
  const PenFigure(maryHead, x: 174, y: 180, scale: 1.52, turn: 12),
  const PenFigure(lily, x: 86, y: 322),
  const PenFigure(donkey, x: 52, y: 308, scale: .8),
]);

final josephsDream = scene([
  glow(236, 110, 150, .48),
], [
  const PenFigure(room),
  const PenFigure(shine, x: 236, y: 106, scale: 1.7, motion: pulse),
  ...flyingAngel(236, 124, scale: 1.14),
  sketch(const [
    PenStroke('M30 116L116 116M30 122L116 122', width: 1.3),
    PenStroke(
      'M44 116L44 96L56 96L56 116M70 116L88 92M66 94L80 104M100 98L100 116M94'
      ' 100L106 96',
      width: 1.5,
    ),
  ]),
  const PenFigure(floor),
  const PenFigure(bed, x: 156, y: 314, scale: 1.7),
  ...person(lies, manHead, 148, 292, scale: 1.7),
  const PenFigure(jar, x: 312, y: 322),
]);

final simeonInTemple = scene([
  glow(170, 160, 140, .5),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  const PenFigure(menorah, x: 326, y: 300, scale: 1.1),
  ...person(armless, elderHead, 138, 314, scale: 1.6, nod: 2),
  const PenFigure(_baby, x: 180, y: 220, scale: 1.24),
  sketch(const [
    PenStroke(
      'M126 208C138 222 156 232 176 234L204 226L208 234C190 246 160 248 142 240'
      'C128 232 122 222 120 212Z',
      width: 1.2,
      paper: true,
    ),
  ]),
  ...person(stands, maryHead, 240, 314, scale: 1.44, flip: true),
  ...person(leans, manHead, 290, 312, scale: 1.44, flip: true),
  ...person(stands, hoodedHead, 62, 310, scale: 1.24, nod: 4),
]);

final flightToEgypt = scene([
  glow(82, 74, 100, .3),
], [
  const PenFigure(moon, x: 80, y: 76, scale: 1.3),
  const PenFigure(starsA, x: 40, motion: twinkle),
  const PenFigure(starsB, x: 30, motion: twinkle2),
  sketch(const [
    PenStroke(
      'M216 236L268 152L322 236ZM300 236L334 184L372 236',
      width: 1.1,
      alpha: .7,
    ),
    PenStroke.hatch('M269 156L318 235L286 235Z', 3.8, -56),
  ]),
  const PenFigure(palm, x: 40, y: 292, scale: 1.2),
  PenFigure(palmLeaves, x: 40, y: 292, scale: 1.2, motion: sways(52, 180, 2)),
  const PenFigure(ground),
  const PenFigure(donkey, x: 142, y: 312, scale: 1.44),
  const PenFigure(maryRiding, x: 135, y: 312, scale: 1.44),
  const PenFigure(_baby, x: 162, y: 200, scale: .84),
  sketch(const [
    PenStroke('M142 202C150 210 164 212 178 206L180 212C166 220 150 218 140 210Z',
        width: 1.1, paper: true),
  ]),
  ...person(leans, manHead, 272, 316, scale: 1.44, nod: 4),
]);

final boyInTemple = scene([
  glow(180, 180, 130, .44),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  const PenFigure(seatStone, x: 62, y: 308, scale: 1.3),
  ...person(sitsUpright, elderHead, 62, 308, scale: 1.34, nod: 6),
  const PenFigure(seatStone, x: 296, y: 308, scale: 1.3, flip: true),
  ...person(sitsUpright, priestHead, 296, 308, scale: 1.34, flip: true, nod: 6),
  ...person(stands, hoodedHead, 262, 296, scale: 1.04, flip: true, nod: 8),
  ...person(commands, _boyJesusHead, 172, 316, scale: 1.2, nod: -6),
  const PenFigure(scroll, x: 118, y: 236, scale: .8, turn: -8),
]);

const _boyJesusHead = [
  ...childHead,
  PenStroke('O-1 -1 16', width: .9, accent: true, alpha: .8),
];

final baptismOfJesus = scene([
  glow(180, 90, 170, .58),
], [
  const PenFigure(thinClouds, y: -14, motion: PenMotion(dx: 7)),
  const PenFigure(heavenlyRays, x: 180, y: -14, scale: 1.3, motion: pulse),
  const PenFigure(spiritDove,
      x: 184, y: 78, motion: PenMotion(turns: 3, dy: 5)),
  const PenFigure(hills, y: -6),
  const PenFigure(palm, x: 330, y: 250, scale: .9),
  PenFigure(palmLeaves, x: 330, y: 250, scale: .9, motion: sways(338, 168, 2)),
  sketch(const [
    PenStroke(
      'M-10 250C60 242 120 258 180 250C240 244 300 258 370 248L370 350L-10 350Z',
      width: 1.3,
      paper: true,
    ),
  ]),
  ...person(stands, jesusHead, 200, 330, scale: 1.6, nod: 14),
  ...person(commands, manHead, 116, 326, scale: 1.54, nod: 0),
  PenFigure(const [
    PenStroke(
      'M-10 284C60 274 120 290 180 280C240 274 300 290 370 278L370 350L-10 350Z',
      width: 1.2,
      paper: true,
      tint: .05,
    ),
    PenStroke(
      'M150 288C176 298 224 298 250 288M138 298C170 310 232 310 262 298M76 290C96'
      ' 298 124 298 142 290',
      width: 1.1,
      accent: true,
      alpha: .7,
    ),
    PenStroke(
      'M20 306C44 300 64 308 90 304M280 312C304 306 324 314 346 308M60 332C100'
      ' 326 140 336 180 330M220 334C260 328 290 336 324 332',
      width: .9,
      alpha: .45,
    ),
  ], motion: const PenMotion(turns: 2, dx: 5)),
]);

final temptationInDesert = scene([
  glow(100, 160, 130, .36),
], [
  const PenFigure(sun, x: 60, y: 54),
  const PenFigure(sunRays,
      x: 60, y: 54, motion: PenMotion(sway: 14, x: 60, y: 54)),
  const PenFigure(mountains, y: -20),
  const PenFigure(rocks, x: 256, y: 306, scale: 1.1),
  const PenFigure(ground),
  ...person(reaches, jesusHead, 104, 314, scale: 1.6, nod: 0),
  sketch(const [
    PenStroke(
      'M260 312C252 280 262 244 268 214C264 196 274 180 290 182C306 182 314 196 310'
      ' 214C318 244 328 280 322 312C300 318 280 318 260 312Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke.hatch('M262 310L272 214L276 188L300 186L308 214L320 310L300 314Z',
        2.6, -50, alpha: .7),
    PenStroke.hatch('M262 310L272 214L276 188L300 186L308 214L320 310L300 314Z',
        4, 40, alpha: .4),
    PenStroke('M276 200C278 192 290 192 290 202C290 210 282 214 276 208Z',
        width: 1, paper: true),
    PenStroke('M268 240C254 238 244 232 236 226L232 232C240 244 254 252 268 252Z',
        width: 1.2, paper: true),
  ]),
  PenFigure(serpent, x: 232, y: 326, scale: 1, flip: true,
      motion: sways(232, 326, 1.4)),
  const PenFigure(stones, x: 182, y: 318, scale: 1.2),
]);

final callOfFishermen = scene([
  glow(70, 90, 130, .4),
], [
  const PenFigure(risingSun, x: 64, y: 212),
  const PenFigure(risingRays, x: 64, y: 212, motion: pulse),
  const PenFigure(hills, y: -14),
  const PenFigure(lake, y: -20),
  const PenFigure(mast, x: 246, y: 262, scale: 1.1, motion: _boat),
  ...person(behindEdge, manHead, 212, 240, scale: 1.2, nod: 14, motion: _boat),
  ...person(behindEdge, hoodedHead, 286, 240,
      scale: 1.2, flip: true, nod: 14, motion: _boat),
  const PenFigure(hull, x: 248, y: 262, scale: 1.1, motion: _boat),
  const PenFigure(net, x: 186, y: 270, scale: 1.24, motion: _boat),
  const PenFigure(fish, x: 176, y: 268, scale: .7, turn: 30, motion: _boat),
  const PenFigure(fish, x: 196, y: 276, scale: .7, turn: -40, motion: _boat),
  const PenFigure(fish, x: 188, y: 254, scale: .7, turn: 10, motion: _boat),
  sketch(const [
    PenStroke(
      'M-10 292C40 280 96 288 128 300C146 312 152 330 154 350L-10 350Z',
      width: 1.4,
      paper: true,
    ),
    PenStroke.hatch('M0 296L70 290L126 304L140 328L60 330L0 322Z', 4.4, -18,
        alpha: .36),
  ]),
  ...person(commands, jesusHead, 72, 316, scale: 1.5, nod: -2),
]);

final canaWedding = scene([
  glow(150, 150, 130, .4),
], [
  const PenFigure(room),
  PenFigure(vine, x: 92, y: 78, scale: 1.36, motion: sways(180, 70, .6)),
  const PenFigure(floor),
  const PenFigure(table, x: 268, y: 304, scale: 1.3),
  ...person(behindEdge, manHead, 246, 254, scale: 1.24),
  ...person(behindEdge, womanHead, 292, 254, scale: 1.24, flip: true),
  const PenFigure(table, x: 268, y: 308, scale: 1.3),
  const PenFigure(cup, x: 232, y: 252, scale: 1.1),
  const PenFigure(cup, x: 306, y: 252, scale: 1.1),
  const PenFigure(bread, x: 268, y: 252, scale: 1.2),
  ...person(reaches, jesusHead, 92, 312, scale: 1.52, nod: 6),
  ...person(stands, maryHead, 42, 310, scale: 1.34),
  const PenFigure(jar, x: 124, y: 326, scale: 1.4),
  const PenFigure(jar, x: 162, y: 322, scale: 1.4),
  const PenFigure(jar, x: 146, y: 334, scale: 1.44),
  const PenFigure(jar, x: 188, y: 334, scale: 1.44),
  const PenFigure(jar, x: 108, y: 338, scale: 1.4),
  const PenFigure(jar, x: 226, y: 336, scale: 1.4),
]);

final nicodemusAtNight = scene([
  glow(180, 206, 120, .5, turns: 6),
], [
  const PenFigure(room),
  const PenFigure(archWindow, x: 180, y: 140, scale: 1.7),
  const PenFigure(moon, x: 186, y: 90, scale: .7),
  const PenFigure(floor),
  const PenFigure(seatStone, x: 84, y: 312, scale: 1.4),
  ...person(sitsUpright, jesusHead, 84, 312, scale: 1.5, nod: -2),
  const PenFigure(seatStone, x: 276, y: 312, scale: 1.4, flip: true),
  ...person(sitsUpright, priestHead, 276, 312, scale: 1.5, flip: true, nod: 4),
  const PenFigure(table, x: 180, y: 318, scale: .5),
  PenFigure(torch, x: 180, y: 298, scale: 1.1, motion: flickers(180, 298)),
]);

final womanAtWell = scene([
  glow(260, 76, 130, .36),
], [
  const PenFigure(sun, x: 270, y: 62),
  const PenFigure(sunRays,
      x: 270, y: 62, motion: PenMotion(sway: 14, x: 270, y: 62)),
  const PenFigure(mountains, y: -8),
  const PenFigure(farCity, x: 300, y: 236, scale: .6),
  const PenFigure(ground),
  const PenFigure(seatStone, x: 70, y: 314, scale: 1.5),
  ...person(sitsUpright, jesusHead, 70, 314, scale: 1.5, nod: -4),
  const PenFigure(well, x: 176, y: 312, scale: 1.4),
  ...person(reaches, womanHead, 292, 314, scale: 1.44, flip: true, nod: 6),
  const PenFigure(jar, x: 238, y: 328, scale: 1.1),
]);

final beatitudes = scene([
  glow(184, 110, 160, .44),
], [
  const PenFigure(sun, x: 306, y: 56),
  const PenFigure(sunRays,
      x: 306, y: 56, motion: PenMotion(sway: 14, x: 306, y: 56)),
  const PenFigure(lake, y: -26),
  sketch(const [
    PenStroke(
      'M-10 300C50 280 90 230 140 216C170 208 206 208 232 218C280 236 310 284 370'
      ' 296L370 350L-10 350Z',
      width: 1.4,
      paper: true,
    ),
    PenStroke.hatch('M20 296L140 222L190 220L120 270L50 304Z', 4.4, -30,
        alpha: .3),
  ]),
  const PenFigure(seatStone, x: 176, y: 236, scale: 1.3),
  ...person(sitsUpright, jesusHead, 176, 236, scale: 1.4, nod: 6),
  ...person(sits, womanHead, 60, 300, scale: 1.1, nod: -24),
  ...person(sits, manHead, 110, 318, scale: 1.2, nod: -24),
  ...person(sits, childHead, 156, 322, scale: .94, nod: -26),
  ...person(sits, hoodedHead, 214, 326, scale: 1.2, flip: true, nod: -24),
  ...person(sits, womanHead, 262, 312, scale: 1.14, flip: true, nod: -24),
  ...person(sits, manHead, 312, 322, scale: 1.2, flip: true, nod: -20),
  ...person(sits, elderHead, 30, 332, scale: 1.2, nod: -20),
]);

final ourFather = scene([
  glow(180, 70, 170, .54),
], [
  const PenFigure(heavenlyRays, x: 180, y: -14, scale: 1.4, motion: pulse),
  const PenFigure(olive, x: 40, y: 296, scale: 1.5),
  PenFigure(oliveLeaves, x: 40, y: 296, scale: 1.5, motion: sways(40, 220)),
  const PenFigure(hills),
  const PenFigure(ground),
  ...person(raisesArms, jesusHead, 176, 312, scale: 1.6, nod: -26),
  ...person(kneels, manHead, 78, 320, scale: 1.2, nod: -10),
  ...person(kneels, hoodedHead, 120, 332, scale: 1.1, nod: -10),
  ...person(kneels, manHead, 270, 320, scale: 1.2, flip: true, nod: -10),
  ...person(kneels, hoodedHead, 320, 330, scale: 1.2, flip: true, nod: -10),
]);

final birdsAndLilies = scene([
  glow(90, 80, 130, .4),
], [
  const PenFigure(sun, x: 90, y: 70),
  const PenFigure(sunRays,
      x: 90, y: 70, motion: PenMotion(sway: 14, x: 90, y: 70)),
  const PenFigure(hills, y: 6),
  const PenFigure(dove,
      x: 190, y: 96, motion: PenMotion(turns: 2, dx: 10, dy: 6)),
  const PenFigure(dove,
      x: 268,
      y: 66,
      scale: .8,
      flip: true,
      motion: PenMotion(turns: 2, phase: .3, dx: 9, dy: 6)),
  const PenFigure(dove,
      x: 306,
      y: 134,
      scale: .9,
      flip: true,
      motion: PenMotion(turns: 2, phase: .6, dx: 9, dy: 6)),
  const PenFigure(ground),
  ...person(commands, jesusHead, 128, 314, scale: 1.56, nod: -14),
  ...person(boy, childHead, 72, 322, scale: 1.1, nod: -20),
  PenFigure(lily, x: 204, y: 318, scale: 1.4, motion: sways(204, 318, 2)),
  PenFigure(lily, x: 246, y: 326, scale: 1.7, motion: sways(246, 326, 2)),
  PenFigure(lily, x: 292, y: 316, scale: 1.4, motion: sways(292, 316, 2)),
  PenFigure(lily,
      x: 332, y: 328, scale: 1.6, flip: true, motion: sways(332, 328, 2)),
  PenFigure(lily, x: 26, y: 330, scale: 1.2, motion: sways(26, 330, 2)),
]);

final houseOnRock = scene([
  glow(100, 190, 90, .36),
], [
  const PenFigure(clouds, motion: PenMotion(dx: 6)),
  const PenFigure(rain, motion: PenMotion.fall(-24, 80, turns: 10)),
  const PenFigure(rain,
      x: 12, y: 30, motion: PenMotion.fall(-24, 80, turns: 10, phase: .5)),
  sketch(const [
    PenStroke(
      'M-10 344L10 270L36 236L160 232L190 262L206 344Z',
      width: 1.5,
      paper: true,
    ),
    PenStroke('M36 236L44 270L24 310M160 232L150 268L172 300M96 234L104 280',
        width: 1, alpha: .6),
    PenStroke.hatch('M150 236L186 262L200 340L150 340L146 270Z', 3.8, -56),
  ]),
  const PenFigure(house, x: 98, y: 236, scale: 1.24),
  PenFigure(const [
    PenStroke('M-46 0L-46 -78L46 -78L46 0Z', width: 1.3, paper: true),
    PenStroke('M-52 -78L-52 -87L52 -87L52 -78Z', width: 1.2, paper: true),
    PenStroke('M-10 0L-10 -34L12 -34L12 0ZM-34 -44L-20 -44L-20 -58L-34 -58Z',
        width: 1.1, paper: true),
    PenStroke('M20 -78L10 -56L24 -40L14 -20L26 0M46 -50L32 -42L38 -28',
        width: 1.8),
    PenStroke.hatch('M-45 -76L-34 -76L-36 -2L-45 -2Z', 3, -50),
  ], x: 286, y: 286, scale: .96, turn: 17,
      motion: const PenMotion(turns: 4, sway: 1.6, x: 286, y: 286)),
  PenFigure(const [
    PenStroke(
      'M180 350C190 316 220 300 244 306C254 288 284 284 296 300C312 286 344 288'
      ' 372 300L372 350Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke(
      'M206 326C226 314 246 324 262 316C284 306 306 324 340 312M216 340C246 330'
      ' 280 342 330 330',
      width: 1,
      alpha: .6,
    ),
  ], motion: const PenMotion(turns: 3, dx: 6, dy: 3)),
]);

final sowerInField = scene([
  glow(290, 80, 130, .38),
], [
  const PenFigure(sun, x: 290, y: 66),
  const PenFigure(sunRays,
      x: 290, y: 66, motion: PenMotion(sway: 14, x: 290, y: 66)),
  const PenFigure(birds,
      x: 60, y: 90, scale: 1.2, motion: PenMotion(turns: 2, dx: 9, dy: 6)),
  const PenFigure(hills),
  const PenFigure(wheat, x: 286, y: 282),
  const PenFigure(wheat, x: 316, y: 278),
  const PenFigure(wheat, x: 344, y: 284),
  const PenFigure(ground),
  sketch(const [
    PenStroke(
      'M20 344C60 326 110 316 160 312M80 348C120 332 170 324 220 318M150 350C190'
      ' 336 240 330 290 322M230 350C266 340 310 334 356 328',
      width: 1,
      alpha: .6,
    ),
  ]),
  ...person(walks, hoodedHead, 130, 312, scale: 1.6, nod: 4),
  sketch(const [
    PenStroke(
      'M112 232C104 246 108 262 122 264C138 264 144 250 138 236Z',
      width: 1.2,
      accent: true,
      paper: true,
      tint: .14,
    ),
  ]),
  PenFigure(const [
    PenStroke(
      'O182 214 1.8O196 220 1.8O190 232 1.8O208 234 1.8O202 248 1.8O220 252 1.8'
      'O214 266 1.8O232 272 1.8O226 286 1.8O200 270 1.8O246 290 1.8O236 300 1.8',
      solid: true,
    ),
  ], motion: const PenMotion(turns: 5, dx: 4, dy: 5, fade: .3)),
  const PenFigure(wheat, x: 326, y: 324, scale: 1.2),
  const PenFigure(wheat, x: 290, y: 330, scale: .9),
  const PenFigure(thorns, x: 44, y: 322, scale: .6),
]);

final goodSamaritan = scene([
  glow(170, 200, 120, .4),
], [
  const PenFigure(mountains, y: -14),
  const PenFigure(farCity, x: 66, y: 232, scale: .5),
  const PenFigure(ground),
  ...person(walks, priestHead, 282, 302, scale: .8),
  ...person(walks, hoodedHead, 330, 300, scale: .7),
  const PenFigure(donkey, x: 66, y: 308, scale: 1.14, flip: true),
  ...person(lies, manHead, 240, 330, scale: 1.44),
  ...person(begs, hoodedHead, 148, 320, scale: 1.46, nod: 18),
  sketch(const [
    PenStroke('M226 306L238 300M230 312L246 304', width: 2, accent: true),
  ]),
  const PenFigure(jar, x: 92, y: 334, scale: .8),
  const PenFigure(jar, x: 72, y: 336, scale: .62),
]);

final prodigalWithPigs = scene([
  glow(110, 160, 110, .22),
], [
  const PenFigure(clouds, y: -26, motion: PenMotion(dx: 6)),
  const PenFigure(hills, y: 4),
  const PenFigure(house, x: 316, y: 226, scale: .34),
  const PenFigure(ground),
  sketch(const [
    PenStroke(
      'M190 300L190 252M236 302L236 254M282 300L282 252M328 302L328 254M184 264'
      'L340 268M184 282L340 286',
      width: 1.7,
    ),
  ]),
  ...person(sits, manHead, 98, 314, scale: 1.6, nod: 30),
  const PenFigure(pig, x: 176, y: 326, scale: 1.24),
  const PenFigure(pig, x: 246, y: 318, scale: 1.24, flip: true),
  const PenFigure(pig, x: 312, y: 330, scale: 1.34, flip: true),
  sketch(const [
    PenStroke('M196 340L200 330L236 330L240 340Z', width: 1.2, paper: true),
    PenStroke('O208 328 2O216 327 2O224 328 2', solid: true),
  ]),
]);

final prodigalReturns = scene([
  glow(170, 160, 150, .54),
], [
  const PenFigure(risingSun, x: 70, y: 220),
  const PenFigure(risingRays, x: 70, y: 220, motion: pulse),
  const PenFigure(hills),
  const PenFigure(house, x: 306, y: 300, scale: 1.4),
  const PenFigure(ground),
  ...person(stands, manHead, 330, 316, scale: 1.16, flip: true, nod: 8),
  const PenFigure(embrace, x: 184, y: 316, scale: 1.7, flip: true),
  const PenFigure(manHead, x: 142, y: 200, scale: 1.6, turn: 18),
  const PenFigure(elderHead, x: 176, y: 170, scale: 1.64, flip: true, turn: -14),
  sketch(const [
    PenStroke('M46 330L78 316', width: 1.8),
  ]),
]);

final phariseeAndPublican = scene([
  glow(284, 200, 110, .4),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  sketch(const [
    PenStroke('M60 298L60 288L170 288L170 298Z', width: 1.2, paper: true),
  ]),
  const PenFigure(menorah, x: 180, y: 298, scale: 1.1),
  ...person(raisesArms, priestHead, 110, 290, scale: 1.52, nod: -24),
  ...person(kneels, hoodedHead, 288, 322, scale: 1.4, nod: 34),
  const PenFigure(shine, x: 292, y: 240, scale: 1.3, motion: pulse),
]);

final sheepAndGoats = scene([
  glow(90, 130, 120, .3),
  glow(206, 210, 100, .3, phase: .5),
], [
  const PenFigure(room),
  const PenFigure(archWindow, x: 180, y: 130, scale: 1.2),
  const PenFigure(floor),
  const PenFigure(bed, x: 270, y: 310, scale: 1.24),
  ...person(lies, manHead, 264, 294, scale: 1.2),
  ...person(reaches, womanHead, 206, 312, scale: 1.24, nod: 16),
  const PenFigure(cup, x: 236, y: 232, scale: 1.1),
  ...person(reaches, manHead, 48, 312, scale: 1.4, nod: 8),
  const PenFigure(bread, x: 124, y: 222, scale: 1.4),
  ...person(begs, _hiddenJesus, 158, 324, scale: 1.14, flip: true, nod: -10),
]);

/// Someone poor, with a faint halo.
const _hiddenJesus = [
  ...hoodedHead,
  PenStroke('O-1 0 17', width: .8, accent: true, alpha: .5),
];

final paralyticThroughRoof = scene([
  glow(214, 80, 140, .46),
], [
  sketch(const [
    PenStroke(
      'M-10 40L130 40L134 58L-10 58ZM250 40L370 40L370 58L246 58Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke.hatch('M-10 42L128 42L130 56L-10 56Z', 3.2, -50),
    PenStroke.hatch('M252 42L370 42L370 56L250 56Z', 3.2, -50),
    PenStroke('M130 40L140 34L136 46L144 54M250 40L242 34L246 48L238 56',
        width: 1.3),
    PenStroke('M150 60L142 160M232 60L240 160', width: 1.3),
  ]),
  ...person(begs, hoodedHead, 104, 44, scale: .44, nod: 20),
  ...person(begs, manHead, 278, 44, scale: .44, flip: true, nod: 20),
  sketch(const [
    PenStroke('M126 28L150 60M256 28L232 60', width: 1.2),
    PenStroke('M20 58L18 300M340 58L342 300', width: 1, alpha: .6),
    PenStroke.hatch('M0 60L20 60L18 298L0 298Z', 4.2, -50, alpha: .32),
    PenStroke.hatch('M360 60L340 60L342 298L360 298Z', 4.2, -50, alpha: .32),
  ]),
  sketch(const [
    PenStroke('M132 160L250 160L248 170L134 170Z', width: 1.3, paper: true),
  ], motion: const PenMotion(turns: 3, sway: 1.2, x: 191, y: 60)),
  ...person(lies, manHead, 194, 162,
      scale: 1.04, motion: const PenMotion(turns: 3, sway: 1.2, x: 191, y: 60)),
  const PenFigure(floor),
  ...person(commands, jesusHead, 98, 314, scale: 1.56, nod: -20),
  ...person(stands, womanHead, 228, 304, scale: 1.1, flip: true, nod: -20),
  ...person(stands, priestHead, 276, 310, scale: 1.16, flip: true, nod: -20),
  ...person(stands, manHead, 318, 306, scale: 1.14, flip: true, nod: -20),
  ...person(boy, childHead, 188, 320, scale: 1, nod: -30),
]);

final jairusDaughter = scene([
  glow(190, 200, 130, .44),
], [
  const PenFigure(room),
  const PenFigure(archWindow, x: 270, y: 144, scale: 1.2),
  const PenFigure(floor),
  const PenFigure(bed, x: 236, y: 314, scale: 1.6),
  sketch(const [
    PenStroke(
      'M212 292C208 262 214 246 224 238L242 238C254 248 256 266 256 280L300 284'
      'C322 284 332 288 332 294Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke.hatch('M214 290L222 244L232 244L230 290Z', 2.6, -48),
    PenStroke('M256 280C250 286 244 290 236 292M290 284L288 292', width: .9,
        alpha: .6),
    PenStroke('M220 252C206 250 194 246 184 240L180 248C192 260 208 264 222 264Z',
        width: 1.2, paper: true),
  ]),
  const PenFigure(childHead, x: 230, y: 224, scale: 1.5, flip: true, turn: 6),
  ...person(reaches, jesusHead, 104, 312, scale: 1.56, nod: 10),
  ...person(kneels, manHead, 40, 320, scale: 1.2, nod: -6),
  ...person(stands, womanHead, 326, 300, scale: 1.24, flip: true, nod: 14),
]);

final loavesAndFish = scene([
  glow(176, 110, 160, .46),
], [
  const PenFigure(heavenlyRays, x: 180, y: -20, motion: pulse),
  const PenFigure(lake, y: -34),
  const PenFigure(hills, y: 20),
  const PenFigure(ground, y: 4),
  const PenFigure(fromBehind, x: 30, y: 290, scale: .4),
  const PenFigure(fromBehind, x: 54, y: 286, scale: .38),
  const PenFigure(fromBehind, x: 78, y: 290, scale: .4),
  const PenFigure(fromBehind, x: 262, y: 288, scale: .4),
  const PenFigure(fromBehind, x: 288, y: 292, scale: .42),
  const PenFigure(fromBehind, x: 314, y: 286, scale: .38),
  const PenFigure(fromBehind, x: 340, y: 292, scale: .42),
  ...person(raisesArms, jesusHead, 172, 310, scale: 1.6, nod: -24),
  const PenFigure(bread, x: 126, y: 130, scale: 1.4),
  const PenFigure(bread, x: 220, y: 128, scale: 1.4),
  ...person(boy, childHead, 236, 318, scale: 1.1, flip: true, nod: -20),
  sketch(const [
    PenStroke(
      'M76 332L70 304L132 304L126 332ZM256 336L250 310L312 310L306 336Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke('M72 313L130 313M74 322L128 322M252 319L310 319M254 328L308 328',
        width: .9, alpha: .6),
  ]),
  const PenFigure(bread, x: 88, y: 304),
  const PenFigure(bread, x: 112, y: 304, scale: 1.1),
  const PenFigure(bread, x: 100, y: 298),
  const PenFigure(fish, x: 268, y: 308, scale: 1),
  const PenFigure(fish, x: 294, y: 304, scale: 1, flip: true),
  ...person(sits, womanHead, 40, 336, scale: 1.1, nod: -16),
  ...person(sits, manHead, 340, 336, scale: 1.1, flip: true, nod: -16),
]);

final walkingOnWater = scene([
  glow(112, 130, 150, .48),
], [
  const PenFigure(clouds, y: -24, motion: PenMotion(dx: 6)),
  const PenFigure(moon, x: 306, y: 92, scale: .8),
  const PenFigure(mast, x: 292, y: 226, scale: .7, motion: _boat),
  ...person(behindEdge, manHead, 270, 212, scale: .76, flip: true,
      motion: _boat),
  ...person(behindEdge, hoodedHead, 318, 212, scale: .76, flip: true,
      motion: _boat),
  const PenFigure(hull, x: 294, y: 226, scale: .7, motion: _boat),
  PenFigure(const [
    PenStroke(
      'M-20 236C20 218 50 226 78 240C112 222 142 226 170 240C204 222 238 226 262'
      ' 240C296 224 330 228 380 242L380 300L-20 300Z',
      width: 1.2,
      paper: true,
    ),
    PenStroke.hatch('M-10 250L80 246L170 250L262 248L370 252L370 280L-10 280Z',
        4.6, -20, alpha: .34),
  ], motion: const PenMotion(turns: 3, dx: 8, dy: 3)),
  ...person(reaches, jesusHead, 98, 292, scale: 1.6, nod: 8),
  ...person(raisesArms, manHead, 214, 344, scale: 1.4, flip: true, nod: -20),
  PenFigure(const [
    PenStroke(
      'M-20 296C20 280 60 286 92 298C130 282 170 284 204 296C240 282 290 284 380'
      ' 298L380 350L-20 350Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke.hatch('M-10 308L92 304L204 306L370 308L370 344L-10 344Z', 4.4, -20,
        alpha: .38),
    PenStroke('M66 292C84 300 116 300 134 292M176 292C194 302 236 302 254 292',
        width: 1.1, accent: true),
  ], motion: const PenMotion(turns: 3, phase: .4, dx: 9, dy: 3)),
]);

final peterAndKeys = scene([
  glow(150, 150, 140, .42),
], [
  const PenFigure(thinClouds, motion: PenMotion(dx: 7)),
  const PenFigure(rocks, x: 226, y: 306, scale: 1.7),
  const PenFigure(ground),
  ...person(reaches, jesusHead, 96, 312, scale: 1.6, nod: 6),
  ...person(begs, manHead, 236, 318, scale: 1.5, flip: true, nod: -14),
  sketch(const [
    PenStroke('O176 196 7O188 190 7', width: 2, accent: true, alpha: 1),
    PenStroke(
      'M180 203L194 232L200 229M190 224L196 221M193 196L212 220L218 215M206 212'
      'L211 208',
      width: 2,
      accent: true,
      alpha: 1,
    ),
  ], motion: sways(182, 192, 3)),
  ...person(stands, hoodedHead, 34, 306, scale: 1.24, nod: 4),
]);

final transfiguration = scene([
  glow(180, 120, 180, .72),
], [
  const PenFigure(shine, x: 180, y: 118, scale: 2.4, motion: pulse),
  const PenFigure(shine, x: 180, y: 118, scale: 1.7, motion: twinkle2),
  PenFigure(const [
    PenStroke(
      'M60 230C64 214 90 212 98 222C112 208 144 210 152 224C168 210 200 210 212 224'
      'C226 210 256 212 264 224C280 214 302 218 302 234Z',
      width: 1.1,
      paper: true,
      tint: .06,
    ),
  ], motion: const PenMotion(turns: 2, dx: 5)),
  ...person(opensArms, jesusHead, 180, 218, scale: 1.44, nod: -4),
  ...person(reaches, elderHead, 82, 226, scale: 1.14),
  const PenFigure(tablets, x: 56, y: 194, scale: .6),
  ...person(reaches, hoodedHead, 280, 226, scale: 1.14, flip: true),
  sketch(const [
    PenStroke(
      'M-10 300L50 262L120 270L190 256L260 270L320 260L370 296L370 350L-10 350Z',
      width: 1.4,
      paper: true,
    ),
    PenStroke.hatch('M250 272L320 264L364 296L340 340L270 330Z', 4, -50),
    PenStroke('M120 270L128 306L100 340M260 270L250 310', width: 1, alpha: .6),
  ]),
  ...person(bows, manHead, 74, 326, scale: 1.1),
  ...person(begs, manHead, 176, 330, scale: 1.1, nod: -34),
  ...person(bows, hoodedHead, 296, 328, scale: 1.1, flip: true),
]);

final childrenComeToJesus = scene([
  glow(180, 170, 150, .46),
], [
  const PenFigure(tree, x: 60, y: 296, scale: 1.8),
  PenFigure(leaves, x: 60, y: 296, scale: 1.8, motion: sways(60, 296, .8)),
  const PenFigure(hills, y: 6),
  const PenFigure(ground),
  const PenFigure(seatStone, x: 162, y: 314, scale: 1.6),
  ...person(sitsUpright, jesusHead, 162, 314, scale: 1.66, nod: 12),
  ...person(boy, childHead, 226, 320, scale: 1.1, flip: true, nod: -14),
  ...person(boy, childHead, 256, 326, scale: .94, flip: true, nod: -14),
  ...person(sits, childHead, 100, 324, scale: 1.1, nod: -20),
  ...person(boy, childHead, 124, 330, scale: .8, nod: -20),
  ...person(reaches, womanHead, 314, 314, scale: 1.3, flip: true, nod: 10),
  const PenFigure(lily, x: 40, y: 328),
]);

final blindBartimaeus = scene([
  glow(210, 180, 130, .4),
], [
  const PenFigure(sun, x: 60, y: 58),
  const PenFigure(sunRays,
      x: 60, y: 58, motion: PenMotion(sway: 14, x: 60, y: 58)),
  const PenFigure(cityGate, x: 96, y: 274, scale: .84),
  const PenFigure(ground),
  ...person(stands, manHead, 300, 302, scale: 1.2, flip: true),
  ...person(stands, hoodedHead, 336, 308, scale: 1.2, flip: true),
  ...person(reaches, jesusHead, 242, 314, scale: 1.54, flip: true, nod: 10),
  ...person(begs, _blindHead, 116, 320, scale: 1.44, nod: -18),
  sketch(const [
    PenStroke(
      'M44 336C40 322 62 314 80 318C92 320 98 330 94 338Z',
      width: 1.2,
      accent: true,
      paper: true,
      tint: .14,
    ),
    PenStroke('M20 326L60 340', width: 1.6),
  ]),
]);

const _blindHead = [
  ...manHead,
  PenStroke('M-9 -4L7 -4L7 0L-9 1Z', width: 1, paper: true),
];

final zacchaeusInTree = scene([
  glow(110, 160, 130, .36),
], [
  const PenFigure(house, x: 312, y: 262, scale: .9),
  const PenFigure(hills, y: 6),
  const PenFigure(tree, x: 246, y: 306, scale: 2.4),
  PenFigure(leaves, x: 246, y: 306, scale: 2.4, motion: sways(246, 306, .6)),
  ...person(begs, manHead, 226, 176, scale: 1, flip: true, nod: 18),
  sketch(const [
    PenStroke('M168 188C200 182 236 190 262 180', width: 2.2),
    PenStroke(
      'M150 186C158 170 182 172 184 186C200 180 210 196 198 204C186 214 164 210'
      ' 158 202C146 204 142 192 150 186Z',
      width: 1.1,
      paper: true,
    ),
  ]),
  const PenFigure(ground),
  ...person(commands, jesusHead, 96, 314, scale: 1.6, nod: -26),
  ...person(stands, hoodedHead, 38, 308, scale: 1.2, nod: -10),
  ...person(stands, manHead, 176, 322, scale: 1.14, flip: true),
  ...person(stands, womanHead, 316, 322, scale: 1.14, flip: true, nod: -14),
]);

final marthaAndMary = scene([
  glow(110, 180, 130, .4),
], [
  const PenFigure(room),
  const PenFigure(archWindow, x: 200, y: 148, scale: 1.2),
  const PenFigure(floor),
  const PenFigure(seatStone, x: 72, y: 312, scale: 1.5),
  ...person(sitsUpright, jesusHead, 72, 312, scale: 1.56, nod: 4),
  ...person(sits, womanHead, 168, 324, scale: 1.4, flip: true, nod: -12),
  ...person(armless, womanHead, 278, 310, scale: 1.46, flip: true, nod: 4),
  const PenFigure(jar, x: 246, y: 226, scale: .9),
  const PenFigure(bread, x: 264, y: 226),
  sketch(const [
    PenStroke('M228 226L292 226L290 232L230 232Z', width: 1.3, paper: true),
    PenStroke('M284 208C288 222 280 232 262 234L262 242C284 244 298 230 296 212Z',
        width: 1.2, paper: true),
  ]),
  const PenFigure(fire, x: 326, y: 314, scale: 1.3),
]);

final adulteressForgiven = scene([
  glow(150, 220, 130, .4),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  ...person(walks, elderHead, 288, 300, scale: 1.2, nod: 10),
  ...person(walks, priestHead, 326, 304, scale: 1.24, nod: 10),
  ...person(stands, hoodedHead, 36, 302, scale: 1.2, nod: 10),
  ...person(begs, jesusHead, 108, 322, scale: 1.52, nod: 26),
  ...person(stands, womanHead, 226, 312, scale: 1.44, flip: true, nod: 20),
  sketch(const [
    PenStroke(
      'M150 330C158 326 164 332 172 328M180 332C186 326 194 334 202 328M160 338'
      'C172 334 184 342 196 336',
      width: 1.1,
      accent: true,
    ),
    PenStroke('O268 326 6O284 334 5O304 328 6O322 336 5O254 338 5', width: 1.2,
        paper: true),
  ]),
]);

final lazarusRaised = scene([
  glow(258, 190, 130, .48),
], [
  const PenFigure(hills, y: -30),
  sketch(const [
    PenStroke(
      'M150 306C148 210 180 130 252 112C318 100 366 130 372 180L372 306Z',
      width: 1.5,
      paper: true,
    ),
    PenStroke.hatch('M156 300C158 214 186 142 252 118L240 150L200 210L196 300Z',
        4, -50),
    PenStroke(
      'M206 306L208 214C210 164 306 164 308 214L310 306Z',
      width: 1.4,
      paper: true,
    ),
    PenStroke.hatch('M208 304L210 214C216 176 300 176 306 214L308 304Z', 2.8,
        -50, alpha: .6),
  ]),
  ...person(armless, _wrappedHead, 254, 306, scale: 1.3, flip: true),
  sketch(const [
    PenStroke(
      'M234 214L276 220M232 230L276 238M230 248L280 254M230 266L282 272M228 284'
      'L284 290',
      width: 1.2,
    ),
    PenStroke('M282 276C296 280 300 292 294 304M232 262C222 270 220 282 226 292',
        width: 1.1),
  ]),
  const PenFigure(ground),
  sketch(const [
    PenStroke('O334 292 36', width: 1.4, paper: true),
    PenStroke.hatch('M312 300L360 280L366 306L336 326L314 318Z', 3.4, -50),
  ]),
  ...person(commands, jesusHead, 86, 314, scale: 1.56, nod: -4),
  ...person(kneels, womanHead, 176, 328, scale: 1.1, nod: -10),
  ...person(kneels, womanHead, 30, 326, scale: 1.1, nod: -10),
]);

const _wrappedHead = [
  PenStroke(
    'M-9 -8C-6 -14 6 -13 8 -4C10 4 6 11 0 12C-8 12 -13 0 -9 -8Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke('M-10 -5L8 -6M-10 1L9 0M-8 7L7 6', width: .9, alpha: .8),
];

final palmSunday = scene([
  glow(200, 130, 150, .42),
], [
  const PenFigure(sun, x: 60, y: 54),
  const PenFigure(sunRays,
      x: 60, y: 54, motion: PenMotion(sway: 14, x: 60, y: 54)),
  const PenFigure(cityGate, x: 268, y: 276, scale: .94),
  const PenFigure(ground),
  ...person(raisesArms, manHead, 292, 306, scale: 1.1, flip: true),
  ...person(raisesArms, womanHead, 336, 312, scale: 1.16, flip: true),
  PenFigure(palmBranch, x: 262, y: 196, scale: 1, motion: sways(262, 196, 6)),
  PenFigure(palmBranch,
      x: 304, y: 194, flip: true, motion: sways(304, 194, -6)),
  const PenFigure(donkey, x: 158, y: 314, scale: 1.5),
  ...person(sitsUpright, jesusHead, 146, 264, scale: 1.24, nod: -2),
  ...person(commands, hoodedHead, 46, 312, scale: 1.2),
  PenFigure(palmBranch, x: 96, y: 198, scale: 1.1, motion: sways(96, 198, 6)),
  PenFigure(palmBranch, x: 232, y: 330, turn: 84),
  PenFigure(palmBranch, x: 90, y: 334, turn: 78),
  ...person(boy, childHead, 258, 328, scale: 1, flip: true, nod: -20),
]);

final cleansingTemple = scene([
  glow(130, 150, 130, .36),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  ...person(commands, jesusHead, 108, 312, scale: 1.6),
  sketch(const [
    PenStroke('M176 172C196 150 214 170 206 190C200 206 214 214 226 206M176 172'
        'C200 160 222 180 220 196', width: 1.4),
  ], motion: sways(176, 172, 6)),
  PenFigure(table, x: 246, y: 316, scale: 1, turn: 28),
  PenFigure(const [
    PenStroke(
      'O214 264 3.4O232 252 3.4O250 262 3.4O268 250 3.4O226 280 3.4O290 266 3.4O206'
      ' 284 3.4',
      width: 1.1,
      accent: true,
      paper: true,
      tint: .3,
    ),
  ], motion: const PenMotion(turns: 5, dy: 5, dx: 2)),
  ...person(walks, manHead, 308, 312, scale: 1.24, nod: -10),
  const PenFigure(dove,
      x: 240, y: 130, scale: .8, motion: PenMotion(turns: 3, dx: 9, dy: 6)),
  const PenFigure(dove,
      x: 288, y: 166, scale: .7, motion: PenMotion(turns: 3, phase: .4, dx: 9, dy: 6)),
  const PenFigure(sheep, x: 336, y: 328, scale: 1.1),
  const PenFigure(sheep, x: 182, y: 332, scale: 1.1),
  sketch(const [
    PenStroke('O160 330 3O146 336 3O214 336 3O262 334 3', width: 1, accent: true,
        paper: true, tint: .3),
  ]),
]);

final footwashing = scene([
  glow(170, 230, 130, .44, turns: 5),
], [
  const PenFigure(room),
  PenFigure(lantern, x: 180, y: 34, scale: 1.4, motion: sways(180, 34, 3)),
  const PenFigure(floor),
  ...person(behindEdge, manHead, 326, 262, scale: 1.2, flip: true, nod: 12),
  ...person(behindEdge, hoodedHead, 292, 262, scale: 1.2, flip: true, nod: 12),
  sketch(const [
    PenStroke('M270 266L372 266L372 276L270 276Z', width: 1.3, paper: true),
    PenStroke('M280 276L280 304M350 276L350 304', width: 1.5),
  ]),
  const PenFigure(seatStone, x: 238, y: 312, scale: 1.5, flip: true),
  ...person(sitsUpright, manHead, 238, 312, scale: 1.5, flip: true, nod: 14),
  ...person(begs, jesusHead, 106, 318, scale: 1.5, nod: 18),
  sketch(const [
    PenStroke('M150 326C148 314 152 310 156 308L206 308C212 310 214 316 210 326Z',
        width: 1.3, accent: true, paper: true, tint: .16),
    PenStroke('M160 314C172 318 192 318 204 314', width: 1, accent: true),
    PenStroke(
      'M96 258C106 252 118 254 124 262L120 300C112 304 104 302 98 298Z',
      width: 1.1,
      paper: true,
    ),
    PenStroke('M100 292L120 294M100 286L121 288', width: .9, accent: true),
  ]),
]);

final kissOfJudas = scene([
  glow(60, 150, 80, .44, turns: 6),
  glow(258, 180, 80, .46, turns: 7),
], [
  const PenFigure(moon, x: 180, y: 56, scale: .9),
  const PenFigure(starsA, motion: twinkle),
  const PenFigure(olive, x: 34, y: 290, scale: 1.4),
  PenFigure(oliveLeaves, x: 34, y: 290, scale: 1.4, motion: sways(34, 220)),
  const PenFigure(hills, y: 6),
  const PenFigure(ground),
  ...person(guard, soldierHead, 342, 306, scale: 1.24, flip: true),
  ...person(commands, soldierHead, 308, 312, scale: 1.2, flip: true),
  ...person(commands, hoodedHead, 62, 310, scale: 1.2),
  PenFigure(torch, x: 112, y: 200, scale: 1.2, motion: flickers(112, 200)),
  const PenFigure(embrace, x: 206, y: 316, scale: 1.56, flip: true),
  const PenFigure(jesusHead, x: 166, y: 198, scale: 1.5, turn: 2),
  const PenFigure(manHead, x: 202, y: 184, scale: 1.5, flip: true, turn: -12),
  PenFigure(torch, x: 258, y: 202, scale: 1.2, motion: flickers(258, 202)),
]);

final peterDenies = scene([
  glow(186, 270, 110, .56, turns: 7),
], [
  const PenFigure(starsB, motion: twinkle),
  sketch(const [
    PenStroke('M-10 120L112 120L112 300M-10 110L118 110L118 120M260 304L260 96'
        'L372 96M254 96L254 86L372 86', width: 1.3),
    PenStroke.hatch('M0 122L40 122L34 296L0 296Z', 4, -50, alpha: .34),
    PenStroke.hatch('M330 98L360 98L360 298L326 298Z', 4, -50, alpha: .34),
  ]),
  const PenFigure(rooster, x: 292, y: 86, scale: 1.7, flip: true),
  sketch(const [
    PenStroke('M252 34C244 30 240 22 242 14M246 46C236 46 228 42 224 34M252 58'
        'C244 62 236 62 228 58', width: 1.1, accent: true),
  ], motion: pulse),
  const PenFigure(ground),
  ...person(stands, jesusHead, 46, 300, scale: 1.1, nod: 0),
  ...person(guard, soldierHead, 84, 304, scale: 1.06),
  PenFigure(fire, x: 182, y: 316, scale: 2, motion: flickers(182, 316)),
  ...person(opensArms, manHead, 254, 316, scale: 1.5, flip: true, nod: 10),
  ...person(reaches, womanHead, 128, 322, scale: 1.2, nod: -4),
  ...person(sits, hoodedHead, 328, 330, scale: 1.2, flip: true),
]);

final jesusBeforePilate = scene([
  glow(150, 150, 140, .36),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  sketch(const [
    PenStroke('M210 298L210 286L334 286L334 298Z', width: 1.2, paper: true),
  ]),
  const PenFigure(throne, x: 278, y: 288, scale: 1.4, flip: true),
  ...person(sitsUpright, manHead, 278, 288, scale: 1.4, flip: true),
  sketch(const [
    PenStroke('M216 252C222 246 242 246 248 252C244 260 220 260 216 252Z',
        width: 1.2, accent: true, paper: true, tint: .2),
  ]),
  ...person(stands, jesusWithThorns, 142, 314, scale: 1.64, nod: 12),
  sketch(const [
    PenStroke(
      'M138 186C118 200 112 250 104 306L128 308C132 260 138 220 152 194Z',
      width: 1.2,
      accent: true,
      paper: true,
      tint: .2,
    ),
    PenStroke('M160 212L176 218M158 218L176 224', width: 1.8),
  ]),
  ...person(guard, soldierHead, 66, 308, scale: 1.34),
]);

final wayOfTheCross = scene([
  glow(170, 130, 140, .36),
], [
  const PenFigure(clouds, y: -26, motion: PenMotion(dx: 6)),
  const PenFigure(farCity, x: 70, y: 226, scale: .8),
  sketch(const [
    PenStroke(
      'M-10 306C80 300 180 296 260 270C300 256 340 236 370 228L370 350L-10 350Z',
      width: 1.4,
      paper: true,
    ),
    PenStroke.hatch('M10 312L190 304L280 276L366 238L366 270L250 320L60 330Z',
        4.4, -22, alpha: .34),
  ]),
  ...person(guard, soldierHead, 316, 262, scale: 1.1),
  const PenFigure(cross, x: 24, y: 318, scale: 1.7, turn: 58),
  ...person(walks, jesusWithThorns, 178, 312, scale: 1.52, nod: 26),
  ...person(reaches, manHead, 78, 324, scale: 1.3, nod: 4),
  ...person(begs, womanHead, 284, 322, scale: 1.2, flip: true, nod: -10),
]);

final burialOfJesus = scene([
  glow(170, 220, 130, .36),
], [
  const PenFigure(cross, x: 60, y: 208, scale: .8),
  const PenFigure(cross, x: 24, y: 214, scale: .56),
  const PenFigure(cross, x: 98, y: 214, scale: .56),
  const PenFigure(hills, y: 0),
  sketch(const [
    PenStroke(
      'M196 306C194 220 222 150 288 132C336 124 366 140 374 170L374 306Z',
      width: 1.5,
      paper: true,
    ),
    PenStroke('M246 306L248 226C250 184 330 184 332 226L334 306Z', width: 1.4,
        paper: true),
    PenStroke.hatch('M248 304L250 226C256 192 324 192 330 226L332 304Z', 2.8,
        -50, alpha: .6),
    PenStroke.hatch('M200 300C202 226 226 162 280 138L262 176L238 226L236 300Z',
        4, -50),
  ]),
  const PenFigure(ground),
  ...person(stands, elderHead, 214, 304, scale: 1.24, flip: true, nod: 16),
  ...person(stands, manHead, 40, 306, scale: 1.24, nod: 16),
  ...person(kneels, maryHead, 158, 314, scale: 1.2, flip: true, nod: 20),
  ...person(lies, jesusHead, 136, 328, scale: 1.6),
  sketch(const [
    PenStroke('M60 336C110 328 180 332 240 326L236 342L70 344Z', width: 1.2,
        paper: true),
  ]),
]);

final emmausSupper = scene([
  glow(180, 180, 150, .6),
], [
  const PenFigure(room),
  const PenFigure(archWindow, x: 72, y: 150, scale: 1.2),
  PenFigure(lantern, x: 288, y: 34, scale: 1.4, motion: sways(288, 34, 3)),
  const PenFigure(shine, x: 182, y: 156, scale: 1.8, motion: pulse),
  const PenFigure(floor),
  ...person(behindEdge, jesusHead, 180, 262, scale: 1.9),
  const PenFigure(table, x: 180, y: 314, scale: 1.5),
  const PenFigure(bread, x: 158, y: 232, scale: 1.4, turn: -10),
  const PenFigure(bread, x: 200, y: 232, scale: 1.4, turn: 10),
  const PenFigure(cup, x: 226, y: 252, scale: 1.2),
  const PenFigure(seatStone, x: 72, y: 318, scale: 1.4),
  ...person(sitsUpright, manHead, 72, 318, scale: 1.5, nod: -10),
  const PenFigure(seatStone, x: 292, y: 318, scale: 1.4, flip: true),
  ...person(sitsUpright, hoodedHead, 292, 318, scale: 1.5, flip: true, nod: -10),
]);

final doubtingThomas = scene([
  glow(150, 150, 150, .56),
], [
  const PenFigure(room),
  sketch(const [
    PenStroke('M264 296L264 140L336 140L336 296Z', width: 1.3, paper: true),
    PenStroke('M276 150L324 150L324 210L276 210ZM276 222L324 222L324 286L276 286Z',
        width: 1, alpha: .6),
    PenStroke('M254 222L342 216L342 206L254 212Z', width: 1.3, paper: true),
  ]),
  const PenFigure(floor),
  const PenFigure(shine, x: 140, y: 170, scale: 2.1, motion: pulse),
  ...person(stands, manHead, 46, 308, scale: 1.3, nod: -4),
  ...person(opensArms, jesusHead, 138, 312, scale: 1.64, nod: 8),
  ...person(begs, hoodedHead, 252, 320, scale: 1.44, flip: true, nod: -8),
  sketch(const [
    PenStroke('O94 212 1.6O181 204 1.6M146 224L154 222', width: 1.4, accent: true),
  ]),
  ...person(stands, manHead, 326, 312, scale: 1.24, flip: true, nod: 6),
]);

final breakfastByLake = scene([
  glow(262, 110, 150, .44),
], [
  const PenFigure(risingSun, x: 270, y: 206, scale: 1.1),
  const PenFigure(risingRays, x: 270, y: 206, scale: 1.1, motion: pulse),
  const PenFigure(hills, y: -20),
  const PenFigure(lake, y: -24),
  const PenFigure(mast, x: 300, y: 254, scale: .8, motion: _boat),
  ...person(behindEdge, manHead, 282, 238, scale: .8, flip: true, motion: _boat),
  ...person(behindEdge, hoodedHead, 320, 238,
      scale: .8, flip: true, motion: _boat),
  const PenFigure(hull, x: 302, y: 254, scale: .8, motion: _boat),
  sketch(const [
    PenStroke(
      'M-10 280C80 268 190 276 260 292C300 302 340 312 370 312L370 350L-10 350Z',
      width: 1.4,
      paper: true,
    ),
    PenStroke.hatch('M0 286L140 276L270 298L356 318L200 328L20 322Z', 4.4, -18,
        alpha: .34),
  ]),
  ...person(reaches, jesusHead, 72, 312, scale: 1.52, nod: 8),
  PenFigure(fire, x: 156, y: 322, scale: 1.7, motion: flickers(156, 322)),
  const PenFigure(fish, x: 154, y: 292, scale: 1.1),
  ...person(kneels, manHead, 236, 322, scale: 1.34, flip: true, nod: -10),
  const PenFigure(sheepLying, x: 26, y: 334),
  const PenFigure(bread, x: 118, y: 334),
]);

final ascension = scene([
  glow(180, 80, 180, .62),
], [
  const PenFigure(shine, x: 180, y: 90, scale: 2.4, motion: pulse),
  ...person(opensArms, jesusHead, 180, 178, scale: 1.4,
      motion: const PenMotion(turns: 2, dy: 5)),
  PenFigure(const [
    PenStroke(
      'M104 186C106 170 132 168 140 178C154 164 184 166 192 180C206 166 236 168 242'
      ' 182C256 176 272 182 270 194C262 206 240 204 230 200C214 210 194 208 186'
      ' 200C170 210 148 208 140 200C126 206 106 202 104 186Z',
      width: 1.2,
      paper: true,
      tint: .08,
    ),
  ], motion: const PenMotion(turns: 2, dy: 5, dx: 2)),
  const PenFigure(hills, y: 30),
  const PenFigure(ground),
  ...person(raisesArms, manHead, 60, 314, scale: 1.14, nod: -34),
  ...person(stands, hoodedHead, 104, 320, scale: 1.14, nod: -34),
  ...person(kneels, maryHead, 152, 326, scale: 1.16, nod: -30),
  ...person(kneels, manHead, 212, 326, scale: 1.16, flip: true, nod: -30),
  ...person(stands, manHead, 262, 320, scale: 1.14, flip: true, nod: -34),
  ...person(raisesArms, hoodedHead, 308, 314, scale: 1.14, flip: true, nod: -34),
]);
