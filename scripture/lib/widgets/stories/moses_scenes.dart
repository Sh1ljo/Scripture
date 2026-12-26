import 'dart:ui';
import '../pen_drawing.dart';
import 'story_figures.dart';
import 'story_scenery.dart';

const _reeds = [
  PenStroke(
    'M0 0C2 -30 4 -56 2 -88M10 2C10 -26 14 -48 18 -72M-10 2C-12 -24 -14 -46 -20'
    ' -66',
    width: 1.2,
  ),
  PenStroke(
    'M-1 -88C-2 -96 -1 -104 2 -108C5 -104 6 -96 4 -88ZM16 -72C16 -80 18 -88 21'
    ' -91C24 -86 23 -78 20 -71ZM-22 -66C-25 -74 -25 -80 -23 -84C-19 -80 -18'
    ' -73 -18 -66Z',
    width: 1.1,
    paper: true,
    tint: .12,
  ),
  PenStroke(
    'M4 2C10 -20 22 -38 36 -46C28 -30 16 -14 10 2ZM-4 2C-10 -18 -22 -32 -36'
    ' -38C-28 -24 -16 -10 -10 2ZM2 0C-2 -26 -8 -44 -16 -56C-6 -46 4 -26 6 0Z',
    width: 1,
    paper: true,
  ),
  PenStroke.hatch('M6 0L18 -24L32 -42L16 -14L10 2Z', 2, 20),
  PenStroke.hatch('M-6 0L-18 -20L-32 -34L-16 -10L-10 2Z', 2, -20),
];

/// The child in the basket; the origin is on the water.
const _basket = [
  PenStroke(
    'M-34 -20C-40 -46 -20 -56 -4 -54C-14 -44 -18 -32 -16 -18Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-37 -30C-30 -28 -22 -28 -17 -28M-34 -42C-28 -39 -20 -38 -14 -40M-28 -21'
    'C-32 -34 -24 -48 -10 -54',
    width: .8,
    alpha: .6,
  ),
  PenStroke(
    'M-14 -20C-12 -32 4 -36 16 -33C28 -31 34 -26 36 -18Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M0 -33C4 -28 4 -24 2 -19M14 -33C18 -28 18 -24 16 -19',
    width: .8,
    alpha: .7,
  ),
  PenStroke(
    'M-18 -20C-22 -28 -16 -36 -8 -34C-1 -32 1 -24 -4 -19Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M-14 -27C-13 -26 -12 -26 -11 -27M-8 -26C-7 -25 -6 -25 -5 -26M-11 -22'
    'L-9 -22',
    width: .8,
  ),
  PenStroke(
    'M-40 -20C-22 -16 24 -16 42 -20C42 -4 32 6 20 8L-18 8C-32 6 -40 -6 -40 -20Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-39 -12C-20 -8 22 -8 41 -12M-34 -3C-18 1 20 1 36 -3',
    width: .9,
    alpha: .7,
  ),
  PenStroke(
    'M-32 -18L-28 -10M-22 -17L-20 -9M-12 -17L-10 -8M-2 -17L-1 -8M8 -17L8 -8'
    'M18 -17L17 -8M28 -18L26 -9M-28 -10L-24 0M-16 -8L-14 1M-4 -8L-4 1M10 -8'
    'L9 1M22 -9L19 1M32 -10L28 -1',
    width: .8,
    alpha: .55,
  ),
  PenStroke.hatch('M4 -16L41 -19L36 -4L20 7L0 7Z', 2.6, -50, alpha: .4),
];

/// The daughter of Pharaoh, facing right.
const _princessHead = [
  PenStroke(
    'M-3 -10C3 -11 7 -7 7 -2L9 2L7 3C7 7 4 10 0 9C-4 8 -6 4 -6 -2Z',
    width: 1,
    paper: true,
  ),
  PenStroke('M2 -1L6 -1M4 6L6 6M2 -4C3 -5 5 -5 6 -4', width: .8),
  PenStroke(
    'M7 -6C5 -16 -10 -17 -14 -7C-16 2 -14 12 -15 22L-2 21C-3 12 -6 4 -5 -3C-3'
    ' -5 2 -7 7 -6Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M4 -8L-6 -14L-13 -6L-14 21L-3 20L-6 0Z', 1.8, 84,
      width: .8, alpha: .6),
  PenStroke(
    'M8 -8C2 -11 -8 -11 -14 -7L-14 -3C-8 -7 2 -7 8 -4Z',
    width: .9,
    accent: true,
    paper: true,
    tint: .3,
  ),
];

