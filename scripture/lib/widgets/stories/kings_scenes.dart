import '../pen_drawing.dart';
import 'bible_people.dart';
import 'bible_things.dart';
import 'david_scenes.dart' show harp, music;
import 'easter_scenes.dart' show lily;
import 'moses_scenes.dart' show bush, tambourine;
import 'scene_parts.dart';
import 'story_figures.dart';
import 'story_scenery.dart';

// Psalms, wisdom, the kings and the prophets, the exile and the return.

final psalmTree = scene([
  glow(74, 74, 120, .36),
], [
  const PenFigure(sun, x: 74, y: 68),
  const PenFigure(sunRays,
      x: 74, y: 68, motion: PenMotion(sway: 14, x: 74, y: 68)),
  const PenFigure(hills),
  const PenFigure(ground),
  const PenFigure(tree, x: 206, y: 308, scale: 2.3),
  PenFigure(leaves, x: 206, y: 308, scale: 2.3, motion: sways(206, 308, .7)),
  sketch(const [
    PenStroke(
      'O140 156 6O168 128 6O200 100 6O236 122 6O272 146 6O246 170 6O186 168 6',
      width: 1.1,
      accent: true,
      paper: true,
      tint: .3,
    ),
  ], motion: sways(206, 308, .7)),
  ...person(sits, manHead, 128, 316, scale: 1.5, nod: 14),
  const PenFigure(scroll, x: 166, y: 268, scale: .8, turn: -12),
  PenFigure(const [
    PenStroke(
      'M232 350C226 330 250 322 246 310C262 304 300 312 330 302L372 300L372 350Z',
      width: 1.2,
      paper: true,
      tint: .06,
    ),
    PenStroke(
      'M262 318C284 314 304 322 330 314M254 332C284 326 310 336 344 328M290 340'
      'C306 336 322 342 338 338',
      width: .9,
      accent: true,
      alpha: .6,
    ),
  ], motion: const PenMotion(turns: 3, dx: 2)),
  const PenFigure(grass, x: 40, y: 320),
  const PenFigure(grass, x: 84, y: 330),
]);

final psalmHeavens = scene([
  glow(240, 86, 170, .3),
], [
  const PenFigure(moon, x: 262, y: 94, scale: 1.8),
  const PenFigure(starsA, y: 20, motion: twinkle),
  const PenFigure(starsB, y: 40, motion: twinkle2),
  sketch(const [
    PenStroke(
      'M60 30L70 30M65 25L65 35M130 80L142 80M136 74L136 86M186 34L194 34M190'
      ' 30L190 38M88 126L98 126M93 121L93 131M200 150L210 150M205 145L205 155M316'
      ' 160L324 160M320 156L320 164M34 170L42 170M38 166L38 174',
      width: 1.1,
      accent: true,
    ),
    PenStroke(
      'O110 40 1.6O160 56 1.3O44 78 1.5O80 96 1.2O126 146 1.5O170 116 1.3O226 24'
      ' 1.4O330 50 1.5O346 110 1.3O160 176 1.3O76 160 1.2O286 170 1.4O250 188 1.2'
      'O20 120 1.3',
      solid: true,
      alpha: .8,
    ),
  ], motion: twinkle),
  const PenFigure(hills, y: 30),
  const PenFigure(ground),
  ...person(boy, childHead, 150, 316, scale: 1.24, nod: -36),
  ...person(stands, manHead, 104, 314, scale: 1.36, nod: -30),
  const PenFigure(sheepLying, x: 236, y: 322),
  const PenFigure(sheepLying, x: 284, y: 328, scale: .9, flip: true),
  const PenFigure(sheep, x: 324, y: 314, scale: .9),
]);

final psalmShepherd = scene([
  glow(96, 90, 140, .4),
], [
  const PenFigure(sun, x: 92, y: 74),
  const PenFigure(sunRays,
      x: 92, y: 74, motion: PenMotion(sway: 14, x: 92, y: 74)),
  const PenFigure(mountains, y: -20),
  const PenFigure(lake, y: -6),
  const PenFigure(ground, y: -22),
  const PenFigure(tree, x: 322, y: 292, scale: 1.4),
  PenFigure(leaves, x: 322, y: 292, scale: 1.4, motion: sways(322, 292)),
  const PenFigure(shepherd, x: 216, y: 306, scale: 1.6),
  const PenFigure(sheep, x: 140, y: 300, scale: 1.3),
  const PenFigure(sheepGrazing, x: 84, y: 308, scale: 1.3),
  const PenFigure(sheep, x: 36, y: 298, scale: 1.1),
  const PenFigure(sheepLying, x: 128, y: 330, scale: 1.3),
  const PenFigure(sheepLying, x: 276, y: 328, scale: 1.2, flip: true),
  const PenFigure(lily, x: 60, y: 334, scale: .8),
  const PenFigure(grass, x: 178, y: 332),
]);

final psalmDeer = scene([
  glow(110, 110, 150, .36),
], [
  const PenFigure(thinClouds, motion: PenMotion(dx: 7)),
  const PenFigure(mountains, y: -10),
  const PenFigure(tree, x: 48, y: 282, scale: 1.5),
  PenFigure(leaves, x: 48, y: 282, scale: 1.5, motion: sways(48, 282)),
  const PenFigure(ground, y: -10),
  const PenFigure(deer, x: 160, y: 306, scale: 1.8),
  PenFigure(const [
    PenStroke(
      'M206 350C214 330 236 318 244 300C262 292 290 296 314 284C336 278 354 280'
      ' 372 274L372 350Z',
      width: 1.3,
      paper: true,
      tint: .08,
    ),
    PenStroke(
      'M252 306C276 300 300 306 330 294M240 322C270 314 300 324 344 312M232 338'
      'C264 330 300 340 346 330',
      width: 1,
      accent: true,
      alpha: .6,
    ),
  ], motion: const PenMotion(turns: 3, dx: 2)),
  sketch(const [
    PenStroke('M234 300C242 296 258 296 264 300M228 306C240 300 262 300 270 306',
        width: .9, accent: true),
  ], motion: pulse),
  const PenFigure(bush, x: 330, y: 280, scale: .6),
  const PenFigure(grass, x: 92, y: 322),
  const PenFigure(grass, x: 190, y: 326),
]);

