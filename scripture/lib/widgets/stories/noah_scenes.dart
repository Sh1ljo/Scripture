import 'dart:ui';
import '../pen_drawing.dart';
import 'story_figures.dart';
import 'story_scenery.dart';

/// The finished ark; its origin is in the middle of the waterline.
const _ark = [
  PenStroke(
    'M-74 -44L-74 -84L74 -84L76 -46Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-73 -82L-40 -82L-42 -44L-73 -44Z', 3, -50),
  PenStroke(
    'M-90 -82L-64 -110L66 -110L92 -82L78 -80L60 -101L-58 -101L-76 -80Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke('M-90 -82L-64 -110L66 -110L92 -82Z', width: 1.3, paper: true),
  PenStroke(
    'M-80 -92L82 -92M-72 -101L74 -101M-44 -110L-52 -101M-14 -110L-20 -101M18'
    ' -110L22 -101M46 -110L52 -101M-62 -101L-70 -92M-32 -101L-38 -92M2'
    ' -101L4 -92M34 -101L40 -92M60 -101L68 -92M-54 -92L-62 -82M-20 -92'
    'L-24 -82M20 -92L24 -82M54 -92L62 -82',
    width: .8,
    alpha: .5,
  ),
  PenStroke.hatch('M8 -109L64 -109L88 -83L20 -83Z', 3.2, -50, alpha: .34),
  PenStroke(
    'M-28 -76L-14 -76L-14 -62L-28 -62ZM16 -76L30 -76L30 -62L16 -62ZM48 -76'
    'L62 -76L62 -62L48 -62Z',
    width: 1,
    paper: true,
    tint: .16,
  ),
  PenStroke(
    'M-21 -76L-21 -62M23 -76L23 -62M55 -76L55 -62',
    width: .8,
    alpha: .7,
  ),
  PenStroke(
    'M-122 -58C-112 -22 -98 6 -72 17L72 17C100 6 114 -22 124 -64C92 -42 62'
    ' -40 0 -40C-62 -40 -92 -42 -122 -58Z',
    width: 1.4,
    paper: true,
  ),
  PenStroke(
    'M-116 -42C-80 -26 -40 -26 0 -26C44 -26 84 -26 118 -46M-108 -24C-76 -12'
    ' -40 -12 0 -12C44 -12 80 -12 110 -28M-96 -4C-70 3 -40 3 0 3C44 3 70 3'
    ' 98 -6',
    width: .9,
    alpha: .65,
  ),
  PenStroke(
    'M-60 -40L-60 -27M-20 -40L-20 -27M30 -40L30 -27M70 -41L70 -29M-80 -23'
    'L-78 -13M-40 -26L-40 -13M8 -26L8 -13M52 -26L52 -13M-62 -11L-60 2'
    'M-16 -12L-16 2M34 -12L34 2M78 -13L76 1',
    width: .8,
    alpha: .4,
  ),
  PenStroke.hatch(
    'M-110 -28L-60 -20L60 -20L112 -34L94 0L70 15L-70 15L-94 0Z',
    3.2,
    -50,
  ),
];

const _elephant = [
  PenStroke(
    'M-14 -24L-13 -2L-3 -2L-2 -22M30 -30L31 -2L40 -2L40 -30',
    width: 1,
    alpha: .75,
    paper: true,
  ),
  PenStroke.hatch('M-14 -24L-13 -2L-3 -2L-2 -22Z', 2.4, -40, alpha: .6),
  PenStroke.hatch('M30 -30L31 -2L40 -2L40 -30Z', 2.4, -40, alpha: .6),
  PenStroke('M-45 -44C-51 -38 -51 -28 -49 -18L-46 -22', width: 1),
  PenStroke(
    'M-46 -30C-50 -52 -32 -68 -8 -67C6 -67 14 -65 20 -61C27 -73 44 -72 50 -60'
    'C56 -48 53 -38 53 -30C53 -19 56 -9 62 -8C66 -8 66 -12 65 -15L70 -14'
    'C72 -4 65 0 57 -2C47 -5 45 -17 43 -27C41 -31 38 -32 35 -31L26 -28L26'
    ' 0L11 0L10 -19C0 -16 -12 -16 -19 -19L-20 0L-36 0L-37 -20C-43 -22 -46'
    ' -25 -46 -30Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke.hatch('M-44 -34L-20 -26L12 -26L24 -30L24 -4L13 -4L10 -20L-20 -20'
    'L-22 -4L-34 -4L-36 -22Z', 2.8, -48),
  PenStroke(
    'M24 -61C10 -66 4 -52 9 -38C13 -28 26 -31 31 -42C34 -51 32 -58 24 -61Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke('M14 -56C11 -50 12 -42 16 -36', width: .8, alpha: .6),
  PenStroke(
    'M42 -35C46 -27 53 -26 58 -31C54 -32 50 -34 48 -39Z',
    width: 1,
    paper: true,
  ),
  PenStroke('O43 -52 1', solid: true),
  PenStroke('M52 -42L46 -41M53 -35L47 -34M54 -28L48 -26', width: .8, alpha: .6),
];

const _giraffe = [
  PenStroke(
    'M-20 -46L-18 -22L-21 0L-15 0L-12 -22L-10 -44M4 -46L5 -22L3 0L9 0L12 -22'
    'L14 -46',
    width: 1,
    alpha: .75,
    paper: true,
  ),
  PenStroke.hatch('M-20 -46L-18 -22L-21 0L-15 0L-12 -22L-10 -44Z', 2.4, -40,
      alpha: .6),
  PenStroke.hatch('M4 -46L5 -22L3 0L9 0L12 -22L14 -46Z', 2.4, -40, alpha: .6),
  PenStroke('M-31 -58C-37 -50 -36 -42 -37 -34L-34 -37', width: 1),
  PenStroke(
    'M-31 -52C-32 -64 -20 -68 -8 -69C2 -70 10 -76 14 -86L25 -122C26 -131 34'
    ' -135 41 -131L56 -120C59 -116 56 -112 52 -112L39 -112L29 -78C28 -64'
    ' 26 -54 20 -48L21 -22L19 0L13 0L12 -22L9 -42C0 -40 -12 -40 -19 -43'
    'L-22 -22L-24 0L-30 0L-29 -22L-32 -42Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-24 -60L-16 -62L-14 -54L-22 -52ZM-8 -64L0 -65L2 -56L-7 -55ZM8 -66L16'
    ' -72L20 -64L10 -57ZM-26 -48L-18 -48L-20 -44ZM-10 -50L-2 -51L-4 -44'
    'L-10 -45ZM6 -52L15 -56L15 -48L8 -46ZM16 -84L23 -86L23 -78L16 -77ZM20'
    ' -98L27 -99L26 -91L19 -90ZM24 -111L31 -112L30 -104L23 -103Z',
    width: .8,
    accent: true,
    tint: .2,
    alpha: .7,
  ),
  PenStroke(
    'M33 -133L31 -142M39 -132L39 -141M27 -128C22 -131 18 -130 17 -126C20 -124'
    ' 24 -123 26 -124',
    width: 1.1,
    paper: true,
  ),
  PenStroke('O31.5 -142.5 1.2O39 -141.5 1.2O41 -124 1', solid: true),
];

/// The ribs of the ark while it is being built.
const _ribs = [
  PenStroke('M-128 -4L-108 -4L-112 14L-124 14ZM96 -4L116 -4L112 14L100 14Z',
      width: 1.1, paper: true),
  PenStroke(
    'M-150 -92C-134 -40 -108 -12 -76 -8L84 -8C116 -14 138 -46 148 -100',
    width: 1.5,
  ),
  PenStroke(
    'M-122 -100C-110 -60 -94 -24 -70 -8M-86 -106C-78 -64 -68 -30 -52 -8M-48'
    ' -110C-44 -70 -38 -34 -28 -8M-8 -112C-6 -74 -4 -38 -2 -8M34 -112C32'
    ' -74 28 -36 22 -8M74 -110C70 -70 60 -32 46 -8M112 -106C104 -64 90 -26'
    ' 68 -8',
    width: 1.6,
    alpha: .85,
  ),
  PenStroke(
    'M-149 -88C-110 -76 -60 -74 -8 -74C50 -74 110 -78 146 -94L142 -78C108 -62'
    ' 50 -58 -8 -58C-60 -58 -106 -60 -143 -72Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-141 -68C-104 -56 -60 -54 -8 -54C44 -54 88 -56 116 -64L112 -48C84 -40'
    ' 44 -38 -8 -38C-58 -38 -98 -40 -131 -50Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-129 -46C-94 -36 -58 -34 -8 -34L48 -35L46 -19L-8 -18C-52 -18 -84 -20'
    ' -114 -30Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-126 -42L-60 -32L46 -33L45 -20L-60 -19L-110 -30Z', 3, -50),
  PenStroke.hatch('M-10 -72L60 -73L142 -90L140 -79L60 -62L-10 -60Z', 3.2, -50,
      alpha: .34),
  PenStroke(
    'M-84 -78L-83 -64M-48 -76L-48 -61M34 -76L33 -61M74 -78L72 -63M-88 -58L-85'
    ' -43M34 -56L32 -41M-60 -36L-58 -21M22 -36L21 -21',
    width: .9,
    alpha: .6,
  ),
];

const _ladder = [
  PenStroke('M0 0L22 -96M12 2L34 -94', width: 1.5),
  PenStroke(
    'M2 -10L14 -8M5 -24L17 -22M8 -38L20 -36M12 -52L24 -50M15 -66L27 -64M18'
    ' -80L30 -78',
    width: 1.2,
  ),
];

/// Swings a hammer; the raised arm of [commanding] without its cloak.
const _hammering = [
  PenStroke(
    'M-14 -5L-20 -1L-11 1L-6 -4M10 -5L12 0L21 0L16 -5',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-5 -79C-14 -74 -15 -56 -15 -40C-16 -26 -20 -14 -25 -5C-12 1 6 1 20 -4'
    'C17 -20 14 -40 12 -58C11 -68 9 -77 4 -80Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-14 -44C-6 -40 6 -40 13 -44M-14 -41C-6 -37 6 -37 13 -41',
    width: .9,
  ),
  PenStroke(
    'M-6 -37C-8 -24 -12 -14 -16 -5M2 -38C3 -24 2 -14 1 -3M8 -39C11 -26 13'
    ' -16 14 -6',
    width: .8,
    alpha: .6,
  ),
  PenStroke.hatch('M-14 -39L-6 -37L-14 -4L-23 -6Z', 2.6, -48),
  PenStroke(
    'M-6 -73C2 -64 14 -62 22 -68L36 -82L31 -87L18 -77C12 -73 6 -74 2 -79',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-4 -72L8 -67L20 -70L16 -65L4 -65Z', 2.2, -48),
];

/// The right hand and the hammer, held at the origin.
const _hammer = [
  PenStroke('M-6 4L16 -16', width: 1.8),
  PenStroke('M9 -20L15 -26L25 -16L19 -10Z', width: 1.2, paper: true),
  PenStroke.hatch('M9 -20L15 -26L25 -16L19 -10Z', 2, 20, alpha: .6),
  PenStroke('O0 0 3.2', width: 1, paper: true),
];

/// Noah builds.
const noahBuilding = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(54, 66),
      120,
      .28,
      from: .2,
      motion: PenMotion(turns: 2, fade: .2),
    ),
  ],
  figures: [
    PenFigure(sun, x: 54, y: 66),
    PenFigure(
      sunRays,
      x: 54,
      y: 66,
      motion: PenMotion(turns: 1, sway: 9, x: 54, y: 66),
    ),
    PenFigure(birds, x: 268, y: 58, motion: PenMotion(turns: 1, dx: 9, dy: 5)),
    PenFigure(
      [
        PenStroke(
          'M0 208C44 178 92 176 138 196C190 164 262 166 310 190C330 184 346 184'
          ' 360 188',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M8 210L60 186L124 196L84 214Z', 4, 24, alpha: .3),
        PenStroke.hatch('M160 198L226 174L300 190L250 212Z', 4, 24, alpha: .3),
      ],
    ),
    PenFigure(_ribs, x: 176, y: 260, scale: 1.08),
    PenFigure(
      [
        PenStroke(
          'M0 282C60 274 130 284 190 279C250 275 310 284 360 278',
          width: 1.4,
        ),
        PenStroke.hatch(
          'M10 286L190 283L350 283L300 302L160 308L50 302Z',
          4.4,
          -18,
          alpha: .36,
        ),
        PenStroke(
          'M26 330C80 322 140 334 196 328M236 334C276 326 312 334 340 329',
          width: .9,
          alpha: .4,
        ),
      ],
    ),
    PenFigure(_ladder, x: 60, y: 288, scale: 1.15),
    // Wood and shavings.
    PenFigure(
      [
        PenStroke(
          'M26 318L118 310L119 317L27 325ZM34 311L124 303L125 310L35 318Z',
          width: 1.1,
          paper: true,
        ),
        PenStroke.hatch('M27 319L118 311L119 317L27 325Z', 2.6, -50),
        PenStroke('O30 321 2.6O38 314 2.6', width: .9, paper: true),
        PenStroke(
          'M146 316C150 310 156 314 152 318M168 322C174 317 178 323 173 325'
          'M302 312C307 306 313 311 308 315',
          width: 1,
          accent: true,
          alpha: .8,
        ),
      ],
    ),
    PenFigure(_hammering, x: 204, y: 304, scale: 1.4),
    PenFigure(elderHead, x: 208, y: 182, scale: 1.4, turn: -6),
    PenFigure(
      _hammer,
      x: 252,
      y: 184,
      scale: 1.4,
      motion: PenMotion(turns: 9, sway: 14, x: 252, y: 184),
    ),
    // A son carries a beam.
    PenFigure(walking, x: 306, y: 306, scale: 1.06, flip: true),
    PenFigure(manHead, x: 303, y: 214, scale: 1.06, flip: true),
    PenFigure(
      [
        PenStroke('M238 234L356 206L358 214L240 242Z', width: 1.2, paper: true),
        PenStroke.hatch('M240 236L356 209L358 214L240 242Z', 2.6, -60),
        PenStroke('O279 230 3', width: 1, paper: true),
      ],
    ),
    PenFigure(grass, x: 20, y: 292),
    PenFigure(grass, x: 344, y: 318),
  ],
);

/// Two by two.
const noahAnimals = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5800),
  lights: [PenLight(Offset(262, 176), 90, .3, from: .5)],
  figures: [
    PenFigure(clouds, y: -22, motion: PenMotion(turns: 1, dx: 7)),
    PenFigure(
      [
        PenStroke(
          'M0 196C40 176 90 178 130 192C150 184 170 182 190 186',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M4 198L50 182L118 190L78 206Z', 4, 24, alpha: .3),
      ],
    ),
    PenFigure(_ark, x: 262, y: 212, scale: 1.14),
    PenFigure(
      [
        PenStroke(
          'M0 240C60 222 140 226 200 232C260 236 320 230 360 226',
          width: 1.4,
          paper: true,
        ),
        // The door and the ramp.
        PenStroke(
          'M236 224L236 178L282 178L282 224Z',
          width: 1.2,
          paper: true,
          tint: .22,
        ),
        PenStroke('M230 178L230 172L288 172L288 178Z', width: 1.1, paper: true),
        PenStroke(
          'M237 222L282 222L250 262L188 262Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M230 229L276 229M221 238L269 238M211 246L262 246M200 254L256 254',
          width: .9,
          alpha: .7,
        ),
      ],
    ),
    PenFigure(_giraffe, x: 132, y: 246, scale: .94),
    PenFigure(_giraffe, x: 88, y: 252, scale: .98),
    PenFigure(sheep, x: 236, y: 236, scale: .8),
    PenFigure(sheep, x: 210, y: 256, scale: .86),
    PenFigure(
      [
        PenStroke(
          'M0 290C70 276 140 270 200 276C260 280 320 276 360 270',
          width: 1.3,
          alpha: .85,
        ),
        PenStroke.hatch(
          'M10 292L120 278L200 280L350 276L280 292L140 298L40 302Z',
          4.4,
          -18,
          alpha: .34,
        ),
      ],
    ),
    PenFigure(_elephant, x: 142, y: 304, scale: 1.04),
    PenFigure(_elephant, x: 48, y: 314, scale: 1.1),
    PenFigure(standing, x: 304, y: 300, scale: 1.28, flip: true),
    PenFigure(elderHead, x: 300, y: 189, scale: 1.28, flip: true),
    PenFigure(
      [
        PenStroke(
          'M20 334C80 326 150 338 214 332M250 330C290 324 320 332 346 327',
          width: .9,
          alpha: .4,
        ),
      ],
    ),
    PenFigure(dove, x: 96, y: 92, scale: .5, motion: PenMotion(dx: 8, dy: 5)),
    PenFigure(dove, x: 138, y: 76, scale: .5, motion: PenMotion(dx: 8, dy: 5)),
    PenFigure(grass, x: 338, y: 306),
    PenFigure(grass, x: 226, y: 316),
  ],
);

