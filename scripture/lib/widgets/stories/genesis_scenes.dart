import 'dart:ui';
import '../pen_drawing.dart';
import 'bible_people.dart';
import 'bible_things.dart';
import 'daniel_scenes.dart' show pit;
import 'moses_scenes.dart' show bush, fish;
import 'noah_scenes.dart' show elephant, giraffe, ladder;
import 'scene_parts.dart';
import 'story_figures.dart';
import 'story_scenery.dart';

final creationLight = scene([
  glow(180, 132, 170, .6, from: .3, fade: .12),
], [
  sketch(const [
    PenStroke.hatch('M0 0L360 0L300 60L180 34L60 60L0 40Z', 3.4, -40,
        alpha: .6),
    PenStroke.hatch('M0 30L64 58L34 130L60 214L0 240Z', 3.6, -56, alpha: .55),
    PenStroke.hatch('M360 30L296 58L326 130L300 214L360 240Z', 3.6, 56,
        alpha: .55),
    PenStroke.hatch('M0 0L120 0L40 90L0 200Z', 4.4, 34, alpha: .4),
    PenStroke.hatch('M360 0L240 0L320 90L360 200Z', 4.4, -34, alpha: .4),
  ]),
  const PenFigure(shine, x: 180, y: 130, scale: 1.7, motion: pulse),
  const PenFigure(
    spiritDove,
    x: 180,
    y: 132,
    scale: 1.25,
    motion: PenMotion(turns: 2, dy: 5),
  ),
  const PenFigure(
    [
      PenStroke(
        'M-20 250C20 226 50 238 78 252C112 232 142 236 170 250C204 230 238 236'
        ' 262 250C296 232 330 236 380 252L380 350L-20 350Z',
        width: 1.3,
        paper: true,
      ),
      PenStroke.hatch(
        'M-10 262L80 256L170 262L262 258L370 264L370 300L-10 300Z',
        4.4,
        -20,
        alpha: .36,
      ),
    ],
    motion: PenMotion(turns: 2, dx: 9, dy: 3),
  ),
  const PenFigure(
    [
      PenStroke(
        'M-20 292C30 270 70 282 104 294C140 276 180 280 214 294C250 276 300 280'
        ' 380 294L380 352L-20 352Z',
        width: 1.3,
        paper: true,
      ),
      PenStroke.hatch(
        'M-10 304L104 300L214 302L370 304L370 344L-10 344Z',
        4.4,
        -20,
        alpha: .4,
      ),
    ],
    motion: PenMotion(turns: 2, phase: .4, dx: 10, dy: 3),
  ),
]);

final creationSky = scene([
  glow(76, 76, 110, .34),
  glow(292, 70, 70, .16, phase: .5),
], [
  const PenFigure(sun, x: 76, y: 76, scale: 1.15),
  const PenFigure(sunRays,
      x: 76, y: 76, scale: 1.15, motion: PenMotion(sway: 14, x: 76, y: 76)),
  const PenFigure(moon, x: 290, y: 80, scale: 1.1),
  sketch(const [
    PenStroke(
      'M236 40L242 40M239 37L239 43M330 128L336 128M333 125L333 131M252 112L257'
      ' 112M254.5 109.5L254.5 114.5M336 34L341 34M338.5 31.5L338.5 36.5',
      width: .9,
    ),
    PenStroke('O214 70 1O270 134 1.2O310 40 1O350 80 1O228 148 1', solid: true),
  ], motion: twinkle),
  const PenFigure(mountains, y: 20),
  const PenFigure(lake, y: 28),
  sketch(const [
    PenStroke(
      'M-10 262C40 244 100 246 144 266C176 280 196 306 206 350L-10 350Z',
      width: 1.4,
      paper: true,
    ),
    PenStroke.hatch('M0 268L80 254L142 270L186 310L120 322L10 312Z', 4.4, -18,
        alpha: .36),
  ]),
  const PenFigure(tree, x: 70, y: 282, scale: 1.2),
  PenFigure(leaves, x: 70, y: 282, scale: 1.2, motion: sways(70, 282)),
  const PenFigure(palm, x: 132, y: 292, scale: .7),
  PenFigure(palmLeaves, x: 132, y: 292, scale: .7, motion: sways(140, 228, 2)),
  const PenFigure(wheat, x: 30, y: 318, scale: .9),
  const PenFigure(wheat, x: 104, y: 326, scale: .8),
  const PenFigure(grass, x: 56, y: 322),
  const PenFigure(grass, x: 158, y: 320),
]);