final psalmWings = scene([
  glow(180, 170, 170, .46),
], [
  const PenFigure(clouds, y: -30, motion: PenMotion(dx: 6)),
  const PenFigure(rain, y: -30, motion: PenMotion.fall(-20, 70, turns: 9)),
  const PenFigure(rain,
      y: -10, x: 14, motion: PenMotion.fall(-20, 70, turns: 9, phase: .5)),
  PenFigure(wing,
      x: 188, y: 206, scale: 2.5, turn: 14, motion: sways(188, 206, 1.4)),
  PenFigure(wing,
      x: 172,
      y: 206,
      scale: 2.5,
      flip: true,
      turn: -14,
      motion: sways(172, 206, -1.4)),
  const PenFigure(hills, y: 30),
  const PenFigure(ground),
  ...person(kneels, manHead, 146, 316, scale: 1.4, nod: 4),
  ...person(sits, womanHead, 224, 320, scale: 1.3, flip: true, nod: 6),
  ...person(sits, childHead, 190, 326, scale: .9),
]);

final psalmMountains = scene([
  glow(214, 130, 160, .5),
], [
  const PenFigure(birds,
      x: 60, y: 60, motion: PenMotion(turns: 2, dx: 9, dy: 4)),
  const PenFigure(risingSun, x: 220, y: 190, scale: 1.5),
  const PenFigure(risingRays, x: 220, y: 190, scale: 1.5, motion: pulse),
  sketch(const [
    PenStroke(
      'M-10 262L44 170L78 214L132 118L176 196L206 160L262 226L306 146L372 250'
      'L372 300L-10 300Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke('M132 118L140 170L122 220M44 170L52 214M306 146L312 194L300 226'
        'M206 160L212 200', width: 1, alpha: .6),
    PenStroke('M120 140L128 146L134 138L144 148M294 168L302 172L308 166L318 172'
        'M36 184L44 188L52 182', width: 1, alpha: .8),
    PenStroke.hatch('M136 124L174 196L160 236L128 220L142 170Z', 3.8, -56),
    PenStroke.hatch('M308 150L366 246L330 262L304 226L314 194Z', 3.8, -56),
    PenStroke.hatch('M48 174L76 214L66 246L52 216Z', 3.8, -56),
  ]),
  const PenFigure(ground),
  sketch(const [
    PenStroke(
      'M196 350C190 326 220 314 208 296C200 280 226 268 220 252M250 350C236 326'
      ' 262 314 244 296C232 282 246 268 232 252',
      width: 1.1,
      alpha: .7,
    ),
  ]),
  ...person(leans, hoodedHead, 126, 316, scale: 1.6, nod: -22),
]);

final psalmKnown = scene([
  glow(186, 218, 130, .6),
], [
  const PenFigure(starsA, motion: twinkle),
  const PenFigure(starsB, motion: twinkle2),
  const PenFigure(moon, x: 60, y: 66),
  const PenFigure(hills, y: 24),
  const PenFigure(ground, y: 6),
  const PenFigure(shine, x: 184, y: 222, scale: 1.6, motion: pulse),
  ...person(stands, womanHead, 172, 324, scale: 2.2, nod: 26),
  sketch(const [
    PenStroke(
      'M178 230C166 226 164 206 178 202C190 198 204 208 202 220C200 232 188 236'
      ' 178 230Z',
      width: 1.1,
      accent: true,
      paper: true,
      tint: .3,
    ),
    PenStroke(
      'M182 212C179 206 184 202 189 204C194 206 193 213 188 214C196 216 198 225 191'
      ' 229C184 232 176 228 177 221C178 217 180 215 184 214M190 219C187 219 185 221'
      ' 186 224',
      width: 1,
    ),
  ]),
  const PenFigure(lily, x: 60, y: 320, scale: 1.1),
  const PenFigure(lily, x: 306, y: 322, scale: 1.1, flip: true),
]);

final psalmPraise = scene([
  glow(180, 150, 160, .44),
], [
  const PenFigure(risingSun, x: 180, y: 230, scale: 1.6),
  const PenFigure(risingRays, x: 180, y: 230, scale: 1.6, motion: pulse),
  const PenFigure(hills),
  const PenFigure(ground),
  const PenFigure(music,
      x: 120, y: 110, scale: 1.3, motion: PenMotion(turns: 3, dy: 6)),
  const PenFigure(music,
      x: 214, y: 90, scale: 1.3, motion: PenMotion(turns: 3, phase: .5, dy: 6)),
  ...person(armless, hoodedHead, 46, 308, scale: 1.24, nod: -20),
  PenFigure(hornBlown,
      x: 61, y: 208, scale: 1.3, turn: -26, motion: sways(61, 208, 2)),
  sketch(const [
    PenStroke('M44 220C50 212 62 206 72 206L74 214C66 216 56 222 50 232Z',
        width: 1.2, paper: true),
  ]),
  ...person(sits, kingHead, 122, 322, scale: 1.4, nod: -8),
  const PenFigure(harp, x: 160, y: 274, scale: 1.05),
  ...person(commands, womanHead, 218, 312, scale: 1.26, nod: -14),
  PenFigure(tambourine,
      x: 272, y: 192, scale: 1.2, motion: sways(272, 192, 5)),
  ...person(raisesArms, manHead, 306, 314, scale: 1.2, nod: -20),
  ...person(boy, childHead, 268, 324, scale: .9, nod: -20),
]);

final solomonJudges = scene([
  glow(120, 130, 140, .34),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  sketch(const [
    PenStroke('M36 298L36 286L132 286L132 298Z', width: 1.2, paper: true),
  ]),
  const PenFigure(throne, x: 82, y: 288, scale: 1.4),
  ...person(sitsUpright, kingHead, 82, 288, scale: 1.4),
  ...person(guard, soldierHead, 164, 296, scale: .96),
  ...person(begs, womanHead, 244, 324, scale: 1.24, flip: true, nod: -14),
  ...person(armless, womanHead, 316, 310, scale: 1.3, flip: true),
  sketch(const [
    PenStroke(
      'M296 236C286 232 284 222 292 218C304 214 322 218 328 226C330 236 318 242'
      ' 296 236Z',
      width: 1.2,
      paper: true,
    ),
    PenStroke('O292 226 6', width: 1.1, paper: true),
    PenStroke('M289 226L290 227M294 226L295 227M300 220C304 226 304 232 300 237'
        'M310 219C314 226 314 232 310 238', width: .8),
    PenStroke('M328 212C338 222 334 236 318 240L304 242L304 235L318 232', width: 1.2,
        paper: true),
  ]),
]);

