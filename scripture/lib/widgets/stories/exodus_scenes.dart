import '../pen_drawing.dart';
import 'bible_people.dart';
import 'bible_things.dart';
import 'david_scenes.dart' show harp;
import 'moses_scenes.dart' show tambourine;
import 'scene_parts.dart';
import 'story_figures.dart';
import 'story_scenery.dart';

const _pyramids = [
  PenStroke(
    'M150 244L238 96L330 244ZM60 244L108 164L160 244Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke('M238 96L262 244M108 164L122 244', width: 1, alpha: .7),
  PenStroke.hatch('M240 100L328 243L264 243Z', 3.6, -56),
  PenStroke.hatch('M110 168L158 243L124 243Z', 3.6, -56),
  PenStroke(
    'M176 204L252 206M196 170L246 172M214 138L242 139',
    width: .8,
    alpha: .4,
  ),
];

const _bricks = [
  PenStroke(
    'M-30 0L-30 -13L-4 -13L-4 0ZM-2 0L-2 -13L26 -13L26 0ZM-16 -13L-16 -26L10'
    ' -26L10 -13Z',
    width: 1.2,
    paper: true,
    tint: .1,
  ),
  PenStroke.hatch('M10 -12L25 -12L25 -1L10 -1Z', 2.6, -50),
];

final egyptSlavery = scene([
  glow(70, 70, 110, .34),
], [
  const PenFigure(sun, x: 70, y: 66),
  const PenFigure(sunRays,
      x: 70, y: 66, motion: PenMotion(sway: 14, x: 70, y: 66)),
  const PenFigure(_pyramids),
  const PenFigure(palm, x: 28, y: 250, scale: .8),
  PenFigure(palmLeaves, x: 28, y: 250, scale: .8, motion: sways(36, 176, 2)),
  const PenFigure(ground),
  const PenFigure(_bricks, x: 316, y: 320, scale: 1.3),
  const PenFigure(_bricks, x: 40, y: 334, scale: 1.1),
  ...person(walks, manHead, 82, 312, scale: 1.24, nod: 30),
  const PenFigure(_bricks, x: 72, y: 206, scale: .8, turn: -8),
  ...person(begs, manHead, 236, 322, scale: 1.2, nod: 24),
  ...person(walks, hoodedHead, 154, 318, scale: 1.24, nod: 34),
  const PenFigure(_bricks, x: 144, y: 212, scale: .8, turn: -8),
  ...person(guard, soldierHead, 314, 282, scale: 1.1, flip: true),
]);

const _staffRaised = [
  PenStroke('M0 24L4 -70', width: 1.6),
];

final mosesPharaoh = scene([
  glow(180, 120, 140, .3),
], [
  const PenFigure(palace),
  const PenFigure(floor),
  const PenFigure(throne, x: 290, y: 306, scale: 1.44, flip: true),
  ...person(sitsUpright, pharaohHead, 290, 306, scale: 1.44, flip: true),
  ...person(leans, hoodedHead, 58, 312, scale: 1.28),
  const PenFigure(_staffRaised, x: 192, y: 182),
  ...person(commands, elderHead, 132, 316, scale: 1.42),
  const PenFigure(serpent, x: 214, y: 326, scale: 1.1),
  sketch(const [
    PenStroke(
      'M150 116C156 110 162 112 162 118C168 112 174 116 172 122M206 132C212 126'
      ' 218 128 218 134C224 128 230 132 228 138M236 104C242 98 248 100 248 106'
      'C254 100 260 104 258 110M176 92C182 86 188 88 188 94C194 88 200 92 198 98',
      width: 1,
    ),
  ], motion: const PenMotion(turns: 4, dx: 9, dy: 6)),
]);

final passoverNight = scene([
  glow(178, 214, 90, .5, turns: 5),
], [
  const PenFigure(moon, x: 52, y: 62),
  const PenFigure(starsA, motion: twinkle),
  const PenFigure(starsB, motion: twinkle2),
  sketch(const [
    PenStroke('M44 306L46 118L314 118L316 306Z', width: 1.4, paper: true),
    PenStroke('M36 118L36 104L324 104L324 118Z', width: 1.3, paper: true),
    PenStroke(
      'M60 140L74 140M84 170L98 170M58 210L72 210M80 250L94 250M286 144L300 144'
      'M262 176L276 176M288 220L302 220M264 262L278 262M150 128L166 128M220 130'
      'L236 130',
      width: .9,
      alpha: .4,
    ),
    PenStroke.hatch('M46 120L80 120L78 304L45 304Z', 4, -50, alpha: .4),
    PenStroke('M124 306L124 152L234 152L234 306Z', width: 1.3, paper: true,
        tint: .16),
    PenStroke('M110 306L110 138L248 138L248 306L234 306L234 152L124 152L124 306Z',
        width: 1.3, paper: true),
    PenStroke.hatch('M112 140L246 140L246 151L112 151Z', 3, -50),
    // The blood of the lamb.
    PenStroke(
      'M140 138C144 142 150 140 154 146C160 140 168 144 174 150C182 140 190 148'
      ' 198 144C206 150 212 140 220 138L218 146C206 154 194 150 184 153C170 150'
      ' 154 154 140 146ZM112 168C118 172 114 180 121 186C116 194 122 204 116 214'
      'L112 206ZM246 166C240 172 244 182 237 190C242 200 236 210 242 218L246 208Z',
      width: 1.1,
      accent: true,
      tint: .55,
    ),
  ]),
  const PenFigure(table, x: 180, y: 300, scale: .74),
  ...person(stands, elderHead, 152, 300, scale: 1.02, nod: 10),
  ...person(stands, womanHead, 212, 300, scale: .96, flip: true, nod: 10),
  ...person(stands, childHead, 182, 304, scale: .6),
  const PenFigure(ground),
  const PenFigure(lamb, x: 292, y: 322, scale: 1.1, flip: true),
  const PenFigure(jar, x: 84, y: 318),
]);

final mannaMorning = scene([
  glow(290, 80, 130, .36),
], [
  const PenFigure(risingSun, x: 292, y: 226),
  const PenFigure(risingRays, x: 292, y: 226, motion: pulse),
  const PenFigure(mountains, y: 4),
  const PenFigure(tent, x: 64, y: 268, scale: .7),
  const PenFigure(tent, x: 190, y: 262, scale: .56),
  sketch(const [
    PenStroke('O30 40 2.2O70 74 2O110 34 2.2O150 90 2O196 50 2.2O236 100 2O90'
        ' 120 2O174 130 2.2O250 60 2O320 120 2O40 150 2.2O214 160 2',
        width: 1, accent: true, tint: .2),
  ], motion: const PenMotion.fall(6, 90, turns: 3)),
  sketch(const [
    PenStroke('O60 60 2O130 66 2.2O180 28 2O224 78 2.2O280 34 2O310 80 2O20 100'
        ' 2O146 150 2O260 136 2.2O110 160 2',
        width: 1, accent: true, tint: .2),
  ], motion: const PenMotion.fall(6, 90, turns: 3, phase: .5)),
  const PenFigure(ground, y: -14),
  ...person(begs, womanHead, 84, 316, scale: 1.3, nod: 16),
  ...person(begs, manHead, 286, 308, scale: 1.24, flip: true, nod: 16),
  ...person(kneels, childHead, 196, 322, scale: .9),
  sketch(const [
    PenStroke('M158 318L152 300L188 300L182 318Z', width: 1.2, paper: true),
    PenStroke('M152 306L187 306M155 312L185 312', width: .8, alpha: .6),
    PenStroke(
      'O160 298 3O168 296 3O176 298 3O184 298 3O40 326 2.4O66 334 2.4O120 332'
      ' 2.4O140 326 2.4O212 334 2.4O236 328 2.4O256 336 2.4O300 330 2.4O326 326'
      ' 2.4O340 334 2.4O230 312 2.2O20 318 2.2',
      width: 1,
      accent: true,
      paper: true,
      tint: .2,
    ),
  ]),
]);

final waterFromRock = scene([
  glow(238, 210, 120, .3),
], [
  const PenFigure(sun, x: 60, y: 56),
  const PenFigure(sunRays,
      x: 60, y: 56, motion: PenMotion(sway: 14, x: 60, y: 56)),
  const PenFigure(mountains, y: -6),
  const PenFigure(rocks, x: 214, y: 300, scale: 1.4),
  const PenFigure(ground),
  PenFigure(const [
    PenStroke(
      'M232 196L250 192C256 226 276 262 300 306C262 316 214 316 184 306C212 270'
      ' 228 232 232 196Z',
      width: .5,
      accent: true,
      tint: .12,
      alpha: .12,
    ),
    PenStroke(
      'M234 198C230 236 214 272 190 304M238 198C236 240 226 274 212 306M242 197'
      'C242 240 238 276 236 308M246 197C250 238 256 274 262 306M250 196C258 230'
      ' 272 268 294 304M226 252C220 270 210 288 200 300M262 254C268 272 276 288'
      ' 282 300M180 300L172 290M204 296L200 284M284 296L292 286M306 300L316 292',
      width: 1.1,
      accent: true,
      alpha: .7,
    ),
  ], motion: const PenMotion(turns: 6, dx: 1.6)),
  sketch(const [
    PenStroke(
      'M120 330C150 314 200 310 242 312C290 310 324 320 350 332',
      width: 1.1,
      accent: true,
      alpha: .7,
    ),
    PenStroke('M160 330C190 324 220 332 250 326M270 332C290 326 308 334 326 330',
        width: .9, accent: true, alpha: .5),
    PenStroke('M172 226L236 190', width: 1.8),
  ]),
  ...person(reaches, elderHead, 122, 308, scale: 1.44, nod: -4),
  ...person(begs, womanHead, 48, 322, scale: 1.1, nod: -10),
  ...person(begs, childHead, 326, 330, scale: 1, flip: true, nod: 20),
]);

final sinaiCommandments = scene([
  glow(180, 70, 170, .5),
], [
  const PenFigure(clouds, y: -20, motion: PenMotion(dx: 6)),
  const PenFigure(
    [
      PenStroke('M70 40L58 72L70 70L56 108', width: 1.5, accent: true),
      PenStroke('M300 36L312 66L300 66L316 102', width: 1.5, accent: true),
    ],
    motion: PenMotion(turns: 4, flash: true),
  ),
  sketch(const [
    PenStroke(
      'M20 344L84 236L104 246L138 178L160 186L206 176L228 236L252 226L340 344Z',
      width: 1.4,
      paper: true,
    ),
    PenStroke(
      'M138 178L130 230L148 262M84 236L92 280M228 236L220 276L240 300M252 226'
      'L262 270',
      width: 1,
      alpha: .6,
    ),
    PenStroke.hatch('M210 180L228 238L252 228L336 342L250 342L224 280Z', 4,
        -56),
    PenStroke.hatch('M86 240L102 250L90 300L40 336Z', 4.4, -56, alpha: .34),
  ]),
  const PenFigure(shine, x: 178, y: 90, scale: 1.7, motion: pulse),
  ...person(raisesArms, elderHead, 178, 184, scale: 1.1, nod: -20),
  const PenFigure(tablets, x: 178, y: 64, scale: 1.1),
  const PenFigure(tent, x: 44, y: 330, scale: .38),
  const PenFigure(tent, x: 320, y: 334, scale: .4),
  const PenFigure(fromBehind, x: 104, y: 338, scale: .52),
  const PenFigure(fromBehind, x: 132, y: 342, scale: .56),
  const PenFigure(fromBehind, x: 160, y: 338, scale: .5),
  const PenFigure(fromBehind, x: 196, y: 342, scale: .56),
  const PenFigure(fromBehind, x: 224, y: 338, scale: .5),
  const PenFigure(fromBehind, x: 254, y: 342, scale: .54),
]);

final goldenCalf = scene([
  glow(196, 170, 110, .34),
], [
  const PenFigure(mountains, y: 0),
  const PenFigure(ground),
  sketch(const [
    PenStroke('M150 306L156 250L242 250L248 306Z', width: 1.3, paper: true),
    PenStroke('M148 250L148 242L250 242L250 250Z', width: 1.2, paper: true),
    PenStroke.hatch('M154 252L180 252L178 304L152 304Z', 3, -50),
  ]),
  const PenFigure([
    PenStroke(
      'M-34 0L-30 -60L38 -72L34 0Z',
      width: .6,
      accent: true,
      tint: .1,
      alpha: .1,
    ),
  ], x: 198, y: 242),
  const PenFigure(cow, x: 196, y: 242, scale: 1.3),
  const PenFigure(shine, x: 200, y: 186, scale: 1.7, motion: pulse),
  ...person(raisesArms, womanHead, 296, 312, scale: 1),
  ...person(raisesArms, manHead, 336, 306, scale: .98),
  const PenFigure(tambourine, x: 266, y: 220, scale: .8),
  ...person(bows, hoodedHead, 262, 330, scale: .9, flip: true),
  ...person(armless, elderHead, 62, 312, scale: 1.56, nod: 4),
  sketch(const [
    PenStroke(
      'M60 190C70 184 82 186 92 196L82 206C74 202 66 200 58 202Z',
      width: 1.2,
      paper: true,
    ),
  ]),
  const PenFigure(tablets, x: 112, y: 214, scale: 1.05, turn: 24),
  const PenFigure(tablets, x: 128, y: 328, scale: .7, turn: -64),
  sketch(const [
    PenStroke('M112 316L120 326L114 334M136 318L146 324M98 330L106 334',
        width: 1.1),
  ]),
]);

final tabernacle = scene([
  glow(180, 100, 160, .46),
], [
  const PenFigure(mountains, y: 0),
  PenFigure(const [
    PenStroke(
      'M150 192C132 176 146 158 138 142C124 126 142 108 134 90C122 72 142 54 134'
      ' 36C126 20 146 4 140 -8L224 -8C232 8 216 22 226 38C238 54 220 72 230 90'
      'C240 108 222 126 230 142C238 158 222 176 212 192Z',
      width: 1.2,
      paper: true,
      tint: .16,
    ),
    PenStroke(
      'M160 176C154 160 166 146 160 128M180 184C188 160 176 140 186 118C194 96'
      ' 178 80 184 60M204 170C210 150 200 134 208 114M160 104C154 84 166 70 160'
      ' 48M206 88C212 70 202 54 208 34M182 40C176 26 186 14 182 2',
      width: 1,
      alpha: .55,
    ),
  ], motion: const PenMotion(turns: 2, dx: 4)),
  const PenFigure(ground),
  sketch(const [
    PenStroke('M94 290L94 196L266 196L266 290Z', width: 1.3, paper: true),
    PenStroke('M84 196L104 178L256 178L276 196Z', width: 1.3, paper: true),
    PenStroke(
      'M152 290L152 200L208 200L208 290Z',
      width: 1.2,
      accent: true,
      paper: true,
      tint: .2,
    ),
    PenStroke(
      'M164 200L162 290M180 200L180 290M196 200L198 290',
      width: .9,
      accent: true,
      alpha: .7,
    ),
    PenStroke('M112 196L112 290M132 196L132 290M228 196L228 290M248 196L248 290',
        width: 1, alpha: .6),
    PenStroke.hatch('M95 198L130 198L130 289L95 289Z', 3.6, -50),
    PenStroke.hatch('M88 194L106 180L254 180L272 194Z', 3.4, -50, alpha: .34),
    PenStroke(
      'M10 296L10 250M50 300L50 252M310 300L310 252M350 296L350 250M10 252C24 258'
      ' 38 258 50 254M310 254C324 258 338 258 350 252',
      width: 1.2,
    ),
    PenStroke(
      'M10 252C24 258 38 258 50 254L50 298L10 294ZM310 254C324 258 338 258 350 252'
      'L350 294L310 298Z',
      width: 1,
      paper: true,
    ),
  ]),
  const PenFigure(altar, x: 60, y: 326, scale: .8),
  PenFigure(blaze, x: 60, y: 294, scale: .6, motion: flickers(60, 294)),
  ...person(kneels, elderHead, 120, 326, scale: .96, nod: -10),
  ...person(kneels, priestHead, 240, 324, scale: .96, flip: true),
  ...person(bows, manHead, 312, 330, scale: .8, flip: true),
]);

final bronzeSerpent = scene([
  glow(190, 110, 130, .44),
], [
  const PenFigure(mountains, y: 0),
  const PenFigure(ground),
  sketch(const [
    PenStroke('M186 312L187 70L195 70L196 312Z', width: 1.3, paper: true),
    PenStroke('M152 88L152 80L230 80L230 88Z', width: 1.3, paper: true),
    PenStroke.hatch('M187 90L195 90L195 310L188 310Z', 3, -50),
    PenStroke(
      'M150 166C168 178 208 176 222 164C234 150 216 142 192 140C176 138 176 128'
      ' 194 124C216 120 228 108 212 98C202 92 186 96 180 88C176 76 186 62 200 62'
      'C210 62 214 68 210 72C202 72 194 74 192 82C200 86 216 84 226 94C238 110 224'
      ' 126 204 132C220 134 238 142 236 160C226 184 172 188 150 166Z',
      width: 1.2,
      accent: true,
      paper: true,
      tint: .28,
    ),
    PenStroke('M210 68L220 66M220 66L225 62M220 66L226 69', width: .9,
        accent: true),
    PenStroke('O203 66 1', solid: true),
  ]),
  const PenFigure(shine, x: 194, y: 112, scale: 2, motion: pulse),
  ...person(commands, elderHead, 92, 312, scale: 1.4, nod: -10),
  ...person(begs, womanHead, 296, 320, scale: 1.14, flip: true, nod: -26),
  ...person(sits, manHead, 246, 328, scale: 1.2, flip: true, nod: -26),
  const PenFigure(serpent, x: 160, y: 330, scale: .7),
  const PenFigure(serpent, x: 320, y: 334, scale: .6, flip: true),
]);

final mosesNebo = scene([
  glow(250, 150, 170, .5),
], [
  const PenFigure(birds,
      x: 60, y: 56, motion: PenMotion(turns: 2, dx: 9, dy: 4)),
  const PenFigure(risingSun, x: 262, y: 180, scale: 1.3),
  const PenFigure(risingRays, x: 262, y: 180, scale: 1.3, motion: pulse),
  sketch(const [
    PenStroke(
      'M100 184C150 172 190 188 236 180C280 172 320 184 370 178L370 344L100 344Z',
      width: 1.1,
      paper: true,
    ),
    PenStroke(
      'M140 214C180 204 220 216 262 208C300 202 330 212 366 206M180 262C220 252'
      ' 260 264 300 254C326 250 346 256 366 252',
      width: 1,
      alpha: .55,
    ),
    PenStroke(
      'M236 182C226 204 262 216 250 238C240 258 276 270 270 296C268 312 276 330'
      ' 280 348L302 348C296 326 292 312 294 296C300 270 262 256 270 238C280 216'
      ' 246 204 250 181Z',
      width: 1.1,
      accent: true,
      paper: true,
      tint: .12,
    ),
    PenStroke.hatch('M300 212L364 208L364 236L306 244Z', 4, -26, alpha: .3),
    PenStroke.hatch('M180 220L232 214L238 240L190 248Z', 4, -26, alpha: .3),
  ]),
  const PenFigure(farCity, x: 332, y: 212, scale: .36),
  const PenFigure(tree, x: 220, y: 250, scale: .3),
  const PenFigure(leaves, x: 220, y: 250, scale: .3),
  const PenFigure(tree, x: 324, y: 286, scale: .4),
  const PenFigure(leaves, x: 324, y: 286, scale: .4),
  const PenFigure(palm, x: 338, y: 326, scale: .5),
  const PenFigure(palmLeaves, x: 338, y: 326, scale: .5),
  sketch(const [
    PenStroke(
      'M-10 270L40 258L96 262L150 256L190 268L206 296L236 310L252 350L-10 350Z',
      width: 1.5,
      paper: true,
    ),
    PenStroke('M96 262L104 300L84 344M190 268L180 300L200 340M40 258L44 290',
        width: 1, alpha: .6),
    PenStroke.hatch('M192 272L206 298L236 312L248 344L196 344L182 302Z', 3.6,
        -56),
    PenStroke.hatch('M0 274L94 266L102 300L84 330L0 330Z', 4.6, -30,
        alpha: .3),
  ]),
  ...person(leans, elderHead, 116, 268, scale: 1.64, nod: -4),
]);

final jordanCrossing = scene([
  glow(180, 150, 150, .4),
], [
  const PenFigure(hills, y: -40),
  const PenFigure(farCity, x: 290, y: 190, scale: .5),
  sketch(const [
    PenStroke(
      'M-10 180C20 160 46 170 60 190C76 208 68 236 84 262C96 284 90 312 100 344'
      'L-10 344Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke(
      'M0 196C20 182 38 188 50 206M0 222C24 210 44 218 58 240M0 250C26 240 50 250'
      ' 66 274M0 280C28 270 56 280 74 304M0 310C28 302 58 312 80 332',
      width: 1,
      accent: true,
      alpha: .55,
    ),
    PenStroke.hatch('M0 190L48 184L64 232L82 292L92 340L0 340Z', 4.6, -56,
        alpha: .34),
    PenStroke('M60 190C70 186 70 176 62 176M82 260C92 256 92 246 84 246',
        width: 1.1),
  ], motion: const PenMotion(turns: 3, dx: 2.4, dy: 2)),
  const PenFigure(ground),
  const PenFigure(covenantArk, x: 214, y: 236, scale: 1.24),
  const PenFigure(shine, x: 214, y: 196, scale: 1.8, motion: pulse),
  ...person(walks, priestHead, 146, 314, scale: 1.1),
  ...person(walks, priestHead, 280, 314, scale: 1.1),
  ...person(walks, priestHead, 156, 322, scale: 1.16),
  ...person(walks, priestHead, 290, 322, scale: 1.16),
  sketch(const [
    PenStroke('M136 226L310 226', width: 2),
  ]),
  const PenFigure(stones, x: 218, y: 330, scale: 1.4),
  const PenFigure(fromBehind, x: 336, y: 288, scale: .6),
  const PenFigure(fromBehind, x: 114, y: 290, scale: .54),
]);

final jerichoFalls = scene([
  glow(236, 130, 140, .34),
], [
  const PenFigure(thinClouds, motion: PenMotion(dx: 8)),
  const PenFigure(cityGate, x: 246, y: 270, scale: 1.08),
  sketch(const [
    PenStroke(
      'M182 126L190 148L180 160L194 182L186 206L200 226M300 118L290 142L304 160'
      'L292 184L306 208M246 140L240 156L252 168L244 184M132 172L142 190L132 206'
      'L144 228M356 170L346 192L358 212',
      width: 1.8,
    ),
  ]),
  PenFigure(const [
    PenStroke(
      'M150 142L162 136L170 146L160 156ZM206 90L218 86L224 98L212 104ZM268 96L280'
      ' 92L284 104L272 108ZM322 140L334 134L340 146L328 152ZM128 200L138 196L142'
      ' 206L132 210Z',
      width: 1.2,
      paper: true,
    ),
  ], motion: const PenMotion(turns: 4, dx: 4, dy: 7)),
  PenFigure(const [
    PenStroke(
      'M120 280C112 262 130 252 142 260C148 246 170 246 176 260C190 248 210 254'
      ' 212 268C226 254 250 256 254 270C268 256 290 258 296 272C312 260 334 266'
      ' 338 280L346 296L112 296Z',
      width: 1.1,
      paper: true,
      alpha: .7,
    ),
  ], motion: const PenMotion(turns: 2, dx: 6, dy: 2)),
  const PenFigure(ground),
  ...person(armless, priestHead, 44, 312, scale: 1.28, nod: -16),
  PenFigure(hornBlown, x: 60, y: 206, scale: 1.3, turn: -16,
      motion: sways(60, 206, 2)),
  sketch(const [
    PenStroke('M42 218C48 210 60 206 70 208L70 216C62 216 54 222 48 230Z',
        width: 1.2, paper: true),
  ]),
  ...person(armless, priestHead, 106, 320, scale: 1.28, nod: -16),
  PenFigure(hornBlown, x: 122, y: 214, scale: 1.3, turn: -16,
      motion: sways(122, 214, 2)),
  sketch(const [
    PenStroke('M104 226C110 218 122 214 132 216L132 224C124 224 116 230 110 238Z',
        width: 1.2, paper: true),
    PenStroke(
      'M118 176C126 168 126 158 120 150M130 182C142 170 142 152 132 140M186 184'
      'C194 176 194 166 188 158M198 190C210 178 210 160 200 148',
      width: 1,
      accent: true,
    ),
  ]),
  ...person(guard, manHead, 180, 324, scale: 1.1),
  const PenFigure(stones, x: 260, y: 326, scale: 1.5),
]);

final deborahPalm = scene([
  glow(170, 130, 130, .32),
], [
  const PenFigure(mountains, y: 0),
  const PenFigure(ground),
  const PenFigure(palm, x: 100, y: 300, scale: 1.9),
  PenFigure(palmLeaves, x: 100, y: 300, scale: 1.9, motion: sways(119, 125)),
  const PenFigure(seatStone, x: 128, y: 314, scale: 1.4),
  ...person(sitsUpright, womanHead, 128, 314, scale: 1.4, nod: -4),
  ...person(guard, soldierHead, 246, 312, scale: 1.3, flip: true),
  ...person(guard, soldierHead, 300, 306, scale: 1.1, flip: true),
  ...person(guard, soldierHead, 338, 302, scale: 1, flip: true),
  sketch(const [
    PenStroke('M60 316L60 306M52 318L46 308', width: 1),
  ]),
  const PenFigure(grass, x: 54, y: 320),
]);

final gideonTorches = scene([
  glow(76, 180, 70, .44, turns: 7),
  glow(180, 160, 80, .5, turns: 6, phase: .3),
  glow(290, 180, 70, .44, turns: 7, phase: .6),
], [
  const PenFigure(moon, x: 316, y: 54, scale: .9),
  const PenFigure(starsA, y: -14, motion: twinkle),
  const PenFigure(starsB, y: -10, motion: twinkle2),
  const PenFigure(hills, y: 10),
  const PenFigure(tent, x: 122, y: 250, scale: .34),
  const PenFigure(tent, x: 232, y: 248, scale: .34),
  const PenFigure(tent, x: 178, y: 256, scale: .4),
  const PenFigure(ground),
  ...person(commands, hoodedHead, 46, 312, scale: 1.24, nod: -8),
  PenFigure(torch, x: 104, y: 196, scale: 1.2, motion: flickers(104, 196)),
  ...person(commands, manHead, 160, 320, scale: 1.4, nod: -8),
  PenFigure(torch, x: 224, y: 192, scale: 1.4, motion: flickers(224, 192)),
  ...person(commands, hoodedHead, 318, 312, scale: 1.24, flip: true, nod: -8),
  PenFigure(torch, x: 260, y: 196, scale: 1.2, motion: flickers(260, 196)),
  sketch(const [
    PenStroke(
      'M204 316C196 308 198 298 206 294L212 300L218 292L224 302L232 298C238 308'
      ' 234 318 226 322L210 322ZM240 326L248 318L254 326ZM186 328L192 320L200 328Z',
      width: 1.2,
      paper: true,
    ),
    PenStroke('M86 330L92 322L100 330ZM104 322L112 320L112 328Z', width: 1.1,
        paper: true),
  ]),
]);

final samsonPillars = scene([
  glow(180, 170, 140, .34),
], [
  sketch(const [
    PenStroke('M10 40L150 26L176 44L206 24L350 42L344 62L206 50L178 66L150 50'
        'L16 62Z', width: 1.4, paper: true),
    PenStroke.hatch('M14 46L148 34L176 52L206 34L346 48L342 58L206 46L178 62'
        'L150 46L18 58Z', 3.4, -50),
    PenStroke('M150 26L158 50M206 24L198 50', width: 1.4),
    PenStroke(
      'M60 80L74 74L82 88L68 94ZM262 90L276 82L284 98L270 102ZM310 110L322 106L326'
      ' 118L314 120ZM26 120L38 116L42 128L30 132Z',
      width: 1.2,
      paper: true,
    ),
  ], motion: const PenMotion(turns: 5, dx: 2, dy: 2)),
  sketch(const [
    PenStroke('M84 312L98 66L128 64L118 312Z', width: 1.4, paper: true),
    PenStroke('M242 312L232 64L262 66L276 312Z', width: 1.4, paper: true),
    PenStroke(
      'M106 68L96 310M116 66L108 310M242 66L254 310M252 66L266 310',
      width: .9,
      alpha: .55,
    ),
    PenStroke.hatch('M112 66L127 66L117 310L106 310Z', 3, -50),
    PenStroke.hatch('M250 66L261 66L274 310L262 310Z', 3, -50),
    PenStroke('M96 150L112 164L98 180L114 196M246 140L262 156L248 170L266 188',
        width: 1.6),
  ]),
  const PenFigure(floor, y: 6),
  ...person(armless, _samsonHead, 176, 320, scale: 1.76, nod: 0),
  sketch(const [
    PenStroke(
      'M160 188C146 184 132 186 120 192L112 184C126 172 146 168 166 174Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke(
      'M192 188C206 184 222 184 238 190L246 182C232 170 210 168 190 174Z',
      width: 1.3,
      paper: true,
    ),
    PenStroke('M120 192C114 196 108 194 108 188C108 184 110 183 112 184M238 190'
        'C244 194 250 192 250 186C250 182 248 181 246 182', width: 1.1,
        paper: true),
  ]),
  ...person(walks, hoodedHead, 40, 322, scale: .96, flip: true, nod: -10),
  ...person(walks, manHead, 324, 322, scale: .96, nod: -10),
  const PenFigure(stones, x: 60, y: 336, scale: 1.2),
]);

const _samsonHead = [
  ...manHead,
  PenStroke(
    'M-6 -13C-15 -13 -17 -2 -14 6C-18 14 -14 22 -18 30C-13 32 -8 28 -8 20C-5 12'
    ' -8 6 -6 0Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke.hatch('M-12 -8L-7 -6L-9 18L-14 28L-14 8Z', 1.8, -50, alpha: .6),
];

/// Ripe corn, moving together.
const _field = [
  PenFigure(wheat, x: 14, y: 268, motion: _breeze),
  PenFigure(wheat, x: 55, y: 272, motion: _breeze),
  PenFigure(wheat, x: 96, y: 276, motion: _breeze),
  PenFigure(wheat, x: 137, y: 268, motion: _breeze),
  PenFigure(wheat, x: 178, y: 272, motion: _breeze),
  PenFigure(wheat, x: 219, y: 276, motion: _breeze),
  PenFigure(wheat, x: 260, y: 268, motion: _breeze),
  PenFigure(wheat, x: 301, y: 272, motion: _breeze),
  PenFigure(wheat, x: 342, y: 276, motion: _breeze),
];

const _breeze = PenMotion(turns: 2, sway: .8, x: 180, y: 330);

final ruthGleaning = scene([
  glow(66, 90, 140, .4),
], [
  const PenFigure(sun, x: 66, y: 80),
  const PenFigure(sunRays,
      x: 66, y: 80, motion: PenMotion(sway: 14, x: 66, y: 80)),
  const PenFigure(hills),
  const PenFigure(farCity, x: 300, y: 224, scale: .5),
  ..._field,
  const PenFigure(ground, y: -6),
  ...person(leans, hoodedHead, 284, 308, scale: 1.4, flip: true, nod: 8),
  ...person(begs, womanHead, 132, 316, scale: 1.4, nod: 20),
  const PenFigure(wheat, x: 196, y: 288, scale: 1.1, turn: 50),
  const PenFigure(wheat, x: 24, y: 334),
  const PenFigure(wheat, x: 50, y: 328),
  const PenFigure(wheat, x: 76, y: 336),
  const PenFigure(wheat, x: 226, y: 330, scale: .8, turn: 78),
  const PenFigure(wheat, x: 330, y: 336),
]);

final samuelCalled = scene([
  glow(270, 90, 120, .5),
  glow(56, 220, 50, .3, turns: 6),
], [
  const PenFigure(room),
  const PenFigure(heavenlyRays, x: 280, y: 0, motion: pulse),
  const PenFigure(floor),
  const PenFigure(menorah, x: 58, y: 304, scale: 1.2),
  sketch(const [
    PenStroke('M100 34C104 100 96 200 102 298L150 298C142 200 150 100 144 34Z',
        width: 1.2, accent: true, paper: true, tint: .12),
    PenStroke('M116 34C120 120 112 220 118 298M130 34C134 120 126 220 134 298',
        width: .9, accent: true, alpha: .6),
  ]),
  const PenFigure(bed, x: 246, y: 316, scale: 1.4),
  ...person(kneels, childHead, 236, 298, scale: 1.24, nod: -28),
  sketch(const [
    PenStroke(
      'M252 298C270 286 310 284 334 296L334 300L250 300Z',
      width: 1.2,
      accent: true,
      paper: true,
      tint: .14,
    ),
  ]),
]);

final saulAnointed = scene([
  glow(180, 110, 140, .4),
], [
  const PenFigure(heavenlyRays, x: 196, y: -10, motion: pulse),
  const PenFigure(hills),
  const PenFigure(farCity, x: 80, y: 224, scale: .6),
  const PenFigure(ground),
  ...person(kneels, manHead, 232, 316, scale: 1.6, flip: true, nod: 14),
  ...person(reaches, elderHead, 122, 312, scale: 1.6, nod: 6),
  const PenFigure(hornBlown, x: 196, y: 188, scale: .9, turn: 50),
  sketch(const [
    PenStroke('M220 180C222 184 222 188 220 190M224 176C228 182 227 188 224 192'
        'M216 184C216 188 215 190 214 192', width: 1.1, accent: true),
  ]),
  ...person(stands, manHead, 304, 300, scale: .96, flip: true),
  ...person(stands, hoodedHead, 336, 306, scale: 1, flip: true),
  const PenFigure(donkey, x: 46, y: 312, scale: .8),
]);

final davidAnointed = scene([
  glow(196, 120, 140, .44),
], [
  const PenFigure(heavenlyRays, x: 200, y: -10, motion: pulse),
  const PenFigure(hills),
  const PenFigure(house, x: 310, y: 268, scale: .8),
  const PenFigure(ground),
  ...person(stands, manHead, 270, 300, scale: 1.04, flip: true, nod: 6),
  ...person(stands, hoodedHead, 304, 304, scale: 1.08, flip: true, nod: 6),
  ...person(stands, manHead, 340, 300, scale: 1.08, flip: true, nod: 6),
  ...person(kneels, _davidYoung, 214, 318, scale: 1.4, flip: true, nod: 12),
  ...person(reaches, elderHead, 110, 312, scale: 1.52, nod: 6),
  const PenFigure(hornBlown, x: 180, y: 196, scale: .9, turn: 50),
  sketch(const [
    PenStroke('M204 188C206 192 206 196 204 198M208 184C212 190 211 196 208 200',
        width: 1.1, accent: true),
  ]),
  const PenFigure(sheep, x: 44, y: 324, scale: 1.1),
  const PenFigure(sheepLying, x: 158, y: 332, scale: .9),
]);

const _davidYoung = [
  ...childHead,
  PenStroke('M-9 -5C-4 -9 2 -9 6 -6', width: 1.4, accent: true),
];

final davidDances = scene([
  glow(236, 190, 140, .36),
], [
  const PenFigure(farCity, x: 180, y: 226, scale: 1.7),
  const PenFigure(ground),
  ...person(walks, priestHead, 212, 312, scale: 1.04, flip: true),
  ...person(walks, priestHead, 326, 312, scale: 1.04, flip: true),
  const PenFigure(covenantArk, x: 268, y: 250, scale: 1.06),
  ...person(walks, priestHead, 220, 322, scale: 1.1, flip: true),
  ...person(walks, priestHead, 334, 322, scale: 1.1, flip: true),
  sketch(const [
    PenStroke('M196 232L350 232', width: 2),
  ]),
  ...person(raisesArms, kingHead, 116, 312,
      scale: 1.36, turn: -6, nod: -14,
      motion: const PenMotion(turns: 5, dy: 3, sway: 1.6, x: 116, y: 312)),
  ...person(commands, womanHead, 20, 318, scale: 1.1, nod: -10),
  const PenFigure(tambourine, x: 70, y: 208, scale: .9),
  const PenFigure(harp, x: 168, y: 326, scale: .7, turn: 14),
]);

final davidRepents = scene([
  glow(250, 90, 140, .42),
], [
  const PenFigure(room),
  const PenFigure(archWindow, x: 262, y: 168, scale: 1.7),
  const PenFigure(floor),
  const PenFigure(throne, x: 66, y: 304, scale: 1.1),
  ...person(begs, manHead, 164, 322, scale: 1.5, nod: 30),
  ...person(reaches, elderHead, 306, 312, scale: 1.44, flip: true, nod: 10),
  sketch(const [
    PenStroke(
      'M136 334L132 316L142 322L148 310L156 322L166 314L164 334Z',
      width: 1.1,
      accent: true,
      paper: true,
      tint: .2,
    ),
  ]),
  const PenFigure(harp, x: 106, y: 288, scale: .8),
]);