final creationAnimals = scene([
  glow(262, 70, 130, .3),
], [
  const PenFigure(sun, x: 270, y: 60),
  const PenFigure(sunRays,
      x: 270, y: 60, motion: PenMotion(sway: 14, x: 270, y: 60)),
  const PenFigure(birds,
      x: 24, y: 50, motion: PenMotion(turns: 2, dx: 9, dy: 4)),
  const PenFigure(dove,
      x: 150, y: 96, scale: .8, motion: PenMotion(turns: 2, dx: 10, dy: 6)),
  const PenFigure(hills, y: -26),
  const PenFigure(giraffe, x: 232, y: 226, scale: .92),
  sketch(const [
    PenStroke(
      'M-10 222C80 212 240 216 370 220L370 350L-10 350Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke.hatch('M10 226L180 218L350 226L300 238L80 238Z', 4.4, -18,
        alpha: .34),
  ]),
  const PenFigure(elephant, x: 68, y: 254, scale: .96),
  const PenFigure(lion, x: 286, y: 262, scale: .9, flip: true),
  const PenFigure(sheep, x: 166, y: 252, scale: 1.1),
  const PenFigure(sheepLying, x: 200, y: 264, scale: .9, flip: true),
  sketch(const [
    PenStroke(
      'M-10 286C40 276 92 290 140 282C200 274 268 290 370 280L370 350L-10 350Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke(
      'M20 298C44 294 70 302 98 298M210 296C240 292 264 300 296 296M120 334C150'
      ' 330 180 338 214 334M286 326C306 322 326 330 346 326',
      width: .9,
      alpha: .45,
    ),
  ]),
  const PenFigure(fish,
      x: 80, y: 316, scale: 1.3, motion: PenMotion(turns: 2, dx: 14, dy: 3)),
  const PenFigure(fish,
      x: 176,
      y: 308,
      flip: true,
      motion: PenMotion(turns: 2, phase: .4, dx: 12, dy: 3)),
  const PenFigure(fish,
      x: 268, y: 316, scale: 1.5, motion: PenMotion(turns: 2, dx: 12, dy: 3)),
]);

const _bust = PenBody([
  PenStroke(
    'M-24 2C-25 -22 -23 -40 -8 -45C-3 -46 5 -46 10 -45C22 -40 25 -22 24 2Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke('M-15 2C-15 -10 -15 -20 -13 -27M15 2C15 -10 15 -20 13 -27M-9 -40'
      'C-4 -38 4 -38 9 -41', width: 1, alpha: .75),
  PenStroke.hatch('M-22 -20L-15 -26L-15 0L-22 0Z', 2.4, -48),
], Offset(2, -54));

final creationMan = scene([
  glow(180, 110, 170, .46),
], [
  const PenFigure(heavenlyRays, x: 180, y: -10, scale: 1.4, motion: pulse),
  const PenFigure(shine, x: 180, y: 150, scale: 1.9, motion: twinkle2),
  const PenFigure(tree, x: 40, y: 292, scale: 1.7),
  PenFigure(leaves, x: 40, y: 292, scale: 1.7, motion: sways(40, 292, .8)),
  const PenFigure(tree, x: 328, y: 288, scale: 1.5),
  PenFigure(leaves, x: 328, y: 288, scale: 1.5, motion: sways(328, 288, .8)),
  ...person(_bust, manHead, 146, 266, scale: 1.7, nod: -12),
  ...person(_bust, womanHead, 214, 268, scale: 1.55, flip: true, nod: -12),
  const PenFigure(ground, y: 8),
  PenFigure(leaves, x: 128, y: 356, scale: 1.05, motion: sways(128, 330)),
  PenFigure(leaves,
      x: 226, y: 358, scale: 1.05, flip: true, motion: sways(226, 330)),
  PenFigure(leaves, x: 178, y: 366, motion: sways(178, 340)),
  const PenFigure(sheepLying, x: 48, y: 322),
  const PenFigure(sheep, x: 318, y: 324, flip: true),
]);

