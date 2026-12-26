import 'dart:ui';
import '../pen_drawing.dart';
import 'story_figures.dart';

const _grass = [
  PenStroke('M0 0L-4 -10M3 0L3 -12M6 -1L11 -9', width: 1, alpha: .8),
];

const _tree = [
  PenStroke(
    'M-7 0C-4 -16 -8 -28 -6 -42L-18 -58M8 0C5 -16 7 -28 8 -40L20 -56M0 -44L1'
    ' -62',
    width: 1.3,
  ),
  PenStroke.hatch('M-1 -2L6 -2L6 -40L0 -44Z', 2.6, -48),
];

const _leaves = [
  PenStroke(
    'M-36 -54C-54 -56 -54 -78 -38 -80C-40 -98 -18 -106 -8 -96C2 -110 28 -106'
    ' 30 -90C46 -94 58 -76 46 -66C54 -54 38 -44 28 -52C18 -42 4 -46 -2'
    ' -54C-12 -44 -28 -44 -36 -54Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-28 -74C-22 -82 -12 -82 -8 -76M8 -84C14 -92 24 -88 28 -80M4 -66C10 -72'
    ' 20 -72 24 -64',
    width: .9,
    alpha: .6,
  ),
  PenStroke.hatch(
    'M-42 -60L-10 -62L40 -64L36 -52L20 -50L0 -56L-20 -50L-34 -56Z',
    2.8,
    -40,
  ),
];

const _thorns = [
  PenStroke(
    'M-46 2C-44 -18 -30 -36 -8 -44C10 -50 26 -44 34 -32M-34 2C-34 -20 -14'
    ' -34 6 -32C26 -30 38 -16 42 0M-18 2C-22 -22 2 -52 24 -56M10 2C6 -20'
    ' 20 -40 46 -44M-46 -14C-30 -10 -8 -14 6 -26C18 -36 20 -46 18 -56',
    width: 1.2,
    alpha: .9,
  ),
  PenStroke(
    'M-42 -10L-49 -14M-36 -22L-42 -29M-24 -34L-26 -42M-8 -44L-10 -52M10 -47'
    'L12 -54M-30 -12L-36 -16M-20 -25L-21 -33M4 -32L4 -40M22 -28L27 -35'
    'M36 -14L43 -17M-17 -14L-24 -12M-8 -32L-15 -31M8 -47L3 -52M12 -18L6'
    ' -20M20 -33L15 -38M34 -42L34 -49M-30 -10L-29 -3M-8 -14L-6 -7M10 -31'
    'L16 -27',
    width: 1,
  ),
];

const _rocks = [
  PenStroke(
    'M0 0L4 -46L22 -74L30 -118L52 -132L74 -120L84 -84L104 -64L112 0Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M22 -74L42 -66L48 -34L40 0M30 -118L50 -100L56 -70L84 -84M48 -34L78 -40'
    'L92 -10M50 -100L74 -120',
    width: .9,
    alpha: .7,
  ),
  PenStroke.hatch(
    'M50 -100L74 -120L84 -84L104 -64L112 0L92 -8L78 -40L56 -70Z',
    3.4,
    -56,
    alpha: .45,
  ),
  PenStroke.hatch('M4 -44L22 -72L40 -66L46 -34L38 -2L2 -2Z', 5, -56, alpha: .3),
];

const _dusk = [
  PenStroke(
    'M46 48L52 48M49 44L49 52M216 40L222 40M219 36L219 44M150 92L155 92'
    'M152.5 88.5L152.5 95.5',
    width: .9,
    alpha: .7,
  ),
  PenStroke(
    'O98 30 1O176 58 1.1O20 98 .9O250 92 1O112 112 .9',
    solid: true,
    alpha: .6,
  ),
];