const _floatingArk = PenMotion(
  turns: 3,
  tilt: -4,
  sway: 3,
  dy: 5,
  x: 180,
  y: 230,
);

const _swell = [
  PenStroke(
    'M-30 0C10 -22 50 -20 84 0C120 -22 168 -24 204 0C240 -20 286 -22 318 0C340'
    ' -12 366 -16 396 -4L396 60L-30 60Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-10 8C20 -6 50 -6 76 8M104 9C134 -6 166 -8 194 8M222 9C250 -4 284 -6 308'
    ' 8',
    width: .9,
    alpha: .55,
  ),
  PenStroke.hatch(
    'M-20 12L30 -4L84 14L150 -2L204 14L270 -2L318 14L380 4L380 26L-20 28Z',
    4,
    -30,
    alpha: .36,
  ),
];

/// Forty days and forty nights.
const noahFlood = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5400),
  lights: [
    PenLight(
      Offset(180, 160),
      110,
      .24,
      from: .5,
      motion: PenMotion(turns: 5, fade: .2),
    ),
  ],
  figures: [
    PenFigure(clouds, motion: PenMotion(turns: 1, dx: 6)),
    PenFigure(rain, motion: PenMotion.fall(-28, 98, turns: 11)),
    PenFigure(
      rain,
      x: 18,
      y: 26,
      motion: PenMotion.fall(-28, 98, turns: 11, phase: .33),
    ),
    PenFigure(
      rain,
      x: -14,
      y: 50,
      motion: PenMotion.fall(-28, 98, turns: 11, phase: .66),
    ),
    // The last mountain tops.
    PenFigure(
      [
        PenStroke(
          'M-4 236L22 200L38 212L54 192L84 236ZM300 236L324 204L340 214L366 190'
          'L366 236Z',
          width: 1.1,
          alpha: .6,
          paper: true,
        ),
        PenStroke.hatch('M22 202L38 214L54 194L82 236L30 236Z', 3.4, -56,
            alpha: .34),
        PenStroke.hatch('M324 206L340 216L364 194L364 236L330 236Z', 3.4, -56,
            alpha: .34),
      ],
    ),
    PenFigure(
      _swell,
      y: 224,
      motion: PenMotion(turns: 3, dx: 12, dy: 4),
    ),
    PenFigure(_ark, x: 180, y: 230, scale: 1.12, motion: _floatingArk),
    PenFigure(
      _swell,
      x: -20,
      y: 252,
      motion: PenMotion(turns: 3, phase: .4, dx: 14, dy: 5),
    ),
    PenFigure(
      _swell,
      x: 14,
      y: 288,
      motion: PenMotion(turns: 3, phase: .75, dx: 16, dy: 5),
    ),
    PenFigure(
      [
        PenStroke(
          'M20 330C60 322 100 334 150 328M200 334C240 326 290 336 340 328',
          width: 1,
          alpha: .5,
        ),
      ],
      motion: PenMotion(turns: 3, dx: 10),
    ),
  ],
);