final edenTemptation = scene([
  glow(196, 110, 130, .26),
], [
  const PenFigure(hills, y: 10),
  const PenFigure(tree, x: 196, y: 306, scale: 2.1),
  PenFigure(leaves, x: 196, y: 306, scale: 2.1, motion: sways(196, 300, .6)),
  sketch(const [
    PenStroke(
      'O128 150 7O160 122 7O236 128 7O266 162 7O206 158 7O180 186 7',
      width: 1.1,
      accent: true,
      paper: true,
      tint: .3,
    ),
  ], motion: sways(196, 300, .6)),
  const PenFigure(ground),
  PenFigure(serpent,
      x: 214, y: 232, scale: 1.25, flip: true, motion: sways(200, 236, 2)),
  ...person(_bust, womanHead, 104, 300, scale: 1.6, nod: -16),
  sketch(const [
    PenStroke(
      'M128 240C146 226 156 214 164 198L173 203C168 224 152 246 132 262Z',
      width: 1.2,
      paper: true,
    ),
    PenStroke('M164 198C163 192 167 186 171 185C175 189 176 197 173 203Z',
        width: 1, paper: true),
  ]),
  ...person(_bust, manHead, 298, 300, scale: 1.7, flip: true),
  PenFigure(leaves, x: 92, y: 380, scale: 1.1, motion: sways(92, 340)),
  PenFigure(leaves,
      x: 298, y: 382, scale: 1.15, flip: true, motion: sways(298, 340)),
]);

final edenExile = scene([
  glow(92, 120, 140, .4),
], [
  const PenFigure(tree, x: 22, y: 296, scale: 1.7),
  PenFigure(leaves, x: 22, y: 296, scale: 1.7, motion: sways(22, 296, .8)),
  const PenFigure(shine, x: 98, y: 130, scale: 1.8, motion: pulse),
  ...flyingAngel(98, 150, scale: 1.1),
  PenFigure(const [
    PenStroke(
      'M0 0C-9 -20 6 -30 -3 -46C-8 -60 6 -66 4 -84C14 -68 8 -58 12 -46C16 -30 4'
      ' -20 7 0Z',
      width: 1.1,
      accent: true,
      paper: true,
      tint: .28,
    ),
  ], x: 133, y: 100, turn: 24, motion: flickers(133, 100)),
  sketch(const [
    PenStroke(
      'M206 236L230 214L252 226L286 192L320 226L370 208',
      width: 1.1,
      alpha: .5,
    ),
    PenStroke.hatch('M288 196L318 226L300 240L280 222Z', 4, -50, alpha: .3),
  ]),
  const PenFigure(ground),
  ...person(walks, womanHead, 222, 308, scale: 1.22, nod: 22),
  ...person(walks, manHead, 290, 314, scale: 1.34, nod: 20),
  const PenFigure(thorns, x: 338, y: 322, scale: .5),
  const PenFigure(stones, x: 190, y: 328),
]);

final cainAndAbel = scene([
  glow(98, 80, 110, .4),
  glow(102, 238, 50, .3, turns: 7),
], [
  const PenFigure(heavenlyRays, x: 98, y: -6, motion: pulse),
  sketch(const [
    PenStroke(
      'M214 60C222 44 244 42 254 54C266 40 292 42 298 58C314 48 340 52 370 66',
      width: 1.1,
      alpha: .7,
    ),
    PenStroke.hatch('M220 4L370 4L370 64L300 56L254 52L214 58Z', 4, -30,
        alpha: .4),
  ]),
  const PenFigure(hills, y: 4),
  const PenFigure(ground),
  const PenFigure(altar, x: 104, y: 306, scale: 1.25),
  PenFigure(blaze, x: 104, y: 256, scale: .9, motion: flickers(104, 256)),
  const PenFigure(smoke,
      x: 102, y: 196, scale: 1.4, motion: PenMotion(turns: 3, dx: 3, fade: .3)),
  ...person(kneels, manHead, 40, 314, scale: 1.2, nod: -20),
  const PenFigure(lamb, x: 158, y: 318, scale: 1.0, flip: true),
  const PenFigure(altar, x: 224, y: 304, scale: 1.1),
  const PenFigure(wheat, x: 214, y: 268, scale: .8, turn: -60),
  const PenFigure(wheat, x: 232, y: 268, scale: .8, turn: 40),
  sketch(const [
    PenStroke(
      'M206 246C194 240 186 246 172 238M210 252C196 252 188 258 176 254',
      width: 1,
      alpha: .5,
    ),
  ]),
  ...person(armless, hoodedHead, 306, 312, scale: 1.42, nod: 26),
  sketch(const [
    PenStroke(
      'M298 206C290 222 288 238 292 252L303 250C302 238 306 224 312 212Z',
      width: 1.2,
      paper: true,
    ),
    PenStroke('M292 252C290 260 294 266 300 265C305 262 305 255 303 250Z',
        width: 1, paper: true),
  ]),
]);