/// The shepherd with his flock.
const lostFlock = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5400),
  lights: [
    PenLight(
      Offset(292, 74),
      130,
      .28,
      from: .2,
      motion: PenMotion(turns: 2, fade: .2),
    ),
  ],
  figures: [
    PenFigure([PenStroke('O292 74 21', width: 1.2, accent: true, tint: .16)]),
    PenFigure(
      [
        PenStroke(
          'M292 42L292 32M316 51L323 44M324 74L334 74M316 98L323 105M292 106'
          'L292 116M268 98L261 105M260 74L250 74M268 51L261 44',
          width: 1,
          accent: true,
          alpha: .7,
        ),
      ],
      motion: PenMotion(turns: 1, sway: 9, x: 292, y: 74),
    ),
    PenFigure(
      [
        PenStroke(
          'M66 62C70 56 76 56 79 61C82 56 88 56 92 61M104 82C107 77 112 77'
          ' 114 81C117 77 122 77 125 81',
          width: 1.1,
          alpha: .75,
        ),
      ],
      motion: PenMotion(turns: 1, dx: 10, dy: 5),
    ),
    PenFigure(
      [
        PenStroke(
          'M0 196C40 170 90 168 134 188C190 158 262 158 310 182C330 178 346'
          ' 178 360 182',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M10 198L60 178L122 188L80 206Z', 4, 24, alpha: .3),
        PenStroke.hatch('M150 192L220 168L300 182L250 204Z', 4, 24, alpha: .3),
        PenStroke(
          'M0 246C70 214 170 212 240 226C290 236 330 236 360 230',
          width: 1.2,
          alpha: .75,
        ),
      ],
    ),
    PenFigure(_tree, x: 58, y: 232, scale: 1.05),
    PenFigure(
      _leaves,
      x: 58,
      y: 232,
      scale: 1.05,
      motion: PenMotion(turns: 2, sway: 1.2, x: 58, y: 190),
    ),
    PenFigure(sheepGrazing, x: 128, y: 230, scale: .7),
    PenFigure(sheep, x: 268, y: 238, scale: .74, flip: true),
    PenFigure(sheepLying, x: 316, y: 240, scale: .74, flip: true),
    PenFigure(
      [
        PenStroke(
          'M0 304C60 276 150 270 220 280C280 288 320 296 360 290',
          width: 1.4,
        ),
        PenStroke.hatch(
          'M10 306L110 282L220 288L350 296L280 314L120 312L40 318Z',
          4.4,
          -18,
          alpha: .34,
        ),
        PenStroke(
          'M24 330C80 320 150 334 210 326M244 332C284 324 316 332 346 326',
          width: .9,
          alpha: .4,
        ),
      ],
    ),
    PenFigure(shepherd, x: 186, y: 284, scale: 1.36),
    PenFigure(sheep, x: 106, y: 290, scale: 1.15),
    PenFigure(sheepGrazing, x: 268, y: 298, scale: 1.2),
    PenFigure(sheepLying, x: 42, y: 312, scale: 1.2),
    PenFigure(sheepLying, x: 156, y: 318, scale: 1.15, flip: true),
    PenFigure(_grass, x: 334, y: 296),
    PenFigure(_grass, x: 218, y: 312),
    PenFigure(_grass, x: 76, y: 322),
  ],
);

/// One sheep is missing.
const lostAlone = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5200),
  lights: [
    PenLight(
      Offset(76, 74),
      90,
      .2,
      from: .3,
      motion: PenMotion(turns: 2, fade: .2),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M72 58C82 58 90 50 88 38C104 46 104 72 82 76C72 78 66 72 64 66C67'
          ' 66 69 59 72 58Z',
          width: 1.1,
          accent: true,
          tint: .14,
        ),
      ],
    ),
    PenFigure(_dusk, motion: PenMotion(turns: 3, fade: .6)),
    PenFigure(
      [
        PenStroke(
          'M0 214C50 190 110 194 160 212C210 192 280 190 360 210',
          width: 1,
          alpha: .45,
        ),
        PenStroke.hatch('M8 216L60 198L140 208L90 226Z', 4, 24, alpha: .3),
      ],
    ),
    PenFigure(_rocks, x: 232, y: 286, scale: 1.5),
    PenFigure(_rocks, x: 66, y: 282, scale: .78, flip: true),
    PenFigure(
      [
        PenStroke(
          'M108 146C124 138 140 150 156 142C164 138 162 128 154 130M70 168'
          'C92 160 112 174 134 166M150 172C164 166 180 176 196 169C204'
          ' 165 201 156 194 158',
          width: .9,
          alpha: .4,
        ),
      ],
      motion: PenMotion(turns: 2, dx: 14, fade: .5),
    ),
    PenFigure(
      [
        PenStroke(
          'M0 286C60 276 130 288 190 284C250 280 310 288 360 282',
          width: 1.4,
        ),
        PenStroke.hatch(
          'M10 290L190 290L350 288L300 306L160 312L50 306Z',
          4.4,
          -18,
          alpha: .38,
        ),
        PenStroke(
          'M26 322C80 314 140 326 196 320M230 326C270 318 310 326 340 321',
          width: .9,
          alpha: .4,
        ),
        PenStroke(
          'M84 300C86 292 102 292 106 300ZM208 312C210 306 222 306 225 312Z',
          width: 1,
          paper: true,
        ),
      ],
    ),
    PenFigure(_thorns, x: 228, y: 288, scale: 1),
    PenFigure(sheepLying, x: 172, y: 292, scale: 1.7, flip: true),
    PenFigure(_grass, x: 40, y: 286),
    PenFigure(_grass, x: 122, y: 306),
  ],
);