/// Moses is found in the river.
const mosesBasket = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(196, 236),
      120,
      .32,
      from: .5,
      motion: PenMotion(turns: 3, fade: .2),
    ),
    PenLight(Offset(82, 62), 90, .22, from: .2),
  ],
  figures: [
    PenFigure(sun, x: 82, y: 62, scale: .9),
    PenFigure(
      sunRays,
      x: 82,
      y: 62,
      scale: .9,
      motion: PenMotion(turns: 1, sway: 9, x: 82, y: 62),
    ),
    PenFigure(
      [
        PenStroke(
          'M128 178L186 104L244 178ZM222 178L262 128L306 178Z',
          width: 1.1,
          alpha: .7,
          paper: true,
        ),
        PenStroke('M186 104L206 178M262 128L276 178', width: .9, alpha: .6),
        PenStroke.hatch('M186 106L242 178L206 178Z', 3.4, -56, alpha: .4),
        PenStroke.hatch('M262 130L304 178L276 178Z', 3.4, -56, alpha: .4),
        PenStroke(
          'M0 180C50 172 100 182 160 178C230 174 300 182 360 176',
          width: 1.1,
          alpha: .7,
        ),
      ],
    ),
    PenFigure(palm, x: 326, y: 184, scale: .78, flip: true),
    PenFigure(
      palmLeaves,
      x: 326,
      y: 184,
      scale: .78,
      flip: true,
      motion: PenMotion(turns: 2, sway: 1.6, x: 318, y: 112),
    ),
    PenFigure(
      [
        PenStroke(
          'M0 212C40 208 80 214 120 210M150 200C200 196 240 204 290 199M96 230'
          'C126 226 146 232 170 229',
          width: .9,
          alpha: .45,
        ),
      ],
      motion: PenMotion(turns: 2, dx: 6),
    ),
    // His sister keeps watch.
    PenFigure(standing, x: 46, y: 262, scale: .82),
    PenFigure(womanHead, x: 51, y: 190, scale: .86),
    PenFigure(
      _reeds,
      x: 28,
      y: 284,
      scale: 1.12,
      motion: PenMotion(turns: 2, sway: 1.4, x: 28, y: 284),
    ),
    PenFigure(
      _reeds,
      x: 72,
      y: 294,
      scale: .86,
      flip: true,
      motion: PenMotion(turns: 2, phase: .2, sway: 1.6, x: 72, y: 294),
    ),
    PenFigure(
      _reeds,
      x: 142,
      y: 250,
      scale: .78,
      motion: PenMotion(turns: 2, phase: .4, sway: 1.6, x: 142, y: 250),
    ),
    // The bank.
    PenFigure(
      [
        PenStroke(
          'M212 312C232 296 262 290 300 288C324 286 344 286 370 284L370 354L190'
          ' 354C194 338 200 322 212 312Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch('M222 312L300 292L360 290L350 312L280 322L214 334Z',
            4.4, -18,
            alpha: .36),
      ],
    ),
    PenFigure(kneeling, x: 288, y: 306, scale: 1.42, flip: true),
    PenFigure(_princessHead, x: 282, y: 206, scale: 1.4, flip: true, turn: -16),
    PenFigure(
      _basket,
      x: 172,
      y: 292,
      scale: 1.22,
      motion: PenMotion(turns: 3, sway: 2.4, dy: 2, x: 172, y: 292),
    ),
    PenFigure(
      [
        PenStroke(
          'M118 306C140 300 160 310 182 305C198 302 208 306 218 304M98 322C126'
          ' 316 150 326 186 320M10 306C34 301 56 310 84 305M30 330C70 324 110'
          ' 336 156 329',
          width: 1,
          alpha: .6,
        ),
      ],
      motion: PenMotion(turns: 3, dx: 5),
    ),
    PenFigure(grass, x: 340, y: 306),
  ],
);