final solomonTemple = scene([
  glow(180, 90, 170, .46),
], [
  const PenFigure(shine, x: 180, y: 96, scale: 2.2, motion: pulse),
  PenFigure(const [
    PenStroke(
      'M60 60C62 40 88 36 98 48C110 30 142 30 152 46C168 28 202 30 212 46C226 30'
      ' 256 32 264 48C280 38 302 44 300 62C314 74 300 90 284 86C270 98 246 96 238'
      ' 86C222 98 198 96 190 86C176 98 152 96 144 86C130 98 106 96 98 84C80 92 56'
      ' 80 60 60Z',
      width: 1.1,
      accent: true,
      paper: true,
      tint: .1,
    ),
  ], motion: const PenMotion(turns: 2, dx: 5)),
  const PenFigure(temple, x: 180, y: 278, scale: 1.02),
  const PenFigure(ground, y: -20),
  const PenFigure(altar, x: 180, y: 314, scale: .86),
  PenFigure(blaze, x: 180, y: 280, scale: .7, motion: flickers(180, 280)),
  ...person(raisesArms, kingHead, 92, 318, scale: 1.2, nod: -16),
  ...person(kneels, priestHead, 266, 318, scale: 1.1, flip: true),
  ...person(kneels, womanHead, 322, 326, scale: 1.1, flip: true),
  const PenFigure(fromBehind, x: 30, y: 336, scale: .7),
  const PenFigure(fromBehind, x: 136, y: 344, scale: .6),
  const PenFigure(fromBehind, x: 224, y: 344, scale: .6),
]);

final wisdomTeacher = scene([
  glow(180, 180, 120, .44, turns: 5),
], [
  const PenFigure(room),
  const PenFigure(archWindow, x: 80, y: 160, scale: 1.2),
  const PenFigure(starsB, x: -30, y: 30, scale: .3),
  sketch(const [
    PenStroke('M250 120L330 120M250 126L330 126M250 160L330 160M250 166L330 166',
        width: 1.2),
    PenStroke(
      'M256 120L256 100L264 100L264 120ZM266 120L266 96L276 96L276 120ZM280 120'
      'L286 100L294 102L288 120ZM300 120C296 112 298 106 306 106C314 106 316 112'
      ' 312 120ZM258 160L258 148L300 148L300 160ZM306 160L306 138L314 138L314'
      ' 160Z',
      width: 1.1,
      paper: true,
      tint: .1,
    ),
  ]),
  const PenFigure(floor),
  const PenFigure(seatStone, x: 230, y: 312, scale: 1.4, flip: true),
  ...person(sitsUpright, elderHead, 230, 312, scale: 1.44, flip: true, nod: 8),
  const PenFigure(scroll, x: 172, y: 240, scale: 1.1, turn: 8),
  ...person(sits, childHead, 72, 318, scale: 1.24, nod: -14),
  ...person(sits, childHead, 122, 326, scale: 1.1, nod: -18),
  PenFigure(lantern, x: 176, y: 34, scale: 1.4, motion: sways(176, 34, 3)),
]);

final jobInAshes = scene([
  glow(120, 200, 110, .2),
], [
  const PenFigure(clouds, y: -20, motion: PenMotion(dx: 6)),
  sketch(const [
    PenStroke(
      'M214 262L216 190L226 186L224 214L244 210L246 180L254 176M280 262L282 170'
      'L290 172L292 200L330 194L334 262',
      width: 1.3,
    ),
    PenStroke('M206 262L342 262M228 230L240 262M300 214L316 262M262 262L270 236',
        width: 1.2, alpha: .8),
    PenStroke.hatch('M216 216L244 212L246 260L216 260Z', 3.6, -50),
  ]),
  const PenFigure(smoke,
      x: 262, y: 180, motion: PenMotion(turns: 2, dx: 4, fade: .4)),
  const PenFigure(ground),
  sketch(const [
    PenStroke('M60 320C70 300 96 296 116 302C140 292 172 302 184 320Z',
        width: 1.2, paper: true),
    PenStroke.hatch('M66 318L90 304L160 302L180 318Z', 3, -20),
  ]),
  ...person(sits, elderHead, 118, 308, scale: 1.6, nod: 32),
  ...person(sits, hoodedHead, 226, 322, scale: 1.24, flip: true),
  ...person(sits, manHead, 278, 320, scale: 1.24, flip: true, nod: 4),
  ...person(sits, hoodedHead, 328, 326, scale: 1.24, flip: true, nod: 8),
  const PenFigure(jar, x: 40, y: 326, scale: .9, turn: 78),
]);

final jobWhirlwind = scene([
  glow(224, 120, 170, .5),
], [
  PenFigure(const [
    PenStroke(
      'M130 30C180 4 300 6 340 36C360 60 300 78 240 76C190 76 150 62 156 48C170 34'
      ' 280 34 310 52C322 70 270 92 226 92C190 92 168 80 176 72M172 92C190 108'
      ' 270 110 298 92M190 116C206 128 260 130 280 114M202 138C216 148 250 150'
      ' 264 138M212 160C222 168 244 168 252 160M220 182C226 188 238 188 242 182',
      width: 1.5,
    ),
    PenStroke(
      'M120 60C110 44 130 24 160 18M350 60C356 76 330 92 306 98M150 100C160 112'
      ' 176 118 190 120M304 122C292 136 280 142 268 146',
      width: 1,
      accent: true,
      alpha: .8,
    ),
  ], motion: const PenMotion(turns: 4, dx: 7)),
  const PenFigure(shine, x: 236, y: 90, scale: 2.2, motion: twinkle2),
  const PenFigure(starsA, x: -60, motion: twinkle),
  const PenFigure(hills, y: 14),
  const PenFigure(ground),
  ...person(begs, elderHead, 96, 318, scale: 1.6, nod: -24),
  sketch(const [
    PenStroke('M260 304C250 288 262 274 256 260M276 304C284 290 272 276 280 262'
        'M300 306C294 294 304 284 300 274', width: 1, alpha: .5),
  ], motion: const PenMotion(turns: 5, dx: 4)),
]);

final kingdomDivided = scene([
  glow(180, 100, 120, .24),
], [
  const PenFigure(clouds, y: -24, motion: PenMotion(dx: 6)),
  const PenFigure(farCity, x: 66, y: 238, scale: .7),
  const PenFigure(farCity, x: 296, y: 236, scale: .7),
  const PenFigure(ground),
  sketch(const [
    PenStroke(
      'M184 298L174 310L192 320L172 334L188 350L212 350L198 334L214 320L194 310Z',
      width: 1.5,
      paper: true,
    ),
    PenStroke.hatch('M184 300L178 310L198 320L178 334L192 348L206 348L194 334'
        'L208 320L190 310Z', 2.2, -40, alpha: .8),
  ]),
  ...person(commands, kingHead, 106, 314, scale: 1.5, flip: true, nod: -4),
  ...person(commands, kingHead, 262, 314, scale: 1.5, nod: -4),
  const PenFigure(fromBehind, x: 36, y: 330, scale: .56),
  const PenFigure(fromBehind, x: 62, y: 336, scale: .6),
  const PenFigure(fromBehind, x: 310, y: 336, scale: .6),
  const PenFigure(fromBehind, x: 336, y: 330, scale: .56),
]);