const _lanternSwing = PenMotion(turns: 4, sway: 8, x: 213, y: 204);

/// The shepherd looks for it at night.
const lostSearch = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5400),
  lights: [
    PenLight(
      Offset(214, 228),
      130,
      .36,
      from: .4,
      motion: PenMotion(turns: 5, fade: .2),
    ),
    PenLight(Offset(60, 196), 34, .2, from: .5),
  ],
  figures: [
    PenFigure(_dusk, x: 100, motion: PenMotion(turns: 3, fade: .6)),
    PenFigure(
      _dusk,
      x: -20,
      y: -18,
      motion: PenMotion(turns: 2, phase: .4, fade: .6),
    ),
    PenFigure(
      [
        PenStroke(
          'M0 208C46 190 90 194 130 214C180 180 250 166 300 178C326 184 346'
          ' 186 360 184',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch(
          'M150 212L220 184L310 184L350 190L290 214L200 224Z',
          4,
          24,
          alpha: .3,
        ),
        // The fold with the others, left behind safe.
        PenStroke(
          'M22 200L22 178L40 164L58 178L58 198M18 181L40 162L62 181M34 198'
          'L34 186L46 186L46 197',
          width: 1,
          alpha: .75,
          paper: true,
        ),
        PenStroke(
          'M62 200L104 206M62 192L104 198M66 188L66 203M78 190L78 205M90 192'
          'L90 207M102 194L102 209',
          width: 1,
          alpha: .65,
        ),
      ],
    ),
    PenFigure(sheepLying, x: 76, y: 206, scale: .36),
    PenFigure(sheep, x: 94, y: 208, scale: .36),
    PenFigure(
      [
        PenStroke(
          'M0 262C60 262 110 276 170 292C230 304 300 292 360 268',
          width: 1.4,
        ),
        PenStroke.hatch(
          'M10 268L90 274L170 296L240 302L350 278L320 306L200 320L70 304Z',
          4.4,
          -18,
          alpha: .36,
        ),
        PenStroke(
          'M20 316C70 308 120 324 176 330M240 330C280 324 320 326 346 316',
          width: .9,
          alpha: .4,
        ),
      ],
    ),
    PenFigure(_thorns, x: 318, y: 288, scale: .8, flip: true),
    PenFigure(_rocks, x: 60, y: 276, scale: .42, flip: true),
    PenFigure(
      [
        PenStroke(
          'M132 294C132 250 130 214 133 178C134 162 152 162 151 177C151 182'
          ' 146 184 145 180',
          width: 1.6,
        ),
      ],
    ),
    PenFigure(walking, x: 172, y: 296, scale: 1.45),
    PenFigure(
      [
        PenStroke('M160 192C150 196 142 204 138 214L133 216', width: 1.4),
        PenStroke('O133 217 3.4', width: 1, paper: true),
      ],
    ),
    PenFigure(hoodedHead, x: 177, y: 168, scale: 1.4, turn: 4),
    PenFigure(lantern, x: 213, y: 204, scale: 1.45, motion: _lanternSwing),
    PenFigure(
      [
        PenStroke(
          'M238 222L250 219M236 238L247 243M226 252L232 262M206 252L202 261',
          width: 1,
          accent: true,
          alpha: .6,
        ),
      ],
      motion: PenMotion(turns: 5, fade: .5),
    ),
    PenFigure(_grass, x: 62, y: 286),
    PenFigure(_grass, x: 252, y: 312),
  ],
);

/// He finds it among the thorns.
const lostFound = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5400),
  lights: [
    PenLight(
      Offset(196, 236),
      150,
      .36,
      from: .45,
      motion: PenMotion(turns: 4, fade: .18),
    ),
  ],
  figures: [
    PenFigure(_dusk, motion: PenMotion(turns: 3, fade: .6)),
    PenFigure(
      _dusk,
      x: 120,
      y: 20,
      motion: PenMotion(turns: 2, phase: .4, fade: .6),
    ),
    PenFigure(_rocks, x: 262, y: 286, scale: 1.25),
    PenFigure(
      [
        PenStroke(
          'M0 220C50 196 120 200 180 214C206 208 232 206 262 210',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M10 222L70 202L150 212L90 230Z', 4, 24, alpha: .3),
        PenStroke(
          'M0 288C60 280 130 290 190 286C250 282 310 290 360 285',
          width: 1.4,
        ),
        PenStroke.hatch(
          'M10 292L190 292L350 290L300 310L160 316L50 308Z',
          4.4,
          -18,
          alpha: .38,
        ),
        PenStroke(
          'M26 326C80 318 140 330 196 324M230 328C270 320 310 328 340 323',
          width: .9,
          alpha: .4,
        ),
      ],
    ),
    PenFigure(_thorns, x: 272, y: 290, scale: 1.2),
    PenFigure(
      [
        PenStroke(
          'M30 292L92 296C96 290 104 292 102 298C100 303 94 302 93 299',
          width: 1.6,
        ),
      ],
    ),
    PenFigure(kneeling, x: 128, y: 296, scale: 1.6),
    PenFigure(hoodedHead, x: 136, y: 184, scale: 1.5, turn: 16),
    PenFigure(sheepLying, x: 220, y: 296, scale: 1.65, flip: true),
    PenFigure(
      [PenStroke('M188 234C196 232 204 234 210 240', width: 1, alpha: .6)],
    ),
    PenFigure(lantern, x: 62, y: 262, scale: 1.45),
    PenFigure(_grass, x: 324, y: 300),
    PenFigure(_grass, x: 180, y: 314),
  ],
);