const _flames = [
  PenStroke(
    'M-52 -20C-74 -50 -62 -82 -46 -104C-46 -86 -38 -80 -32 -88C-34 -112 -22'
    ' -136 -4 -156C-6 -136 6 -126 14 -138C30 -118 34 -100 32 -84C40 -86 46'
    ' -94 46 -104C66 -80 72 -48 52 -20C30 -6 -30 -6 -52 -20Z',
    width: 1.3,
    accent: true,
    tint: .2,
  ),
  PenStroke(
    'M-30 -22C-44 -46 -34 -66 -24 -80C-20 -66 -12 -66 -8 -76C-12 -94 -2 -108 6'
    ' -116C6 -98 18 -92 18 -74C24 -72 28 -78 30 -84C42 -60 40 -40 30 -22C12'
    ' -12 -14 -12 -30 -22Z',
    width: 1.1,
    accent: true,
    tint: .16,
  ),
];

const _bush = [
  PenStroke(
    'M-4 0C-4 -20 -10 -34 -28 -52M4 0C6 -24 14 -40 32 -56M0 0C0 -30 -2 -56 2'
    ' -92M-6 -26C-20 -32 -32 -34 -46 -34M8 -28C22 -34 34 -36 46 -34M-1 -54C-10'
    ' -66 -16 -74 -20 -88M1 -60C10 -70 18 -78 22 -90',
    width: 1.5,
  ),
  PenStroke(
    'M-28 -52C-36 -54 -40 -60 -38 -66C-30 -66 -26 -60 -28 -52ZM-46 -34C-54 -32'
    ' -60 -36 -62 -42C-54 -44 -48 -40 -46 -34ZM32 -56C32 -64 38 -70 46 -70C46'
    ' -62 40 -56 32 -56ZM46 -34C50 -40 58 -42 64 -38C60 -32 52 -30 46 -34ZM2'
    ' -92C-4 -98 -4 -106 2 -112C8 -106 8 -98 2 -92ZM-20 -88C-28 -90 -32 -96'
    ' -30 -104C-22 -102 -18 -96 -20 -88ZM22 -90C22 -98 28 -104 34 -104C34 -96'
    ' 30 -90 22 -90ZM-18 -42C-26 -44 -28 -50 -26 -54C-20 -52 -17 -48 -18 -42Z'
    'M20 -44C20 -50 24 -56 30 -56C30 -50 26 -46 20 -44ZM-10 -66C-16 -66 -20'
    ' -70 -20 -76C-14 -76 -10 -72 -10 -66ZM11 -70C10 -76 14 -82 20 -82C20 -76'
    ' 16 -72 11 -70Z',
    width: 1,
    paper: true,
  ),
];