final elijahRavens = scene([
  glow(270, 90, 130, .34),
], [
  const PenFigure(sun, x: 280, y: 66),
  const PenFigure(sunRays,
      x: 280, y: 66, motion: PenMotion(sway: 14, x: 280, y: 66)),
  const PenFigure(mountains, y: -6),
  const PenFigure(rocks, x: -20, y: 302, scale: 1.3),
  const PenFigure(ground),
  ...person(sits, hoodedHead, 146, 314, scale: 1.6, nod: -18),
  const PenFigure(raven,
      x: 226,
      y: 176,
      scale: 1.3,
      flip: true,
      motion: PenMotion(turns: 3, dx: 8, dy: 7)),
  const PenFigure(raven,
      x: 292,
      y: 142,
      flip: true,
      motion: PenMotion(turns: 3, phase: .4, dx: 9, dy: 6)),
  const PenFigure(bread, x: 100, y: 326, scale: 1.1),
  PenFigure(const [
    PenStroke(
      'M200 350C214 332 240 330 246 314C262 304 300 310 326 300L372 298L372 350Z',
      width: 1.2,
      paper: true,
      tint: .07,
    ),
    PenStroke(
      'M256 318C280 312 304 320 336 310M240 334C274 326 306 336 346 326',
      width: 1,
      accent: true,
      alpha: .6,
    ),
  ], motion: const PenMotion(turns: 3, dx: 2)),
]);

final elijahCarmel = scene([
  glow(212, 130, 160, .56, turns: 6),
], [
  const PenFigure(clouds, y: -24, motion: PenMotion(dx: 6)),
  PenFigure(const [
    PenStroke(
      'M196 40C186 80 206 110 190 150C184 180 176 206 172 240L254 240C250 206 240'
      ' 180 236 150C222 112 244 80 230 40Z',
      width: 1.2,
      accent: true,
      paper: true,
      tint: .22,
    ),
    PenStroke(
      'M206 60C200 100 216 130 204 170C200 196 198 216 200 236M220 60C230 100 214'
      ' 130 224 170C230 196 226 216 224 236',
      width: 1,
      accent: true,
    ),
  ], motion: const PenMotion(turns: 7, dx: 2.4)),
  PenFigure(blaze, x: 212, y: 256, scale: 1.7, motion: flickers(212, 256)),
  const PenFigure(ground),
  const PenFigure(altar, x: 212, y: 310, scale: 1.5),
  sketch(const [
    PenStroke('M144 320C170 312 256 312 282 320C262 330 164 330 144 320Z',
        width: 1.1, accent: true, tint: .14),
  ]),
  ...person(raisesArms, elderHead, 92, 312, scale: 1.5, nod: -20),
  ...person(bows, manHead, 318, 316, scale: .9, flip: true),
  ...person(bows, hoodedHead, 330, 336, scale: 1, flip: true),
  const PenFigure(jar, x: 136, y: 336, scale: .9),
  const PenFigure(jar, x: 32, y: 332),
]);

final elijahHoreb = scene([
  glow(260, 160, 130, .44),
], [
  sketch(const [
    PenStroke(
      'M-10 -10L370 -10L370 60L330 54L300 90L306 140L326 190L330 250L350 310L370'
      ' 316L370 350L-10 350Z',
      width: 1.2,
      paper: true,
    ),
    PenStroke.hatch('M0 0L360 0L360 50L326 50L292 88L240 60L170 58L110 96L70 160'
        'L56 240L54 306L0 310Z', 4.4, -50, alpha: .46),
    PenStroke(
      'M54 308C50 220 66 130 124 92C180 56 262 62 296 96C310 130 330 200 336 306Z',
      width: 1.6,
      paper: true,
    ),
    PenStroke('M20 100L34 120L26 144M12 210L30 224L20 246M90 30L104 46L96 62'
        'M210 14L222 32L212 46', width: 1, alpha: .7),
  ]),
  const PenFigure(mountains, x: 150, y: 60, scale: .5),
  sketch(const [
    PenStroke(
      'M150 160C180 150 200 170 230 158C252 150 270 164 292 156M170 184C196 176'
      ' 214 192 240 182',
      width: 1,
      accent: true,
      alpha: .8,
    ),
  ], motion: const PenMotion(turns: 2, dx: 12, fade: .5)),
  const PenFigure(ground),
  ...person(armless, elderHead, 130, 314, scale: 1.7, nod: 12),
  sketch(const [
    PenStroke(
      'M118 190C128 176 144 172 156 176L160 186C148 188 138 200 134 216Z',
      width: 1.2,
      paper: true,
    ),
    PenStroke.hatch('M122 190L142 178L156 178L146 188L134 208Z', 2.4, -48),
  ]),
  const PenFigure(stones, x: 240, y: 326),
]);

final elijahChariot = scene([
  glow(210, 110, 170, .56, turns: 5),
], [
  PenFigure(const [
    PenStroke(
      'M20 60C50 30 70 70 104 44C130 24 150 60 180 40M30 190C64 170 80 206 116 186'
      'M10 120C30 104 44 130 64 116',
      width: 1.2,
      accent: true,
      alpha: .7,
    ),
  ], motion: const PenMotion(turns: 3, dx: 10)),
  PenFigure(blaze, x: 110, y: 176, scale: 1.3, turn: -70,
      motion: flickers(110, 176)),
  PenFigure(blaze, x: 238, y: 130, scale: 1.1, turn: -70,
      motion: flickers(238, 130)),
  const PenFigure(horse, x: 272, y: 156, scale: 1.02, turn: -16),
  const PenFigure(horse, x: 252, y: 178, scale: 1.1, turn: -16),
  ...person(raisesArms, elderHead, 148, 178, scale: .98, nod: -20),
  sketch(const [
    PenStroke(
      'M112 142C108 160 112 178 124 188L186 172C184 156 180 146 174 138C156 150'
      ' 132 152 112 142Z',
      width: 1.3,
      accent: true,
      paper: true,
      tint: .24,
    ),
    PenStroke('M184 164L232 142', width: 1.6),
    PenStroke('O142 190 17', width: 1.4, paper: true),
    PenStroke('M142 173L142 207M125 190L159 190M130 178L154 202M154 178L130 202',
        width: 1),
  ]),
  const PenFigure(lake, y: 12),
  const PenFigure(ground, y: 4),
  ...person(commands, manHead, 110, 318, scale: 1.24, nod: -30),
  PenFigure(const [
    PenStroke(
      'M0 0C14 -10 26 2 40 -6C44 6 36 14 40 26C28 32 16 22 2 28C-4 18 4 10 0 0Z',
      width: 1.2,
      accent: true,
      paper: true,
      tint: .16,
    ),
  ], x: 176, y: 218, motion: const PenMotion(turns: 3, sway: 8, x: 196, y: 230)),
]);