/// He carries it home.
const lostHome = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5800),
  lights: [
    PenLight(
      Offset(180, 156),
      190,
      .4,
      from: .35,
      motion: PenMotion(turns: 2, fade: .15),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M104 196C104 94 256 94 256 196',
          width: 1.2,
          accent: true,
          tint: .13,
        ),
        PenStroke(
          'M180 104L180 82M218 114L228 94M142 114L132 94M246 142L264 128M114'
          ' 142L96 128M260 176L282 170M100 176L78 170',
          width: 1.1,
          accent: true,
          alpha: .75,
        ),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M199 104L204 86M161 104L156 86M234 126L247 110M126 126L113 110'
          'M256 158L275 148M104 158L85 148',
          width: .9,
          accent: true,
          alpha: .5,
        ),
      ],
      motion: PenMotion(turns: 2, fade: .6),
    ),
    PenFigure(
      [
        PenStroke(
          'M56 60C60 54 66 54 69 59C72 54 78 54 82 59M286 66C289 61 294 61'
          ' 296 65C299 61 304 61 307 65M262 44C265 40 269 40 271 43C273'
          ' 40 277 40 280 43',
          width: 1.1,
          alpha: .75,
        ),
      ],
      motion: PenMotion(turns: 1, dx: 9, dy: 5),
    ),
    PenFigure(
      [
        PenStroke(
          'M0 206C46 188 80 188 112 196C160 200 210 200 250 196C290 186 326'
          ' 188 360 200',
          width: 1,
          alpha: .6,
          paper: true,
        ),
        PenStroke.hatch('M8 208L60 192L106 198L70 216Z', 4, 24, alpha: .3),
        PenStroke(
          'M288 190L288 160L312 142L336 160L336 192M280 165L312 140L344 165'
          'M304 191L304 172L320 172L320 191',
          width: 1.1,
          alpha: .85,
          paper: true,
        ),
      ],
    ),
    PenFigure(_tree, x: 48, y: 210, scale: .8),
    PenFigure(
      _leaves,
      x: 48,
      y: 210,
      scale: .8,
      motion: PenMotion(turns: 2, sway: 1.2, x: 48, y: 178),
    ),
    PenFigure(
      [
        PenStroke(
          'M0 292C60 280 130 290 190 286C250 282 310 290 360 284',
          width: 1.4,
        ),
        PenStroke.hatch(
          'M10 296L190 292L350 290L300 312L160 318L50 312Z',
          4.4,
          -18,
          alpha: .34,
        ),
        PenStroke(
          'M26 330C80 322 140 334 196 328M230 332C270 324 310 332 340 327',
          width: .9,
          alpha: .4,
        ),
      ],
    ),
    PenFigure(sheepOnShoulders, x: 180, y: 290, scale: 1.62),
    PenFigure(carrying, x: 180, y: 290, scale: 1.62),
    PenFigure(armHolding, x: 180, y: 290, scale: 1.62),
    PenFigure(armHolding, x: 177, y: 290, scale: 1.62, flip: true),
    PenFigure(hoodedHead, x: 186, y: 146, scale: 1.55),
    PenFigure(sheep, x: 78, y: 296, scale: 1.25),
    PenFigure(sheep, x: 292, y: 294, scale: 1.25, flip: true),
    PenFigure(sheepLying, x: 118, y: 322, scale: 1.2),
    PenFigure(sheep, x: 28, y: 318, scale: 1.2),
    PenFigure(sheepLying, x: 250, y: 324, scale: 1.2, flip: true),
    PenFigure(_grass, x: 334, y: 306),
  ],
);