/// The bush burns and does not burn up.
const mosesBush = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(256, 208),
      170,
      .46,
      from: .4,
      motion: PenMotion(turns: 5, fade: .22),
    ),
  ],
  figures: [
    PenFigure(starsB, motion: PenMotion(turns: 2, phase: .4, fade: .6)),
    PenFigure(
      [
        // The mountain of God.
        PenStroke(
          'M-6 232L44 150L70 164L122 74L152 104L170 92L222 170L246 158L300 210'
          'L366 226L366 260L-6 260Z',
          width: 1.2,
          alpha: .75,
          paper: true,
        ),
        PenStroke(
          'M122 74L134 124L118 156L136 200M70 164L78 196M170 92L176 130L196 168'
          'L190 204',
          width: .9,
          alpha: .5,
        ),
        PenStroke.hatch(
          'M122 78L150 106L170 96L222 172L240 200L190 214L176 132L134 126Z',
          4,
          -56,
          alpha: .34,
        ),
        PenStroke.hatch('M44 154L70 166L78 196L50 226L10 226Z', 4, -56,
            alpha: .3),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M0 262C60 254 130 268 190 272C250 278 310 276 370 270L370 354L-10 354'
          'L-10 262Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch(
          'M10 266L120 266L200 280L350 278L300 298L160 306L50 292Z',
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
    PenFigure(rocks, x: 306, y: 280, scale: .5),
    PenFigure(
      [
        PenStroke(
          'M256 82L256 64M304 98L314 82M208 98L198 82M334 140L350 130M178 140'
          'L164 132M340 194L356 196',
          width: 1,
          accent: true,
          alpha: .6,
        ),
      ],
      motion: PenMotion(turns: 5, fade: .5),
    ),
    PenFigure(
      _flames,
      x: 256,
      y: 288,
      scale: 1.18,
      motion: PenMotion(turns: 6, sway: 1.8, x: 256, y: 288),
    ),
    PenFigure(_bush, x: 256, y: 284, scale: 1.12),
    PenFigure(sheep, x: 28, y: 280, scale: .84),
    PenFigure(sheepGrazing, x: 58, y: 292, scale: .9, flip: true),
    PenFigure(maryKneeling, x: 130, y: 306, scale: 1.42),
    PenFigure(elderHead, x: 138, y: 203, scale: 1.42, turn: 12),
    // His staff and his sandals.
    PenFigure(
      [
        PenStroke(
          'M20 322L136 316C142 310 150 312 148 318C146 324 140 322 139 319',
          width: 1.6,
        ),
        PenStroke(
          'M172 321L200 320L201 324L173 325ZM208 331L236 329L237 333L209 335Z',
          width: 1.1,
          paper: true,
        ),
        PenStroke(
          'M174 321C172 313 177 308 181 313M181 321C182 311 190 311 194 320M210'
          ' 331C208 323 213 318 217 323M217 331C218 321 226 320 230 329',
          width: 1.2,
        ),
      ],
    ),
    PenFigure(grass, x: 334, y: 304),
  ],
);

/// People on the move, from behind.
const _wanderer = [
  PenStroke(
    'M-9 -73C-18 -64 -20 -36 -24 -4C-10 1 12 1 24 -4C20 -36 18 -64 9 -73Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-8 -40C-10 -26 -12 -14 -14 -3M1 -42C2 -26 2 -12 2 0M9 -40C11 -26 13 -14'
    ' 14 -3M-19 -44C-8 -40 8 -40 19 -44',
    width: .8,
    alpha: .6,
  ),
  PenStroke.hatch('M2 -68L12 -66L18 -44L23 -5L8 -1L4 -40Z', 2.6, -48),
  PenStroke(
    'M-10 -72C-15 -84 -12 -99 0 -100C12 -99 15 -84 10 -72C5 -67 -5 -67 -10 -72Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke('M-6 -97C-9 -88 -9 -78 -6 -70M5 -97C9 -88 9 -78 5 -70',
      width: .8, alpha: .6),
];

const _bundle = [
  PenStroke(
    'M-18 -104C-22 -116 -10 -124 2 -122C16 -122 22 -112 17 -102C8 -96 -10 -97'
    ' -18 -104Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .16,
  ),
  PenStroke('M-4 -122C-2 -114 -4 -106 -8 -99M8 -121C10 -114 9 -106 6 -98',
      width: .8, accent: true, alpha: .7),
];

const _fish = [
  PenStroke(
    'M-14 0C-6 -8 8 -8 14 0C8 7 -6 7 -14 0ZM-14 0L-23 -7L-21 0L-23 7Z',
    width: .9,
    alpha: .75,
  ),
  PenStroke('O8 -1.5 .9', solid: true, alpha: .8),
];

/// Moses lifts his staff over the sea.
const mosesStaff = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(196, 110),
      160,
      .36,
      from: .4,
      motion: PenMotion(turns: 2, fade: .18),
    ),
  ],
  figures: [
    PenFigure(clouds, y: -26, motion: PenMotion(turns: 1, dx: 6)),
    // The sea draws back.
    PenFigure(
      [
        PenStroke('M150 212C220 208 290 214 370 210', width: 1.1, alpha: .7),
      ],
    ),
    PenFigure(
      crest,
      x: 318,
      y: 238,
      scale: .8,
      flip: true,
      motion: PenMotion(turns: 2, dx: 8, dy: 5),
    ),
    PenFigure(
      crest,
      x: 312,
      y: 318,
      scale: 1.3,
      motion: PenMotion(turns: 2, phase: .5, dx: 8, dy: 5),
    ),
    PenFigure(
      [
        PenStroke(
          'M196 86C228 78 262 88 290 80C300 76 298 66 290 68M214 108C250 100 284'
          ' 112 318 102C328 98 326 87 317 90M206 130C232 124 250 132 270 127',
          width: 1,
          alpha: .5,
        ),
      ],
      motion: PenMotion(turns: 2, dx: 14, fade: .5),
    ),
    // The people wait on the shore, and the soldiers come after them.
    PenFigure(
      [
        PenStroke(
          'M0 214C30 200 62 200 96 212L96 236L0 236Z',
          width: 1,
          alpha: .6,
          paper: true,
        ),
        PenStroke(
          'M8 208L12 172M18 204L22 168M28 202L31 164M38 201L41 166M48 201L50 163'
          'M58 202L60 168M68 204L69 170',
          width: 1.1,
          alpha: .75,
        ),
        PenStroke(
          'M10 172L13 163L15 173ZM20 168L23 159L25 169ZM29 164L32 155L34 165ZM39'
          ' 166L42 157L44 167ZM48 163L51 154L53 164ZM58 168L61 159L63 169ZM67'
          ' 170L70 161L72 171Z',
          width: .9,
          accent: true,
          tint: .3,
        ),
        PenStroke.hatch('M4 214L36 202L70 204L94 214L90 232L6 232Z', 3.4, -50,
            alpha: .4),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M-10 244C50 230 110 236 160 250C190 258 214 276 222 294C230 312 236'
          ' 330 238 356L-10 356Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch('M4 248L80 240L160 256L214 290L190 306L90 292L10 280Z',
            4.4, -18,
            alpha: .36),
      ],
    ),
    PenFigure(standing, x: 32, y: 290, scale: .92),
    PenFigure(womanHead, x: 36, y: 210, scale: .92),
    PenFigure(standing, x: 70, y: 302, scale: .96),
    PenFigure(manHead, x: 74, y: 218, scale: .96, turn: -8),
    PenFigure(commanding, x: 158, y: 312, scale: 1.52),
    PenFigure(elderHead, x: 163, y: 179, scale: 1.48, turn: -8),
    PenFigure(
      [
        PenStroke('M233 222C231 180 227 140 222 92', width: 2),
        PenStroke(
          'M222 173C218 166 222 159 230 159C236 161 236 168 231 172Z',
          width: 1.1,
          paper: true,
        ),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M220 78L217 62M236 82L246 70M206 82L196 70M242 96L258 92M200 96L186'
          ' 92',
          width: 1,
          accent: true,
          alpha: .75,
        ),
      ],
      motion: PenMotion(turns: 4, fade: .5),
    ),
    PenFigure(
      [
        PenStroke(
          'M20 334C70 326 120 338 176 331',
          width: .9,
          alpha: .4,
        ),
      ],
    ),
    PenFigure(grass, x: 104, y: 320),
  ],
);