final naamanJordan = scene([
  glow(186, 120, 140, .34),
], [
  const PenFigure(thinClouds, motion: PenMotion(dx: 7)),
  const PenFigure(hills, y: -30),
  const PenFigure(palm, x: 48, y: 236, scale: .8),
  PenFigure(palmLeaves, x: 48, y: 236, scale: .8, motion: sways(56, 162, 2)),
  const PenFigure(horse, x: 304, y: 236, scale: .7, flip: true),
  sketch(const [
    PenStroke(
      'M-10 236C60 228 120 244 180 236C240 230 300 244 370 234L370 350L-10 350Z',
      width: 1.3,
      paper: true,
    ),
  ]),
  ...person(raisesArms, manHead, 184, 330, scale: 1.7, nod: -20),
  PenFigure(const [
    PenStroke(
      'M-10 274C60 264 120 280 180 270C240 264 300 280 370 268L370 350L-10 350Z',
      width: 1.2,
      paper: true,
      tint: .05,
    ),
    PenStroke(
      'M140 278C160 286 210 286 230 278M128 286C160 298 212 298 244 286M110 294'
      'C150 312 226 312 262 294',
      width: 1.1,
      accent: true,
      alpha: .7,
    ),
    PenStroke(
      'M20 300C44 294 64 302 90 298M280 306C304 300 324 308 346 302M60 328C100'
      ' 322 140 332 180 326M220 332C260 326 290 334 324 330',
      width: .9,
      alpha: .45,
    ),
  ], motion: const PenMotion(turns: 2, dx: 5)),
  ...person(guard, soldierHead, 322, 250, scale: .8, flip: true),
  ...person(leans, elderHead, 92, 246, scale: .76),
  sketch(const [
    PenStroke('M146 254L142 262M222 252L228 260M134 240L128 246M236 238L242 244',
        width: 1, accent: true),
  ], motion: pulse),
]);

final amosJustice = scene([
  glow(90, 120, 120, .3),
], [
  const PenFigure(cityGate, x: 250, y: 276, scale: .9),
  const PenFigure(ground),
  const PenFigure(table, x: 256, y: 312, scale: 1.1),
  ...person(behindEdge, kingHead, 236, 268, scale: 1.1),
  ...person(behindEdge, manHead, 284, 268, scale: 1.1, flip: true),
  const PenFigure(cup, x: 220, y: 264),
  const PenFigure(cup, x: 300, y: 264),
  const PenFigure(bread, x: 260, y: 264, scale: 1.2),
  const PenFigure(table, x: 256, y: 316, scale: 1.1),
  ...person(commands, hoodedHead, 90, 312, scale: 1.56, nod: -4),
  ...person(begs, hoodedHead, 172, 328, scale: .96, nod: -10),
  ...person(sits, childHead, 330, 330, scale: 1, flip: true, nod: 10),
]);

final isaiahCall = scene([
  glow(180, 60, 170, .6),
], [
  const PenFigure(palace),
  const PenFigure(shine, x: 180, y: 60, scale: 2, motion: pulse),
  const PenFigure(heavenlyRays, x: 180, y: 10, motion: twinkle2),
  ...flyingAngel(108, 120, scale: .74),
  ...flyingAngel(240, 146, scale: .96),
  PenFigure(const [
    PenStroke(
      'M0 0C-6 -8 2 -14 4 -22C10 -14 14 -6 8 0Z',
      width: 1.1,
      accent: true,
      tint: .4,
    ),
  ], x: 198, y: 150, scale: 1.2, motion: flickers(198, 150)),
  const PenFigure(floor),
  const PenFigure(smoke,
      x: 300, y: 250, scale: 1.3, motion: PenMotion(turns: 2, dx: 4, fade: .4)),
  const PenFigure(altar, x: 302, y: 312, scale: 1.1),
  PenFigure(blaze, x: 302, y: 268, scale: .7, motion: flickers(302, 268)),
  ...person(kneels, manHead, 136, 318, scale: 1.6, nod: -24),
]);

final peacefulKingdom = scene([
  glow(180, 130, 170, .46),
], [
  const PenFigure(risingSun, x: 180, y: 216, scale: 1.4),
  const PenFigure(risingRays, x: 180, y: 216, scale: 1.4, motion: pulse),
  const PenFigure(hills, y: -4),
  const PenFigure(tree, x: 44, y: 288, scale: 1.6),
  PenFigure(leaves, x: 44, y: 288, scale: 1.6, motion: sways(44, 288)),
  const PenFigure(ground, y: -12),
  const PenFigure(cow, x: 268, y: 296, scale: 1.24, flip: true),
  const PenFigure(lion, x: 210, y: 322, scale: 1.24),
  ...person(boy, childHead, 176, 304, scale: 1, nod: 10),
  const PenFigure(lamb, x: 128, y: 324, scale: 1.24),
  const PenFigure(sheepLying, x: 318, y: 328, scale: 1.1, flip: true),
  const PenFigure(lily, x: 70, y: 332),
  const PenFigure(dove,
      x: 120, y: 90, scale: .8, motion: PenMotion(turns: 2, dx: 9, dy: 6)),
]);

final silentLamb = scene([
  glow(180, 130, 160, .44),
], [
  const PenFigure(clouds, y: -26, motion: PenMotion(dx: 6)),
  sketch(const [
    PenStroke(
      'M168 244L168 128L112 128L112 104L168 104L168 58L192 58L192 104L248 104L248'
      ' 128L192 128L192 244Z',
      width: 1.1,
      accent: true,
      tint: .2,
    ),
  ], motion: const PenMotion(turns: 2, fade: .35)),
  const PenFigure(shine, x: 180, y: 116, scale: 2, motion: pulse),
  const PenFigure(hills, y: 20),
  const PenFigure(ground),
  const PenFigure(lamb, x: 172, y: 312, scale: 2.4),
  const PenFigure(thorns, x: 52, y: 320, scale: 1.1),
  const PenFigure(thorns, x: 318, y: 324, scale: 1, flip: true),
]);