final babelTower = scene([
  glow(180, 60, 130, .3),
], [
  const PenFigure(sun, x: 306, y: 60),
  const PenFigure(sunRays,
      x: 306, y: 60, motion: PenMotion(sway: 14, x: 306, y: 60)),
  const PenFigure(thinClouds, y: 30, motion: PenMotion(dx: 8)),
  const PenFigure(hills, y: 16),
  sketch(const [
    PenStroke('M84 304L98 232L262 232L276 304Z', width: 1.4, paper: true),
    PenStroke('M104 232L116 170L244 170L256 232Z', width: 1.4, paper: true),
    PenStroke('M122 170L132 114L228 114L238 170Z', width: 1.3, paper: true),
    PenStroke('M138 114L146 68L214 68L222 114Z', width: 1.3, paper: true),
    PenStroke(
      'M152 68L156 44L168 44L170 34L184 38L188 50L204 48L208 68Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke(
      'M84 304L262 250M98 232L244 188M116 170L230 128M132 114L216 80',
      width: 1.1,
      alpha: .75,
    ),
    PenStroke(
      'M112 292L112 276C112 268 124 268 124 276L124 290M152 280L152 264C152 256'
      ' 164 256 164 264L164 276M194 300L194 284C194 276 206 276 206 284L206 300'
      'M234 300L234 278C234 270 246 270 246 278L246 300M126 214L126 202C126 195'
      ' 136 195 136 202L136 212M162 224L162 212C162 205 172 205 172 212L172 224'
      'M200 224L200 208C200 201 210 201 210 208L210 224M228 224L228 206C228 200'
      ' 238 200 238 206L238 224M146 162L146 150C146 144 154 144 154 150L154 158'
      'M178 162L178 148C178 142 186 142 186 148L186 162M208 162L208 144C208 138'
      ' 216 138 216 144L216 162M158 106L158 94M178 106L178 92M198 106L198 90',
      width: 1,
      alpha: .7,
    ),
    PenStroke.hatch('M250 234L262 234L274 302L248 302Z', 3.4, -50),
    PenStroke.hatch('M234 172L244 172L254 230L236 230Z', 3.4, -50),
    PenStroke.hatch('M218 116L228 116L236 168L220 168Z', 3.4, -50),
    PenStroke.hatch('M204 70L214 70L220 112L206 112Z', 3.2, -50),
    PenStroke('M208 68L228 34M228 34L228 50M222 34L240 34', width: 1.3),
    PenStroke('M224 50L232 50L232 58L224 58Z', width: 1, paper: true),
  ]),
  const PenFigure(ladder, x: 88, y: 300, scale: .7),
  const PenFigure(ground),
  ...person(reaches, manHead, 56, 312, scale: .86, nod: -14),
  ...person(walks, hoodedHead, 106, 320, scale: .8, flip: true),
  ...person(raisesArms, manHead, 306, 312, scale: .86),
  ...person(commands, hoodedHead, 262, 322, scale: .84, flip: true),
  const PenFigure(stones, x: 174, y: 324, scale: 1.2),
]);

final abrahamCall = scene([
  glow(300, 84, 140, .36),
], [
  const PenFigure(sun, x: 300, y: 78),
  const PenFigure(sunRays,
      x: 300, y: 78, motion: PenMotion(sway: 14, x: 300, y: 78)),
  const PenFigure(mountains, y: 6),
  const PenFigure(farCity, x: 52, y: 238, scale: .5),
  const PenFigure(ground),
  const PenFigure(camel, x: 54, y: 284, scale: .92),
  sketch(const [
    PenStroke(
      'M34 232C30 214 44 208 56 212C70 206 82 216 78 232Z',
      width: 1.1,
      accent: true,
      paper: true,
      tint: .16,
    ),
    PenStroke('M46 210L48 232M64 210L62 232', width: .9, accent: true),
  ]),
  const PenFigure(donkey, x: 152, y: 308, scale: 1.05),
  const PenFigure(womanRiding, x: 147, y: 308, scale: 1.05),
  ...person(leans, elderHead, 246, 312, scale: 1.36, nod: -8),
  const PenFigure(sheep, x: 306, y: 318, scale: 1.05),
  const PenFigure(sheepGrazing, x: 334, y: 326, scale: .95),
  const PenFigure(sheepLying, x: 204, y: 330, scale: .8),
]);