const _wall = [
  PenStroke(
    'M-20 26C2 30 18 40 28 54C36 44 50 46 56 60C64 74 68 84 78 92C86 88 94 94 96'
    ' 106C100 122 106 130 114 136C120 134 126 140 128 150C132 166 140 180 152'
    ' 190L150 206C106 238 50 286 -20 356Z',
    width: 1.4,
    paper: true,
  ),
  PenStroke(
    'M28 54C24 60 18 62 14 58M56 60C54 68 46 70 42 65M96 106C94 113 87 114 84'
    ' 109M128 150C126 156 120 157 118 152',
    width: 1.1,
  ),
  PenStroke(
    'M-10 78C30 92 60 118 88 146C108 166 128 184 150 196M-10 134C26 144 56 160'
    ' 84 178C106 192 128 198 148 201M-10 196C24 200 54 206 82 210C104 212 122'
    ' 210 140 206M-10 262C16 256 44 246 70 236C90 228 108 220 124 214',
    width: .9,
    alpha: .55,
  ),
  PenStroke.hatch(
    'M-10 60L24 72L60 104L96 146L140 190L140 208L104 226L-10 170Z',
    5,
    40,
    alpha: .26,
  ),
  PenStroke.hatch(
    'M-10 240L60 222L130 208L60 262L-10 330Z',
    4,
    -40,
    alpha: .4,
  ),
];