final jeremiahPotter = scene([
  glow(180, 190, 130, .36),
], [
  const PenFigure(room),
  const PenFigure(archWindow, x: 180, y: 140, scale: 1.4),
  sketch(const [
    PenStroke('M24 130L104 130M24 136L104 136', width: 1.2),
    PenStroke('M256 130L336 130M256 136L336 136', width: 1.2),
  ]),
  const PenFigure(jar, x: 44, y: 130, scale: .9),
  const PenFigure(jar, x: 78, y: 130, scale: 1.1),
  const PenFigure(jar, x: 278, y: 130, scale: 1.1),
  const PenFigure(jar, x: 316, y: 130, scale: .8),
  const PenFigure(floor),
  const PenFigure(seatStone, x: 238, y: 312, scale: 1.4, flip: true),
  ...person(sitsUpright, hoodedHead, 238, 312, scale: 1.44, flip: true, nod: 18),
  sketch(const [
    PenStroke('M170 312L172 270L182 270L184 312M140 312C150 306 204 306 214 312',
        width: 1.3, paper: true),
    PenStroke('M136 268C140 260 214 260 218 268C214 276 140 276 136 268Z',
        width: 1.3, paper: true),
  ]),
  PenFigure(jar, x: 177, y: 267, scale: 1.3, motion: sways(177, 267, .8)),
  sketch(const [
    PenStroke('M162 240L156 236M192 240L200 236', width: 1.3, accent: true),
  ]),
  ...person(stands, hoodedHead, 84, 314, scale: 1.44, nod: 14),
]);

final jerusalemFalls = scene([
  glow(150, 130, 180, .56, turns: 6),
], [
  const PenFigure(clouds, y: -30, motion: PenMotion(dx: 6)),
  PenFigure(blaze, x: 74, y: 210, scale: 2, motion: flickers(74, 210)),
  PenFigure(blaze, x: 208, y: 214, scale: 2.2, motion: flickers(208, 214)),
  const PenFigure(temple, x: 142, y: 252, scale: .84),
  PenFigure(blaze, x: 106, y: 154, scale: 1.1, motion: flickers(106, 154)),
  PenFigure(blaze, x: 180, y: 118, scale: 1.2, motion: flickers(180, 118)),
  PenFigure(blaze, x: 142, y: 236, scale: 1, motion: flickers(142, 236)),
  sketch(const [
    PenStroke('M94 116L104 140L92 158L108 180M196 170L186 190L200 208L190 226',
        width: 1.7),
  ]),
  const PenFigure(smoke,
      x: 60, y: 110, scale: 1.4, motion: PenMotion(turns: 2, dx: 5, fade: .4)),
  const PenFigure(smoke,
      x: 236, y: 110, scale: 1.4, motion: PenMotion(turns: 2, dx: 5, fade: .4)),
  const PenFigure(ground, y: -28),
  ...person(walks, manHead, 66, 312, scale: 1.14, nod: 30),
  ...person(walks, womanHead, 126, 318, scale: 1.14, nod: 30),
  ...person(boy, childHead, 166, 322, scale: .8, nod: 20),
  ...person(walks, elderHead, 216, 316, scale: 1.18, nod: 26),
  sketch(const [
    PenStroke('M96 236C112 250 134 252 156 242M158 242C184 260 216 256 246 240'
        'M246 240C268 250 280 248 292 240', width: 1.3),
  ]),
  ...person(guard, soldierHead, 306, 314, scale: 1.3),
  ...person(guard, soldierHead, 22, 306, scale: 1.1),
]);

const _willowLeaves = [
  PenStroke(
    'M-6 -58C-40 -62 -62 -46 -64 -12M-4 -62C-30 -76 -56 -66 -72 -36M2 -60C-20'
    ' -50 -36 -30 -36 -2M6 -58C30 -62 56 -46 60 -14M4 -62C28 -78 54 -68 72 -40'
    'M2 -58C16 -46 28 -28 30 -4M0 -60C-8 -44 -12 -26 -12 -8',
    width: 1.1,
  ),
  PenStroke(
    'M-62 -24L-68 -18M-60 -34L-66 -30M-54 -46L-60 -44M-40 -54L-44 -48M-34 -20L-40'
    ' -16M-30 -34L-36 -32M-22 -46L-28 -44M58 -26L64 -20M54 -38L60 -34M44 -50L50'
    ' -48M28 -20L34 -16M24 -32L30 -30M14 -46L20 -44M66 -50L72 -48M-66 -48L-72'
    ' -44M-12 -20L-16 -14M-10 -34L-14 -30',
    width: 1.3,
    accent: true,
    alpha: .7,
  ),
];

final babylonRivers = scene([
  glow(270, 90, 130, .34),
], [
  const PenFigure(risingSun, x: 280, y: 196),
  const PenFigure(farCity, x: 230, y: 214, scale: 1),
  sketch(const [
    PenStroke('M214 160L220 130L246 130L252 160ZM222 130L226 110L240 110L244 130Z',
        width: 1.2, paper: true),
  ]),
  const PenFigure(lake, y: -18),
  const PenFigure(ground, y: -12),
  const PenFigure(tree, x: 70, y: 300, scale: 1.9),
  PenFigure(leaves, x: 70, y: 306, scale: 1.7, motion: sways(70, 190)),
  PenFigure(_willowLeaves,
      x: 70, y: 268, scale: 1.44, motion: sways(70, 190, 1.4)),
  PenFigure(harp, x: 122, y: 214, scale: .8, motion: sways(122, 190, 4)),
  PenFigure(harp, x: 26, y: 222, scale: .74, motion: sways(26, 198, 4)),
  ...person(sits, womanHead, 166, 324, scale: 1.34, nod: 24),
  ...person(sits, manHead, 228, 316, scale: 1.34, nod: 26),
  ...person(sits, elderHead, 312, 322, scale: 1.4, flip: true, nod: 22),
]);

const _bones = [
  PenStroke(
    'M-24 -2L4 -6M-26 -5C-30 -7 -30 0 -26 1M5 -9C9 -10 10 -3 6 -2M10 2L34 -4M36'
    ' -7C40 -7 40 -1 36 -1',
    width: 1.6,
  ),
  PenStroke(
    'M-18 -8C-22 -18 -14 -24 -8 -22M-10 -8C-14 -18 -8 -26 0 -23M-2 -8C-6 -18 0'
    ' -26 8 -22M6 -10C4 -18 8 -24 14 -20M-20 -8L10 -10',
    width: 1.2,
  ),
];