const _oliveBranch = [
  PenStroke('M0 0C8 4 16 6 26 6', width: 1.2),
  PenStroke(
    'M6 3C8 -4 14 -6 18 -5C16 0 12 3 6 3ZM14 6C16 0 22 -2 27 -1C25 4 20 7 14 6Z'
    'M8 4C8 10 12 13 17 13C16 8 13 5 8 4ZM26 6C30 3 35 3 38 6C34 9 30 9 26 6Z',
    width: 1,
    accent: true,
    paper: true,
    tint: .24,
  ),
];

/// The dove brings an olive leaf.
const noahDove = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5400),
  lights: [
    PenLight(
      Offset(112, 108),
      150,
      .36,
      from: .3,
      motion: PenMotion(turns: 2, fade: .2),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M-6 40C16 26 44 30 54 42C72 28 98 30 106 44M10 60C24 52 44 54 52 62',
          width: 1,
          alpha: .45,
        ),
        PenStroke(
          'M112 34L112 20M150 44L158 32M74 44L66 32M182 76L196 70M42 76L28 70'
          'M192 112L208 112M32 112L16 112',
          width: 1,
          accent: true,
          alpha: .55,
        ),
      ],
      motion: PenMotion(turns: 2, dx: 4, fade: .3),
    ),
    // Water, and the first mountains.
    PenFigure(
      [
        PenStroke(
          'M0 236L36 206L58 220L92 188L132 228L152 216L176 236',
          width: 1.1,
          alpha: .6,
        ),
        PenStroke.hatch('M92 190L132 230L100 236L70 236L84 212Z', 3.4, -56,
            alpha: .34),
        PenStroke('M0 238C70 234 140 240 230 237', width: 1.2, alpha: .8),
        PenStroke(
          'M14 256C40 251 62 260 92 255M118 266C146 261 170 270 200 265M10 286'
          'C44 280 80 290 116 284M140 300C168 295 190 303 214 298M24 318C60'
          ' 311 100 322 146 315',
          width: 1,
          alpha: .45,
        ),
      ],
    ),
    // The wall of the ark with its window.
    PenFigure(
      [
        PenStroke('M200 -10L372 -10L372 354L212 354Z', width: 1.4, paper: true),
        PenStroke(
          'M190 34L372 12M202 62L372 44M203 118L226 116M205 164L228 163M207 210'
          'L228 209M210 292L372 292M211 322L372 324M338 104L372 102M340 156'
          'L372 155M340 208L372 208',
          width: .9,
          alpha: .55,
        ),
        PenStroke.hatch('M202 40L226 38L230 350L212 350Z', 4, -50, alpha: .34),
        PenStroke.hatch('M202 -8L370 -8L370 12L204 32Z', 3.6, 70, alpha: .4),
        PenStroke(
          'M228 256L228 92L338 88L340 256Z',
          width: 1.3,
          paper: true,
          tint: .08,
        ),
        PenStroke(
          'M220 262L220 84L346 80L348 262',
          width: 1.2,
          alpha: .85,
        ),
        PenStroke.hatch('M230 94L336 90L336 112L230 118Z', 3.6, -50, alpha: .4),
      ],
    ),
    // Noah holds out his hand.
    PenFigure(seated, x: 288, y: 262, scale: 2.3, flip: true),
    PenFigure(elderHead, x: 282, y: 158, scale: 1.9, flip: true, turn: 4),
    PenFigure(
      [
        PenStroke(
          'M284 214C258 214 222 200 196 182L186 194C208 218 246 240 282 244',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch('M282 218L240 208L206 192L194 194L240 226L278 240Z',
            3, -48),
        PenStroke(
          'M196 182C186 176 176 172 166 172C162 172 162 176 166 177L174 179'
          'C168 180 162 181 162 184C168 190 178 194 186 194',
          width: 1.1,
          paper: true,
        ),
        PenStroke('M214 262L354 262L354 274L212 274Z', width: 1.3, paper: true),
        PenStroke.hatch('M214 266L354 266L354 274L212 274Z', 3, -50),
      ],
    ),
    PenFigure(
      dove,
      x: 92,
      y: 118,
      scale: 1.35,
      motion: PenMotion(turns: 3, dx: 7, dy: 6),
    ),
    PenFigure(
      _oliveBranch,
      x: 130,
      y: 112,
      scale: 1.1,
      motion: PenMotion(turns: 3, dx: 7, dy: 6),
    ),
  ],
);