const _wallSways = PenMotion(turns: 3, dx: 2.5, dy: 2);

/// Through the sea.
const mosesSea = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 6000),
  lights: [
    PenLight(
      Offset(180, 176),
      170,
      .46,
      from: .4,
      motion: PenMotion(turns: 2, fade: .18),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M152 196C152 156 208 156 208 196Z',
          width: 1.2,
          accent: true,
          tint: .24,
        ),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M180 154L180 126M160 160L148 136M200 160L212 136M170 156L164 134M190'
          ' 156L196 134',
          width: 1,
          accent: true,
          alpha: .7,
        ),
        PenStroke(
          'M180 112L180 84M140 122L126 98M220 122L234 98',
          width: .9,
          accent: true,
          alpha: .45,
        ),
      ],
      motion: PenMotion(turns: 2, fade: .5),
    ),
    PenFigure(
      [
        PenStroke('M144 198C164 195 196 195 216 198', width: 1.1, alpha: .8),
        PenStroke(
          'M150 214C170 210 190 212 208 215M126 236C160 230 200 234 232 238M96'
          ' 268C130 262 150 266 170 264M212 262C236 260 254 264 268 268M62 306'
          'C100 298 126 302 150 299M230 300C262 296 290 302 304 308',
          width: .9,
          alpha: .4,
        ),
        PenStroke(
          'M120 262C122 257 131 257 133 262ZM244 284C246 278 258 278 260 284ZM84'
          ' 324C86 317 100 317 103 324ZM278 330C280 324 291 324 293 330Z',
          width: 1,
          alpha: .8,
          paper: true,
        ),
      ],
    ),
    PenFigure(_wall, motion: _wallSways),
    PenFigure(_wall, x: 360, flip: true, motion: _wallSways),
    PenFigure(
      _fish,
      x: 40,
      y: 170,
      scale: 1.1,
      turn: 14,
      motion: PenMotion(turns: 2, dx: 9, dy: 3),
    ),
    PenFigure(
      _fish,
      x: 78,
      y: 194,
      scale: .8,
      turn: 8,
      motion: PenMotion(turns: 2, phase: .3, dx: 7, dy: 3),
    ),
    PenFigure(
      _fish,
      x: 316,
      y: 150,
      scale: 1.1,
      flip: true,
      turn: -16,
      motion: PenMotion(turns: 2, phase: .5, dx: 8, dy: 3),
    ),
    PenFigure(
      _fish,
      x: 288,
      y: 208,
      scale: .8,
      turn: 4,
      motion: PenMotion(turns: 2, phase: .8, dx: 8, dy: 3),
    ),
    // The farthest first.
    PenFigure(_wanderer, x: 170, y: 214, scale: .24),
    PenFigure(_wanderer, x: 180, y: 216, scale: .27),
    PenFigure(_wanderer, x: 191, y: 215, scale: .25),
    PenFigure(_wanderer, x: 164, y: 232, scale: .4),
    PenFigure(_wanderer, x: 196, y: 234, scale: .43),
    PenFigure(_bundle, x: 196, y: 234, scale: .43),
    PenFigure(_wanderer, x: 178, y: 246, scale: .5),
    PenFigure(sheep, x: 214, y: 256, scale: .5, flip: true),
    PenFigure(_wanderer, x: 148, y: 270, scale: .72),
    PenFigure(_bundle, x: 148, y: 270, scale: .72),
    PenFigure(_wanderer, x: 214, y: 282, scale: .82),
    PenFigure(
      [PenStroke('M237 284L236 206', width: 1.5)],
    ),
    // A father with his child.
    PenFigure(_wanderer, x: 150, y: 330, scale: 1.24),
    PenFigure(_wanderer, x: 192, y: 332, scale: .72),
    PenFigure(
      [
        PenStroke(
          'M164 262C172 272 176 280 178 290',
          width: 1.3,
        ),
        PenStroke('O178 291 2.6', width: 1, paper: true),
      ],
    ),
    PenFigure(sheep, x: 246, y: 326, scale: 1.1, flip: true),
  ],
);