final ezekielBones = scene([
  glow(206, 130, 160, .46),
], [
  const PenFigure(mountains, y: -10),
  PenFigure(const [
    PenStroke(
      'M20 100C70 80 100 116 150 92C190 74 210 104 250 88M60 140C110 124 140 156'
      ' 190 134C230 118 260 146 310 126M110 60C150 48 176 70 216 54',
      width: 1.2,
      accent: true,
      alpha: .8,
    ),
  ], motion: const PenMotion(turns: 3, dx: 14)),
  const PenFigure(ground, y: -8),
  const PenFigure(_bones, x: 40, y: 332, scale: 1.1),
  const PenFigure(_bones, x: 132, y: 336, scale: 1.2),
  const PenFigure(_bones, x: 214, y: 334, scale: 1.1, flip: true),
  const PenFigure(_bones, x: 312, y: 336, scale: 1.2),
  ...person(commands, elderHead, 70, 306, scale: 1.4, nod: -6),
  ...person(sits, manHead, 172, 314, scale: 1.2, nod: -20),
  ...person(kneels, womanHead, 226, 306, scale: 1.1, nod: -20),
  ...person(stands, manHead, 270, 300, scale: 1.1, nod: -20),
  ...person(raisesArms, manHead, 326, 306, scale: 1.14, nod: -20),
]);

final fieryFurnace = scene([
  glow(180, 190, 170, .62, turns: 6),
], [
  sketch(const [
    PenStroke('M36 306L40 60L320 60L324 306Z', width: 1.5, paper: true),
    PenStroke('M30 60L30 44L330 44L330 60Z', width: 1.3, paper: true),
    PenStroke(
      'M40 90L70 90M44 130L62 130M38 180L64 180M40 230L62 230M38 270L62 270M290 90'
      'L320 90M298 130L318 130M296 180L320 180M298 230L322 230M296 270L322 270M100'
      ' 76L130 76M160 72L200 72M230 78L262 78',
      width: 1,
      alpha: .5,
    ),
    PenStroke.hatch('M41 62L74 62L70 304L38 304Z', 4, -50),
    PenStroke(
      'M72 306L72 170C72 92 288 92 288 170L288 306Z',
      width: 1.5,
      paper: true,
      tint: .1,
    ),
    PenStroke('M60 306L60 168C60 78 300 78 300 168L300 306', width: 1.2),
  ]),
  PenFigure(blaze, x: 112, y: 300, scale: 2.4, motion: flickers(112, 300)),
  PenFigure(blaze, x: 180, y: 300, scale: 2.9, motion: flickers(180, 300)),
  PenFigure(blaze, x: 250, y: 300, scale: 2.4, motion: flickers(250, 300)),
  ...person(raisesArms, manHead, 112, 304, scale: 1.04, nod: -16),
  ...person(raisesArms, hoodedHead, 162, 308, scale: 1.08, nod: -16),
  ...person(raisesArms, manHead, 212, 308, scale: 1.08, nod: -16),
  ...person(opensArms, angelHead, 256, 302, scale: 1.04),
  const PenFigure(floor, y: 4),
  PenFigure(blaze, x: 88, y: 318, scale: .9, motion: flickers(88, 318)),
  PenFigure(blaze, x: 138, y: 322, scale: .8, motion: flickers(138, 322)),
  PenFigure(blaze, x: 188, y: 322, scale: .8, motion: flickers(188, 322)),
  PenFigure(blaze, x: 236, y: 322, scale: .8, motion: flickers(236, 322)),
  PenFigure(blaze, x: 278, y: 318, scale: .9, motion: flickers(278, 318)),
]);

final estherQueen = scene([
  glow(130, 140, 140, .36),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  const PenFigure(throne, x: 278, y: 306, scale: 1.44, flip: true),
  ...person(sitsUpright, kingHead, 278, 306, scale: 1.44, flip: true),
  sketch(const [
    PenStroke('M230 230L170 206', width: 2, accent: true),
    PenStroke('O166 204 4.4', width: 1.1, accent: true, tint: .3),
  ]),
  ...person(begs, queenHead, 112, 318, scale: 1.56, nod: -8),
  ...person(guard, soldierHead, 336, 302, scale: 1.1, flip: true),
  ...person(guard, soldierHead, 34, 302, scale: 1.1),
]);

final tobiasRaphael = scene([
  glow(214, 130, 140, .42),
], [
  const PenFigure(sun, x: 60, y: 62),
  const PenFigure(sunRays,
      x: 60, y: 62, motion: PenMotion(sway: 14, x: 60, y: 62)),
  const PenFigure(mountains, y: -14),
  const PenFigure(lake, y: 0),
  const PenFigure(ground, y: -12),
  PenFigure(wing, x: 226, y: 196, scale: 1.3, turn: -12,
      motion: sways(226, 196, 2.4)),
  PenFigure(wing, x: 214, y: 196, scale: 1.3, flip: true, turn: 12,
      motion: sways(214, 196, -2.4)),
  ...person(leans, angelHead, 220, 306, scale: 1.5, nod: 6),
  ...person(boy, childHead, 146, 312, scale: 1.4),
  sketch(const [
    PenStroke('M160 252C170 258 182 256 192 246L196 254C186 266 170 268 156 262Z',
        width: 1.2, paper: true),
    PenStroke('M134 250C126 258 118 262 110 262L112 270C124 270 134 264 140 256Z',
        width: 1.2, paper: true),
    PenStroke('M106 262C92 270 84 292 92 316C100 306 114 290 114 266Z', width: 1.2,
        accent: true, paper: true, tint: .14),
    PenStroke('M92 316L84 326L102 326ZM100 276L104 277', width: 1.1,
        accent: true, paper: true),
    // The dog.
    PenStroke(
      'M40 326L42 306C40 296 46 290 56 292L74 292C80 284 90 284 92 292L98 296C98'
      ' 302 90 304 86 302L82 308L80 326L74 326L72 310L54 310L48 326Z',
      width: 1.2,
      paper: true,
    ),
    PenStroke('M42 296C36 292 34 284 38 280M78 288C74 286 72 292 74 298',
        width: 1.1),
    PenStroke('O89 292 0.9', solid: true),
  ]),
]);