/// The rainbow.
const noahRainbow = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 6000),
  lights: [
    PenLight(
      Offset(180, 150),
      190,
      .34,
      from: .5,
      motion: PenMotion(turns: 2, fade: .2),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M14 232C14 130 88 48 180 48C272 48 346 130 346 232'
          'L328 232C328 140 262 66 180 66C98 66 32 140 32 232Z',
          width: 1.3,
          accent: true,
          tint: .26,
        ),
        PenStroke(
          'M32 232C32 140 98 66 180 66C262 66 328 140 328 232'
          'L310 232C310 150 252 84 180 84C108 84 50 150 50 232Z',
          width: 1.1,
          accent: true,
          tint: .16,
        ),
        PenStroke(
          'M50 232C50 150 108 84 180 84C252 84 310 150 310 232'
          'L294 232C294 159 243 100 180 100C117 100 66 159 66 232Z',
          width: 1.1,
          accent: true,
          tint: .08,
        ),
      ],
      motion: PenMotion(turns: 2, fade: .22),
    ),
    PenFigure(birds, x: 96, y: 112, motion: PenMotion(turns: 1, dx: 9, dy: 5)),
    PenFigure(
      dove,
      x: 252,
      y: 106,
      scale: .56,
      flip: true,
      motion: PenMotion(turns: 2, dx: 9, dy: 6),
    ),
    // The ark has come to rest on the mountain.
    PenFigure(
      [
        PenStroke(
          'M-6 238C26 214 60 206 88 210L112 196L250 192L280 206C312 204 340 214'
          ' 366 236L366 300L-6 300Z',
          width: 1.2,
          alpha: .8,
          paper: true,
        ),
        PenStroke.hatch('M20 230L86 212L112 200L100 236L40 246Z', 4, -56,
            alpha: .34),
        PenStroke.hatch('M250 196L282 208L330 216L300 240L262 232Z', 4, -56,
            alpha: .34),
      ],
    ),
    PenFigure(_ark, x: 180, y: 200, scale: .74, turn: -3),
    PenFigure(
      [
        PenStroke(
          'M84 224C120 208 150 216 180 212C214 208 244 216 280 220',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M0 292C60 276 130 284 190 278C250 274 310 284 370 276L370 360L-10 360L-10 292Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch(
          'M10 294L120 284L200 282L350 282L290 300L150 306L50 304Z',
          4.4,
          -18,
          alpha: .34,
        ),
        PenStroke(
          'M26 330C80 322 140 334 196 328M236 334C276 326 312 334 340 329',
          width: .9,
          alpha: .4,
        ),
      ],
    ),
    PenFigure(kneeling, x: 114, y: 302, scale: 1.1),
    PenFigure(elderHead, x: 120, y: 224, scale: 1.05, turn: -16),
    PenFigure(maryKneeling, x: 56, y: 308, scale: 1.02),
    PenFigure(womanHead, x: 60, y: 235, scale: 1.02, turn: -10),
    PenFigure(standing, x: 316, y: 304, scale: 1.02, flip: true),
    PenFigure(manHead, x: 313, y: 215, scale: 1.02, flip: true, turn: 12),
    PenFigure(standing, x: 280, y: 308, scale: 1, flip: true),
    PenFigure(womanHead, x: 277, y: 221, scale: .96, flip: true, turn: 12),
    PenFigure(sheep, x: 210, y: 304, scale: 1),
    PenFigure(sheepGrazing, x: 178, y: 322, scale: 1.05, flip: true),
    PenFigure(grass, x: 26, y: 322),
    PenFigure(grass, x: 246, y: 326),
    PenFigure(grass, x: 340, y: 320),
  ],
);