const _tambourine = [
  PenStroke('M-13 0C-13 -7 13 -7 13 0C13 7 -13 7 -13 0Z', width: 1.2,
      accent: true, paper: true, tint: .18),
  PenStroke('M-13 0L-13 5C-13 12 13 12 13 5L13 0', width: 1.1),
  PenStroke('O-8 8 1.8O0 10 1.8O8 8 1.8', width: .9, paper: true),
];

/// Free on the other shore.
const mosesMorning = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5800),
  lights: [
    PenLight(
      Offset(180, 160),
      190,
      .42,
      from: .3,
      motion: PenMotion(turns: 2, fade: .15),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M126 182C126 110 234 110 234 182Z',
          width: 1.2,
          accent: true,
          tint: .2,
        ),
        PenStroke(
          'M180 114L180 90M210 122L222 100M150 122L138 100M232 144L252 130M128'
          ' 144L108 130M242 168L264 162M118 168L96 162',
          width: 1.1,
          accent: true,
          alpha: .75,
        ),
      ],
    ),
    PenFigure(birds, x: 56, y: 72, motion: PenMotion(turns: 1, dx: 9, dy: 5)),
    PenFigure(birds, x: 254, y: 56, motion: PenMotion(turns: 1, dx: 9, dy: 5)),
    PenFigure(
      [PenStroke('M-6 183C90 180 250 186 366 182', width: 1.2, alpha: .8)],
    ),
    PenFigure(
      [
        PenStroke(
          'M140 194L220 194M150 204L212 204M134 214L226 214M158 224L204 224',
          width: 1,
          accent: true,
          alpha: .6,
        ),
        PenStroke(
          'M14 200C44 195 70 204 104 199M252 202C284 197 316 206 346 201M30 222'
          'C64 216 86 226 116 221M240 224C268 219 290 227 326 222',
          width: .9,
          alpha: .45,
        ),
      ],
      motion: PenMotion(turns: 2, dx: 7),
    ),
    PenFigure(
      [
        PenStroke(
          'M-10 246C60 232 120 246 190 240C250 236 310 246 370 238L370 356L-10'
          ' 356Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch(
          'M8 250L120 244L200 246L352 246L300 264L160 270L50 264Z',
          4.4,
          -18,
          alpha: .34,
        ),
        PenStroke(
          'M20 334C80 326 150 338 214 332M250 332C290 326 320 334 346 329',
          width: .9,
          alpha: .4,
        ),
      ],
    ),
    PenFigure(standing, x: 32, y: 288, scale: .92),
    PenFigure(manHead, x: 36, y: 208, scale: .92, turn: -12),
    PenFigure(standing, x: 66, y: 280, scale: .88),
    PenFigure(hoodedHead, x: 69, y: 204, scale: .88, turn: -10),
    PenFigure(kneeling, x: 84, y: 314, scale: 1.02),
    PenFigure(womanHead, x: 90, y: 242, scale: 1, turn: -14),
    PenFigure(manStanding, x: 158, y: 306, scale: 1.46),
    PenFigure(elderHead, x: 163, y: 180, scale: 1.46),
    // Miriam with her tambourine.
    PenFigure(
      commanding,
      x: 292,
      y: 308,
      scale: 1.16,
      flip: true,
    ),
    PenFigure(womanHead, x: 288, y: 207, scale: 1.16, flip: true, turn: 8),
    PenFigure(
      _tambourine,
      x: 236,
      y: 184,
      scale: 1.1,
      turn: -18,
      motion: PenMotion(turns: 9, sway: 9, x: 236, y: 192),
    ),
    PenFigure(sheep, x: 216, y: 326, scale: 1.05),
    PenFigure(sheepLying, x: 40, y: 330, scale: 1.05),
    PenFigure(grass, x: 120, y: 328),
    PenFigure(grass, x: 344, y: 312),
  ],
);