final secondTemple = scene([
  glow(180, 130, 150, .36),
], [
  const PenFigure(sun, x: 306, y: 54),
  const PenFigure(sunRays,
      x: 306, y: 54, motion: PenMotion(sway: 14, x: 306, y: 54)),
  const PenFigure(hills, y: -10),
  const PenFigure(temple, x: 196, y: 276, scale: .9),
  sketch(const [
    PenStroke(
      'M84 276L84 90M112 276L112 90M80 130L144 130M80 180L118 180M80 228L118 228'
      'M84 180L112 130M112 228L84 180M280 276L280 120M306 276L306 120M276 150L310'
      ' 150M276 200L310 200M280 200L306 150',
      width: 1.5,
    ),
  ]),
  ...person(reaches, manHead, 98, 130, scale: .6),
  ...person(walks, manHead, 296, 150, scale: .5, flip: true),
  const PenFigure(ground, y: -22),
  ...person(raisesArms, manHead, 128, 316, scale: 1.2, nod: -16),
  ...person(raisesArms, womanHead, 182, 322, scale: 1.14, nod: -16),
  ...person(sits, elderHead, 52, 322, scale: 1.4, nod: 26),
  ...person(armless, priestHead, 250, 314, scale: 1.24, nod: -14),
  PenFigure(hornBlown,
      x: 266, y: 214, scale: 1.2, turn: -18, motion: sways(266, 214, 2)),
  sketch(const [
    PenStroke('M248 226C254 218 266 214 276 216L276 224C268 224 260 230 254 238Z',
        width: 1.2, paper: true),
  ]),
  ...person(stands, elderHead, 320, 318, scale: 1.2, flip: true, nod: 20),
]);

final nehemiahWall = scene([
  glow(70, 90, 130, .36),
], [
  const PenFigure(sun, x: 66, y: 62),
  const PenFigure(sunRays,
      x: 66, y: 62, motion: PenMotion(sway: 14, x: 66, y: 62)),
  const PenFigure(hills, y: -20),
  sketch(const [
    PenStroke(
      'M100 306L100 210L132 210L132 184L170 184L170 160L212 160L212 124L290 124'
      'L290 110L306 110L306 124L322 124L322 110L338 110L338 124L372 124L372 306Z',
      width: 1.4,
      paper: true,
    ),
    PenStroke(
      'M100 240L372 240M100 272L372 272M132 210L372 210M170 184L372 184M212 154L372'
      ' 154M130 210L130 240M170 210L170 240M212 184L212 210M250 210L250 240M290 210'
      'L290 240M330 210L330 240M150 240L150 272M192 240L192 272M232 240L232 272M272'
      ' 240L272 272M312 240L312 272M350 240L350 272M128 272L128 306M168 272L168 306'
      'M210 272L210 306M252 272L252 306M292 272L292 306M332 272L332 306M250 154'
      'L250 184M292 154L292 184M330 154L330 184M232 124L232 154M272 124L272 154M312'
      ' 124L312 154M350 124L350 154',
      width: 1,
      alpha: .6,
    ),
    PenStroke.hatch('M300 126L370 126L370 304L300 304Z', 4.4, -50, alpha: .3),
  ]),
  ...person(begs, manHead, 192, 160, scale: .72, nod: 16),
  const PenFigure(ground),
  ...person(reaches, manHead, 60, 314, scale: 1.36, nod: 8),
  sketch(const [
    PenStroke('M120 220L148 218L148 206L120 206Z', width: 1.2, paper: true,
        tint: .1),
    PenStroke('M46 252L30 292M40 256L52 260', width: 1.8),
  ]),
  ...person(guard, soldierHead, 184, 320, scale: 1.24),
  ...person(walks, hoodedHead, 300, 322, scale: 1.24, flip: true, nod: 26),
  sketch(const [
    PenStroke('M288 206L320 204L322 190L290 190Z', width: 1.2, paper: true,
        tint: .1),
  ]),
  const PenFigure(stones, x: 118, y: 330, scale: 1.4),
]);

final maccabeesLight = scene([
  glow(180, 150, 170, .6, turns: 5),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  sketch(const [
    PenStroke('M140 306L146 276L214 276L220 306Z', width: 1.3, paper: true),
    PenStroke('M136 276L136 268L224 268L224 276Z', width: 1.2, paper: true),
  ]),
  PenFigure(menorah, x: 180, y: 268, scale: 1.9, motion: sways(180, 268, .5)),
  const PenFigure(shine, x: 180, y: 140, scale: 2, motion: pulse),
  ...person(reaches, priestHead, 76, 314, scale: 1.36, nod: -6),
  PenFigure(torch, x: 150, y: 218, scale: .7, turn: 40,
      motion: flickers(150, 218)),
  ...person(raisesArms, manHead, 286, 314, scale: 1.3, nod: -16),
  ...person(boy, childHead, 330, 322, scale: .96, flip: true, nod: -20),
  sketch(const [
    PenStroke(
      'M232 330C226 318 240 306 252 308C264 310 268 322 262 332Z',
      width: 1.2,
      paper: true,
      tint: .12,
    ),
    PenStroke('M108 336L150 322M144 318L152 328', width: 1.8),
  ]),
]);

final waitingForLight = scene([
  glow(252, 116, 130, .56),
], [
  const PenFigure(room),
  sketch(const [
    PenStroke(
      'M170 216L170 120C170 44 330 44 330 120L330 216Z',
      width: 1.4,
      paper: true,
      tint: .06,
    ),
    PenStroke('M158 216L158 120C158 30 342 30 342 120L342 216', width: 1.1),
    PenStroke('M150 216L350 216L350 226L150 226Z', width: 1.3, paper: true),
    PenStroke(
      'M172 200C200 186 230 188 250 196C280 184 306 186 328 194',
      width: 1.1,
      alpha: .6,
    ),
    PenStroke('O196 110 1.2O214 84 1.2O290 78 1.2O306 118 1.2O226 150 1.1O284 150'
        ' 1.1', solid: true),
  ]),
  const PenFigure(bethlehemStar, x: 252, y: 116, scale: 1.2, motion: pulse),
  const PenFigure(farCity, x: 250, y: 214, scale: .5),
  const PenFigure(floor),
  const PenFigure(seatStone, x: 104, y: 314, scale: 1.6),
  ...person(sitsUpright, elderHead, 104, 314, scale: 1.64, nod: -20),
  const PenFigure(scroll, x: 170, y: 246, turn: -14),
  ...person(stands, womanHead, 292, 316, scale: 1.4, flip: true, nod: -14),
  const PenFigure(jar, x: 226, y: 326, scale: .8),
]);