final abrahamStars = scene([
  glow(196, 80, 170, .3),
], [
  sketch(const [
    PenStroke(
      'M30 40L38 40M34 36L34 44M92 70L100 70M96 66L96 74M150 32L158 32M154 28'
      'L154 36M214 60L224 60M219 55L219 65M276 30L284 30M280 26L280 34M330 66'
      'L338 66M334 62L334 70M60 118L68 118M64 114L64 122M178 104L186 104M182 100'
      'L182 108M250 112L258 112M254 108L254 116M318 128L326 128M322 124L322 132'
      'M20 160L28 160M24 156L24 164M128 146L136 146M132 142L132 150',
      width: 1,
      accent: true,
    ),
  ], motion: twinkle),
  sketch(const [
    PenStroke(
      'O54 60 1.4O120 40 1.2O74 90 1.2O186 24 1.3O246 40 1.4O306 52 1.2O350 34'
      ' 1.2O140 84 1.4O210 90 1.2O288 80 1.4O346 104 1.3O100 128 1.2O160 124 1.4'
      'O222 134 1.2O288 146 1.3O40 138 1.2O20 96 1.3O116 100 1.1O236 80 1.1O310'
      ' 98 1.1O200 154 1.2O350 154 1.2',
      solid: true,
      alpha: .8,
    ),
  ], motion: twinkle2),
  const PenFigure(starsA, y: -8, motion: twinkle2),
  const PenFigure(hills, y: 24),
  const PenFigure(ground),
  const PenFigure(tent, x: 276, y: 306, scale: 1.05),
  ...person(stands, womanHead, 278, 306, scale: .8, flip: true),
  ...person(commands, elderHead, 124, 314, scale: 1.6, nod: -30),
  const PenFigure(sheepLying, x: 50, y: 326, scale: 1.05),
]);

final abrahamGuests = scene([
  glow(142, 180, 140, .34),
], [
  const PenFigure(hills, y: 10),
  const PenFigure(tent, x: 300, y: 300, scale: .92),
  ...person(stands, womanHead, 302, 300, scale: .74, flip: true),
  const PenFigure(ground, y: -2),
  const PenFigure(tree, x: 60, y: 304, scale: 2),
  PenFigure(leaves, x: 60, y: 304, scale: 2, motion: sways(60, 304, .7)),
  ...person(leans, angelHead, 88, 310, scale: 1.2),
  ...person(leans, angelHead, 130, 306, scale: 1.24, nod: 6),
  ...person(reaches, angelHead, 172, 312, scale: 1.28, nod: 10),
  ...person(bows, elderHead, 286, 326, scale: 1.2, flip: true),
]);

final sodomBurns = scene([
  glow(96, 150, 170, .5, turns: 6),
], [
  const PenFigure(clouds, y: -14, motion: PenMotion(dx: 6)),
  sketch(const [
    PenStroke(
      'M40 66L28 96M86 60L72 100M130 70L118 104M176 62L166 92M60 110L50 134M106'
      ' 108L96 138M150 104L142 128',
      width: 1.3,
      accent: true,
    ),
  ], motion: const PenMotion.fall(-14, 46, turns: 6)),
  PenFigure(blaze, x: 46, y: 224, scale: 1.7, motion: flickers(46, 224)),
  PenFigure(blaze, x: 104, y: 220, scale: 2, motion: flickers(104, 220)),
  PenFigure(blaze, x: 158, y: 226, scale: 1.5, motion: flickers(158, 226)),
  const PenFigure(farCity, x: 98, y: 246, scale: 1.05),
  const PenFigure(smoke,
      x: 60, y: 150, scale: 1.2, motion: PenMotion(turns: 2, dx: 4, fade: .4)),
  const PenFigure(smoke,
      x: 134,
      y: 144,
      scale: 1.3,
      motion: PenMotion(turns: 2, phase: .4, dx: 4, fade: .4)),
  const PenFigure(mountains, x: 190, y: 14, scale: .98),
  const PenFigure(ground),
  sketch(const [
    PenStroke(
      'M112 304C110 280 116 262 118 244C116 232 124 222 132 224C142 224 146 234'
      ' 143 244C146 262 152 284 152 304Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke.hatch('M114 302L120 246L132 228L130 302Z', 2.6, -48),
    PenStroke('M128 250L132 270L128 290M140 256L142 280', width: .9, alpha: .6),
  ]),
  ...person(walks, elderHead, 220, 314, scale: 1.24),
  ...person(walks, womanHead, 276, 310, scale: 1.1),
  ...person(walks, womanHead, 322, 316, scale: 1.14),
]);

final abrahamIsaac = scene([
  glow(262, 90, 140, .44),
], [
  const PenFigure(mountains, y: -4),
  const PenFigure(shine, x: 270, y: 84, scale: 1.6, motion: pulse),
  ...flyingAngel(270, 96, scale: .98),
  const PenFigure(ground),
  const PenFigure(altar, x: 196, y: 308, scale: 1.4),
  ...person(kneels, childHead, 200, 258, scale: .84, flip: true),
  ...person(reaches, elderHead, 92, 314, scale: 1.56, nod: -22),
  const PenFigure(lamb, x: 302, y: 318, scale: 1.24, flip: true),
  sketch(const [
    PenStroke('M269 262C258 252 252 262 260 268C266 270 268 262 264 260',
        width: 1.2, accent: true),
  ]),
  const PenFigure(thorns, x: 318, y: 324, scale: .86),
  const PenFigure(grass, x: 30, y: 322),
]);

final rebekahWell = scene([
  glow(70, 80, 120, .32),
], [
  const PenFigure(sun, x: 70, y: 72),
  const PenFigure(sunRays,
      x: 70, y: 72, motion: PenMotion(sway: 14, x: 70, y: 72)),
  const PenFigure(palm, x: 334, y: 262, scale: 1.1),
  PenFigure(palmLeaves,
      x: 334, y: 262, scale: 1.1, motion: sways(345, 160, 2)),
  const PenFigure(hills, y: 6),
  const PenFigure(ground),
  const PenFigure(camel, x: 268, y: 288, scale: 1.12, flip: true),
  const PenFigure(camel, x: 322, y: 300, scale: 1.2, flip: true),
  const PenFigure(well, x: 126, y: 306, scale: 1.3),
  ...person(reaches, womanHead, 58, 314, scale: 1.4, nod: 10),
  const PenFigure(jar, x: 146, y: 230, scale: .9, turn: 70),
  sketch(const [
    PenStroke('M176 232C186 240 188 262 188 286M172 236C180 246 182 264 182 286',
        width: 1, accent: true, alpha: .7),
    PenStroke('M160 306L156 290L216 290L212 306Z', width: 1.3, paper: true),
    PenStroke('M160 293L212 293', width: 1, accent: true),
  ]),
  ...person(kneels, elderHead, 224, 324, scale: 1.05, flip: true),
]);

final jacobBlessing = scene([
  glow(196, 170, 130, .32),
], [
  const PenFigure(room),
  const PenFigure(archWindow, x: 300, y: 156, scale: 1.1),
  sketch(const [
    PenStroke('M20 58L104 58', width: 1.6),
    PenStroke(
      'M26 58C30 120 24 220 30 300L86 300C80 220 88 120 82 58Z',
      width: 1.2,
      accent: true,
      paper: true,
      tint: .1,
    ),
    PenStroke('M42 60C44 130 40 220 44 298M62 60C64 130 60 220 64 298',
        width: .9, accent: true, alpha: .6),
  ]),
  ...person(stands, womanHead, 82, 304, scale: 1.3),
  const PenFigure(floor),
  const PenFigure(bed, x: 258, y: 306, scale: 1.4),
  ...person(sitsUpright, elderHead, 262, 312, scale: 1.4, flip: true, nod: 14),
  ...person(kneels, childHead, 172, 318, scale: 1.36, nod: 8),
  sketch(const [
    PenStroke(
      'M240 238C226 220 210 208 194 208C184 208 178 202 186 198C206 192 228 202'
      ' 248 224Z',
      width: 1.1,
      paper: true,
    ),
  ]),
  const PenFigure(bread, x: 130, y: 324),
  const PenFigure(cup, x: 110, y: 326),
]);

final jacobLadder = scene([
  glow(240, 40, 180, .56),
], [
  const PenFigure(starsA, motion: twinkle),
  sketch(const [
    PenStroke(
      'M150 -4C160 8 180 10 190 2C202 16 226 16 238 4C250 16 276 16 288 2C300 12'
      ' 320 10 332 -4',
      width: 1.2,
      accent: true,
      tint: .16,
    ),
  ]),
  const PenFigure(shine, x: 240, y: 14, scale: 1.7, motion: pulse),
  const PenFigure(hills, y: 24),
  sketch(const [
    PenStroke('M118 306L222 10M192 306L262 10', width: 1.6, accent: true),
    PenStroke(
      'M126 284L196 286M135 258L203 260M144 232L209 233M153 206L215 208M162 180'
      'L221 181M171 154L227 156M180 130L233 131M188 106L239 108M196 84L244 85'
      'M204 62L249 63M211 42L254 43',
      width: 1.2,
      accent: true,
    ),
  ]),
  ...flyingAngel(178, 186, scale: .58),
  ...flyingAngel(216, 106, scale: .44),
  ...flyingAngel(238, 48, scale: .3),
  const PenFigure(ground),
  const PenFigure(seatStone, x: 58, y: 316, scale: .9),
  ...person(lies, manHead, 116, 318, scale: 1.4),
  const PenFigure(bush, x: 316, y: 312, scale: .7),
  const PenFigure(sheepLying, x: 268, y: 326),
]);

final jacobWrestles = scene([
  glow(180, 190, 160, .5),
], [
  const PenFigure(starsB, motion: twinkle),
  const PenFigure(mountains, y: 0),
  const PenFigure(risingSun, x: 180, y: 246, scale: 1.5),
  const PenFigure(risingRays, x: 180, y: 246, scale: 1.5, motion: pulse),
  sketch(const [
    PenStroke(
      'M-10 250C80 244 260 252 370 246L370 290L-10 290Z',
      width: 1.2,
      paper: true,
    ),
    PenStroke(
      'M20 262C50 258 80 266 112 262M240 260C270 256 300 264 340 260M30 280C60'
      ' 276 84 284 110 280M260 278C290 274 310 282 336 278',
      width: .9,
      alpha: .45,
    ),
  ]),
  const PenFigure(ground, y: -10),
  PenFigure(wing,
      x: 214, y: 208, scale: 1.4, motion: sways(214, 208, 3)),
  PenFigure(wing,
      x: 206, y: 206, scale: 1.2, turn: -36, motion: sways(214, 208, 3)),
  const PenFigure(embrace, x: 164, y: 312, scale: 1.6),
  const PenFigure(angelHead, x: 202, y: 192, scale: 1.55, flip: true),
  const PenFigure(manHead, x: 172, y: 174, scale: 1.6, turn: 18),
  const PenFigure(stones, x: 74, y: 324, scale: 1.2),
]);

/// Stripes over the robe of [stands].
const _coat = [
  PenStroke(
    'M-14 -70C-6 -66 4 -66 11 -70M-15 -60L-2 -58M-15 -30C-6 -26 6 -26 15 -30'
    'M-18 -22C-8 -18 8 -18 17 -22M-20 -14C-8 -10 8 -10 18 -14',
    width: 2.2,
    accent: true,
    alpha: .8,
  ),
  PenStroke(
    'M-14 -42L-20 -8L18 -8L12 -42Z',
    width: .8,
    accent: true,
    tint: .18,
    alpha: .4,
  ),
];

final josephCoat = scene([
  glow(150, 160, 130, .34),
], [
  const PenFigure(sun, x: 60, y: 58),
  const PenFigure(sunRays,
      x: 60, y: 58, motion: PenMotion(sway: 14, x: 60, y: 58)),
  const PenFigure(hills),
  const PenFigure(tent, x: 58, y: 300, scale: .9),
  const PenFigure(ground),
  ...person(armless, hoodedHead, 262, 296, scale: .98, flip: true, nod: 16),
  ...person(armless, manHead, 298, 292, scale: 1, flip: true, nod: 14),
  ...person(armless, manHead, 334, 298, scale: 1, flip: true, nod: 18),
  ...person(stands, hoodedHead, 282, 314, scale: 1.06, flip: true, nod: 14),
  ...person(stands, manHead, 322, 318, scale: 1.08, flip: true, nod: 14),
  ...person(reaches, elderHead, 96, 314, scale: 1.4, nod: 4),
  ...person(stands, childHead, 192, 314, scale: 1.3, nod: -12),
  const PenFigure(_coat, x: 192, y: 314, scale: 1.3),
  const PenFigure(sheepLying, x: 40, y: 328, scale: .9),
]);

final josephPit = scene([
  glow(180, 120, 150, .28),
], [
  const PenFigure(thinClouds, motion: PenMotion(dx: 7)),
  const PenFigure(camel, x: 300, y: 124, scale: .96, flip: true),
  const PenFigure(camel, x: 344, y: 126, scale: .9, flip: true),
  const PenFigure(pit),
  ...person(begs, hoodedHead, 58, 146, scale: 1.02, nod: 16),
  ...person(stands, manHead, 24, 144, scale: 1),
  ...person(reaches, manHead, 262, 144, scale: 1, flip: true, nod: 14),
  sketch(const [
    PenStroke('M108 122C134 126 154 150 158 196', width: 1.2),
    PenStroke('O212 98 2.4O216 104 2.4O209 105 2.4', width: 1, accent: true,
        tint: .3),
  ]),
  ...person(raisesArms, childHead, 184, 322, scale: 1.24, nod: -28),
  const PenFigure(_coat, x: 116, y: 326, scale: .7, turn: 84),
]);

final josephPrison = scene([
  glow(76, 104, 120, .4),
], [
  sketch(const [
    PenStroke('M-6 20L366 20', width: 1.1, alpha: .6),
    PenStroke(
      'M20 60L60 60M90 40L130 40M200 52L240 52M286 36L330 36M160 96L200 96M290 92'
      'L332 92M240 130L280 130M16 210L48 210M150 160L184 160M316 170L350 170',
      width: .9,
      alpha: .4,
    ),
    PenStroke.hatch('M210 22L360 22L360 300L330 300L320 120Z', 4.6, -50,
        alpha: .34),
    PenStroke('M46 144L46 86C46 58 108 58 108 86L108 144Z', width: 1.4,
        paper: true, tint: .14),
    PenStroke('M60 66L60 144M77 62L77 144M94 66L94 144M46 104L108 104',
        width: 1.8),
    PenStroke('M80 160L118 300M100 158L190 300', width: .8, accent: true,
        alpha: .4),
  ]),
  const PenFigure(floor),
  ...person(sits, manHead, 236, 318, scale: 1.4, flip: true, nod: -8),
  ...person(sits, hoodedHead, 312, 320, scale: 1.4, flip: true, nod: -4),
  ...person(sitsUpright, manHead, 118, 314, scale: 1.4, nod: 4),
  const PenFigure(jar, x: 40, y: 324, scale: .9),
  sketch(const [
    PenStroke('O274 318 4O284 321 4O294 324 4', width: 1.1),
    PenStroke(
      'M214 190C206 178 214 164 228 166C232 152 256 150 262 162C276 158 286 172'
      ' 278 182C286 194 270 204 258 198C246 208 222 204 214 190Z',
      width: 1,
      accent: true,
      alpha: .7,
    ),
  ]),
  const PenFigure(vine, x: 218, y: 174, scale: .28),
  const PenFigure(cup, x: 266, y: 196, scale: .9),
]);

final josephPharaoh = scene([
  glow(180, 100, 130, .3),
], [
  const PenFigure(palace),
  sketch(const [
    PenStroke(
      'M94 134C82 120 92 102 112 104C120 88 152 86 164 96C180 84 212 86 220 100'
      'C240 94 256 110 248 124C258 140 240 154 222 148C206 160 176 158 166 150'
      'C148 160 122 158 114 148C100 150 90 144 94 134Z',
      width: 1.1,
      accent: true,
      paper: true,
    ),
    PenStroke('O234 166 4O242 178 2.6', width: 1, accent: true),
  ], motion: const PenMotion(turns: 2, dy: 2)),
  const PenFigure(cow, x: 124, y: 146, scale: .5),
  const PenFigure(cow, x: 162, y: 144, scale: .46),
  const PenFigure(wheat, x: 196, y: 144, scale: .72),
  const PenFigure(wheat, x: 220, y: 142, scale: .68),
  const PenFigure(floor),
  const PenFigure(throne, x: 282, y: 306, scale: 1.4, flip: true),
  ...person(sitsUpright, pharaohHead, 282, 306, scale: 1.4, flip: true),
  ...person(commands, manHead, 118, 314, scale: 1.36, nod: -6),
]);

final josephBrothers = scene([
  glow(180, 170, 140, .42),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  ...person(stands, hoodedHead, 84, 304, scale: 1.1, nod: 10),
  ...person(stands, manHead, 280, 304, scale: 1.1, flip: true, nod: 10),
  const PenFigure(embrace, x: 172, y: 314, scale: 1.5),
  const PenFigure(manHead, x: 211, y: 206, scale: 1.45, flip: true, turn: 6),
  const PenFigure(pharaohHead, x: 182, y: 184, scale: 1.45, turn: 14),
  ...person(kneels, manHead, 60, 326, scale: 1.16, nod: 20),
  ...person(kneels, hoodedHead, 304, 328, scale: 1.16, flip: true, nod: 20),
]);
