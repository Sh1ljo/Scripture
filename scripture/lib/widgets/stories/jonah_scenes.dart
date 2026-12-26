import 'dart:ui';
import '../pen_drawing.dart';
import 'story_figures.dart';
import 'story_scenery.dart';

const _harbourBoat = PenMotion(turns: 3, sway: 1.3, dy: 2, x: 250, y: 262);

/// Jonah runs away to the sea.
const jonahHarbour = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(70, 92),
      130,
      .3,
      from: .3,
      motion: PenMotion(turns: 2, fade: .2),
    ),
  ],
  figures: [
    PenFigure(sun, x: 70, y: 84, scale: .9),
    PenFigure(
      sunRays,
      x: 70,
      y: 84,
      scale: .9,
      motion: PenMotion(turns: 1, sway: 9, x: 70, y: 84),
    ),
    PenFigure(birds, x: 118, y: 56, motion: PenMotion(turns: 1, dx: 9, dy: 5)),
    PenFigure(
      [
        // The houses of Jaffa.
        PenStroke(
          'M-6 214L-6 164L22 164L22 146L58 146L58 172L84 172L84 156C84 142 108 142'
          ' 108 156L108 184L132 184L132 214Z',
          width: 1.1,
          alpha: .75,
          paper: true,
        ),
        PenStroke(
          'M34 158L42 158M10 178L16 178M68 186L74 186M94 166L100 166M114 196L120'
          ' 196M36 184L44 184',
          width: 1.2,
          alpha: .6,
        ),
        PenStroke.hatch('M40 148L57 148L57 212L40 212Z', 3.4, -50, alpha: .34),
        PenStroke.hatch('M96 158L107 158L107 212L96 212Z', 3.4, -50,
            alpha: .34),
        PenStroke('M130 214C200 211 290 216 366 212', width: 1.1, alpha: .7),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M168 226C190 222 208 230 232 226M300 224C318 220 336 228 356 224',
          width: .9,
          alpha: .45,
        ),
      ],
      motion: PenMotion(turns: 2, dx: 7),
    ),
    PenFigure(mast, x: 258, y: 262, scale: 1.14, motion: _harbourBoat),
    PenFigure(sail, x: 258, y: 262, scale: 1.14, motion: _harbourBoat),
    PenFigure(
      seated,
      x: 306,
      y: 234,
      flip: true,
      motion: _harbourBoat,
    ),
    PenFigure(
      manHead,
      x: 305,
      y: 192,
      scale: .9,
      flip: true,
      motion: _harbourBoat,
    ),
    PenFigure(hull, x: 258, y: 262, scale: 1.14, motion: _harbourBoat),
    PenFigure(
      [
        PenStroke(
          'M150 284C190 276 220 290 260 283C300 276 330 288 366 281',
          width: 1.2,
          alpha: .85,
        ),
        PenStroke(
          'M230 304C262 298 290 310 326 303M260 324C290 318 316 328 346 322',
          width: 1,
          alpha: .5,
        ),
      ],
      motion: PenMotion(turns: 2, phase: .5, dx: 7, dy: 2),
    ),
    // The pier.
    PenFigure(
      [
        PenStroke(
          'M28 300L28 350M96 300L96 350M164 296L164 350M200 292L200 326',
          width: 2.4,
        ),
        PenStroke('M-10 288L206 280L214 294L-10 304Z', width: 1.3, paper: true),
        PenStroke(
          'M20 287L22 303M52 286L54 302M84 285L86 300M116 284L119 299M148 283L152'
          ' 297M178 282L183 296',
          width: .9,
          alpha: .7,
        ),
        PenStroke.hatch('M-8 296L210 288L213 294L-8 303Z', 3, -50),
        PenStroke(
          'M194 282L194 266C194 260 204 260 204 266L204 281Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke('M204 270C216 276 224 268 230 256', width: 1.1),
      ],
    ),
    PenFigure(walking, x: 100, y: 288, scale: 1.32),
    PenFigure(hoodedHead, x: 104, y: 172, scale: 1.3, flip: true, turn: -6),
    PenFigure(
      [
        // His bag, over the shoulder.
        PenStroke(
          'M62 192C46 190 40 210 48 224C58 236 76 230 78 214C78 202 74 194 62 192Z',
          width: 1.2,
          accent: true,
          paper: true,
          tint: .16,
        ),
        PenStroke('M62 194C58 204 58 216 62 228M70 197C68 206 70 216 72 224',
            width: .9, accent: true, alpha: .7),
        PenStroke('M64 192C74 184 84 182 94 188', width: 1.3),
      ],
    ),
  ],
);

const _tossedBoat = PenMotion(
  turns: 4,
  tilt: 9,
  sway: 5,
  dy: 6,
  x: 150,
  y: 214,
);

/// Into the sea.
const jonahStorm = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5400),
  lights: [
    PenLight(
      Offset(70, 100),
      130,
      .5,
      from: .3,
      motion: PenMotion(turns: 3, phase: .13, flash: true),
    ),
  ],
  figures: [
    PenFigure(clouds, motion: PenMotion(turns: 1, dx: 6)),
    PenFigure(
      [
        PenStroke(
          'M70 70L58 100L72 98L54 136L62 135L44 170',
          width: 1.5,
          accent: true,
        ),
      ],
      motion: PenMotion(turns: 3, phase: .13, flash: true),
    ),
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
    PenFigure(
      crest,
      x: 26,
      y: 240,
      scale: 1.1,
      motion: PenMotion(turns: 4, dx: 9, dy: 6),
    ),
    PenFigure(
      crest,
      x: 330,
      y: 234,
      scale: 1.05,
      flip: true,
      motion: PenMotion(turns: 4, phase: .3, dx: 9, dy: 6),
    ),
    PenFigure(mast, x: 142, y: 224, scale: .98, motion: _tossedBoat),
    PenFigure(
      [
        PenStroke('M-60 -138L64 -148', width: 1.8),
        PenStroke(
          'M-58 -138C-40 -126 -30 -126 -20 -133C-8 -124 6 -126 18 -137C30 -128 48'
          ' -130 62 -147',
          width: 1.2,
          paper: true,
        ),
      ],
      x: 142,
      y: 224,
      scale: .98,
      motion: _tossedBoat,
    ),
    PenFigure(seated, x: 84, y: 196, scale: .94, motion: _tossedBoat),
    PenFigure(
      hoodedHead,
      x: 85,
      y: 156,
      scale: .84,
      turn: -6,
      motion: _tossedBoat,
    ),
    PenFigure(seated, x: 164, y: 200, scale: .98, motion: _tossedBoat),
    PenFigure(manHead, x: 167, y: 159, scale: .88, motion: _tossedBoat),
    PenFigure(seated, x: 202, y: 194, scale: .98, motion: _tossedBoat),
    PenFigure(manHead, x: 205, y: 153, scale: .88, motion: _tossedBoat),
    PenFigure(
      [
        PenStroke(
          'M168 176C178 180 188 176 196 166L202 171C194 184 180 190 166 186Z',
          width: 1.1,
          paper: true,
        ),
        PenStroke(
          'M206 170C216 174 226 168 234 158L240 163C232 176 218 184 204 180Z',
          width: 1.1,
          paper: true,
        ),
      ],
      motion: _tossedBoat,
    ),
    PenFigure(hull, x: 142, y: 224, scale: .98, motion: _tossedBoat),
    // Jonah falls.
    PenFigure(
      [
        PenStroke(
          'M282 148C296 140 312 128 324 114L331 119C322 138 306 152 290 160Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M324 114C326 107 331 103 336 103C338 108 336 115 331 119',
          width: 1,
          paper: true,
        ),
        PenStroke(
          'M268 144C280 138 294 146 298 160C300 180 312 196 326 206C312 218 292'
          ' 218 278 212C266 196 260 160 268 144Z',
          width: 1.3,
          paper: true,
        ),
        PenStroke(
          'M264 178C274 182 288 178 298 172M282 184C286 196 294 206 302 214M292'
          ' 180C298 190 306 200 314 210',
          width: .9,
          alpha: .65,
        ),
        PenStroke.hatch('M266 156L276 154L284 196L298 214L280 211L268 188Z',
            2.4, -48),
        PenStroke(
          'M302 216L308 228L316 226L314 214M316 211L326 220L332 215L324 206',
          width: 1.1,
          paper: true,
        ),
        PenStroke(
          'M272 152C262 146 252 134 248 120L256 117C262 130 270 138 280 142Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M248 120C245 113 246 107 249 104C254 106 257 112 256 117',
          width: 1,
          paper: true,
        ),
      ],
      motion: PenMotion(turns: 4, sway: 3, dy: 4, x: 290, y: 170),
    ),
    PenFigure(
      manHead,
      x: 280,
      y: 128,
      scale: 1.12,
      flip: true,
      turn: 14,
      motion: PenMotion(turns: 4, sway: 3, dy: 4, x: 290, y: 170),
    ),
    PenFigure(
      crest,
      x: 80,
      y: 306,
      scale: 1.2,
      motion: PenMotion(turns: 4, phase: .55, dx: 11, dy: 7),
    ),
    PenFigure(
      crest,
      x: 268,
      y: 326,
      scale: 1.3,
      flip: true,
      motion: PenMotion(turns: 4, phase: .8, dx: 11, dy: 7),
    ),
    PenFigure(
      [
        PenStroke(
          'M0 336C40 326 80 340 130 332C190 322 240 340 290 332C320 328 344 334'
          ' 360 330',
          width: 1.2,
          alpha: .8,
        ),
      ],
      motion: PenMotion(turns: 4, dx: 8, dy: 3),
    ),
  ],
);

/// The big fish; it faces right with its mouth open. Placed by its middle.
const _bigFish = [
  PenStroke(
    'M-120 -4C-138 -14 -150 -34 -154 -52C-146 -50 -138 -50 -134 -46C-134 -52'
    ' -130 -60 -122 -66C-114 -48 -106 -30 -96 -18Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke.hatch('M-148 -48L-132 -42L-122 -60L-108 -28L-104 -14L-126 -14Z', 3,
      50),
  PenStroke(
    'M-116 -12C-96 -48 -48 -74 8 -72C56 -70 92 -52 108 -28C90 -16 66 -8 40 0C62'
    ' 6 82 16 94 30C70 56 18 68 -32 56C-76 46 -106 22 -116 -12Z',
    width: 1.5,
    paper: true,
  ),
  // The open mouth.
  PenStroke(
    'M108 -28C90 -20 66 -10 40 0C62 6 82 16 94 30C96 16 98 -2 108 -28Z',
    width: 1.1,
    paper: true,
    tint: .1,
  ),
  PenStroke.hatch('M104 -24L44 0L90 24L95 8Z', 3, -20, alpha: .5),
  PenStroke(
    'M104 -27L100 -18L94 -22L89 -14L82 -17L77 -9L70 -12L66 -5M62 6L66 1L71 9L76'
    ' 4L80 14L85 10L89 22L93 19',
    width: 1,
  ),
  PenStroke('O44 -34 5', width: 1.2, paper: true),
  PenStroke('O45.5 -34 2.2', solid: true),
  PenStroke('M34 -44C40 -48 50 -47 55 -41', width: 1),
  // Belly and throat.
  PenStroke(
    'M94 30C60 32 10 30 -30 18C-60 8 -90 0 -116 -12',
    width: 1.1,
    alpha: .8,
  ),
  PenStroke(
    'M84 38C54 42 10 40 -34 30M66 48C38 54 6 52 -26 44M40 58C22 62 2 60 -14 56',
    width: .9,
    alpha: .6,
  ),
  PenStroke(
    'M-6 14C-16 30 -34 44 -54 48C-54 36 -46 20 -34 8Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-10 16L-32 10L-50 44L-28 34Z', 2.8, 40),
  PenStroke.hatch(
    'M-106 -18L-70 -46L-20 -66L20 -68L-10 -44L-50 -18L-70 -2L-100 -10Z',
    3.6,
    -40,
    alpha: .4,
  ),
  PenStroke(
    'M-50 -30C-46 -26 -42 -26 -38 -30M-30 -44C-26 -40 -22 -40 -18 -44M-26 -18'
    'C-22 -14 -18 -14 -14 -18M-4 -54C0 -50 4 -50 8 -54M0 -28C4 -24 8 -24 12 -28',
    width: .9,
    alpha: .55,
  ),
];

const _bubbles = [
  PenStroke('O0 0 3O10 -16 2O-4 -30 4O12 -46 2.4O2 -62 3', width: 1, alpha: .7),
];

const _seaweed = [
  PenStroke(
    'M0 0C-8 -16 8 -28 0 -46C-6 -60 6 -70 2 -84M12 0C20 -14 8 -26 16 -42C22 -54'
    ' 14 -60 16 -68M-12 0C-18 -10 -8 -20 -14 -34',
    width: 1.4,
  ),
  PenStroke(
    'M-2 -14L-12 -20M4 -26L14 -32M-2 -44L-12 -50M2 -60L10 -66M16 -20L24 -26M12'
    ' -34L4 -38M-14 -16L-22 -20',
    width: 1.2,
    alpha: .8,
  ),
];

const _swimming = PenMotion(turns: 2, dx: 7, dy: 5);

/// God sends a big fish.
const jonahFish = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5800),
  lights: [
    PenLight(
      Offset(270, 40),
      170,
      .36,
      from: .2,
      motion: PenMotion(turns: 2, fade: .25),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M-10 34C30 18 60 20 92 34C126 18 166 18 200 34C236 18 280 18 314 34C336'
          ' 24 354 24 372 32',
          width: 1.4,
        ),
        PenStroke(
          'M10 46C36 36 60 38 84 48M122 48C150 36 176 38 196 48M240 46C264 36 290'
          ' 38 310 48',
          width: .9,
          alpha: .5,
        ),
      ],
      motion: PenMotion(turns: 3, dx: 8, dy: 3),
    ),
    PenFigure(
      [
        PenStroke(
          'M250 50L206 170M276 50L268 150M304 50L330 158M230 52L160 150',
          width: .9,
          accent: true,
          alpha: .45,
        ),
      ],
      motion: PenMotion(turns: 2, dx: 5, fade: .5),
    ),
    PenFigure(
      _bigFish,
      x: 146,
      y: 214,
      scale: 1.14,
      turn: -9,
      motion: _swimming,
    ),
    // Jonah sinks.
    PenFigure(
      [
        PenStroke(
          'M300 156C290 148 284 136 282 122L290 120C294 132 300 142 308 148Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M322 156C332 146 338 134 340 120L332 118C328 130 322 140 314 147Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M282 122C279 115 281 109 284 107C289 109 291 115 290 120M332 118C332'
          ' 111 336 107 339 106C343 110 342 116 340 120',
          width: 1,
          paper: true,
        ),
        PenStroke(
          'M302 148C294 160 294 180 288 200C284 214 290 222 286 234C298 240 318'
          ' 238 330 230C326 212 332 172 322 148Z',
          width: 1.3,
          paper: true,
        ),
        PenStroke(
          'M296 180C304 184 318 184 328 178M304 188C302 204 302 220 300 234M316'
          ' 188C318 204 318 218 318 232',
          width: .9,
          alpha: .65,
        ),
        PenStroke.hatch('M298 160L306 160L302 232L290 232L292 200Z', 2.4, -48),
        PenStroke(
          'M296 237L292 250L300 252L304 238M314 236L316 250L324 248L322 234',
          width: 1.1,
          paper: true,
        ),
      ],
      motion: PenMotion(turns: 2, sway: 4, dy: 5, x: 312, y: 180),
    ),
    PenFigure(
      manHead,
      x: 311,
      y: 134,
      scale: 1.05,
      flip: true,
      turn: -10,
      motion: PenMotion(turns: 2, sway: 4, dy: 5, x: 312, y: 180),
    ),
    PenFigure(
      _bubbles,
      x: 268,
      y: 176,
      motion: PenMotion.fall(4, -60, turns: 4),
    ),
    PenFigure(
      _bubbles,
      x: 344,
      y: 190,
      scale: .8,
      flip: true,
      motion: PenMotion.fall(-4, -60, turns: 4, phase: .5),
    ),
    PenFigure(
      [
        PenStroke(
          'M-10 326C50 312 110 328 180 320C240 314 310 326 370 316',
          width: 1.4,
        ),
        PenStroke.hatch('M4 326L110 322L240 320L356 322L300 338L60 338Z', 4.4,
            -18,
            alpha: .36),
      ],
    ),
    PenFigure(
      _seaweed,
      x: 40,
      y: 324,
      motion: PenMotion(turns: 3, sway: 3, x: 40, y: 324),
    ),
    PenFigure(
      _seaweed,
      x: 326,
      y: 324,
      scale: .8,
      flip: true,
      motion: PenMotion(turns: 3, phase: .4, sway: 3, x: 326, y: 324),
    ),
  ],
);

/// Three days and three nights.
const jonahPrayer = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5400),
  lights: [
    PenLight(
      Offset(186, 196),
      170,
      .46,
      from: .4,
      motion: PenMotion(turns: 3, fade: .2),
    ),
  ],
  figures: [
    // The darkness around the fish.
    PenFigure(
      [
        PenStroke.hatch('M0 0L360 0L360 60L280 34L180 24L80 36L0 70Z', 4.2, -28,
            alpha: .5),
        PenStroke.hatch('M0 66L30 54L14 120L8 180L20 250L0 270Z', 4.2, -28,
            alpha: .5),
        PenStroke.hatch('M360 56L330 50L350 120L352 180L342 250L360 270Z', 4.2,
            -28,
            alpha: .5),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M24 288C-8 200 12 92 84 52C140 24 222 24 276 52C348 92 368 200 336 288',
          width: 1.6,
        ),
        PenStroke(
          'M46 286C18 206 34 112 96 74C144 48 216 48 264 74C326 112 342 206 314'
          ' 286',
          width: 1.3,
          alpha: .85,
        ),
      ],
      motion: PenMotion(turns: 3, dy: 1.5),
    ),
    // The ribs.
    PenFigure(
      [
        PenStroke(
          'M74 284C52 214 66 134 112 100C126 90 142 84 156 82',
          width: 2,
        ),
        PenStroke(
          'M286 284C308 214 294 134 248 100C234 90 218 84 204 82',
          width: 2,
        ),
        PenStroke(
          'M104 280C88 224 98 164 130 136C140 128 150 124 160 122M256 280C272 224'
          ' 262 164 230 136C220 128 210 124 200 122',
          width: 1.6,
          alpha: .75,
        ),
        PenStroke(
          'M154 76C164 70 196 70 206 76C210 82 208 88 204 90L156 90C152 88 150 82'
          ' 154 76Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M158 116C166 111 194 111 202 116C205 121 204 126 200 128L160 128C156'
          ' 126 155 121 158 116Z',
          width: 1.1,
          alpha: .8,
          paper: true,
        ),
        PenStroke.hatch(
          'M30 264L22 190L40 130L52 118L46 180L58 270Z',
          3.6,
          -50,
          alpha: .36,
        ),
        PenStroke.hatch(
          'M330 264L338 190L320 130L308 118L314 180L302 270Z',
          3.6,
          -50,
          alpha: .36,
        ),
      ],
      motion: PenMotion(turns: 3, dy: 2),
    ),
    PenFigure(
      [
        PenStroke(
          'M180 146L180 134M214 156L222 146M146 156L138 146M234 184L246 178M126'
          ' 184L114 178',
          width: 1,
          accent: true,
          alpha: .7,
        ),
      ],
      motion: PenMotion(turns: 3, fade: .6),
    ),
    PenFigure(
      [
        PenStroke(
          'M-10 294C60 276 120 290 180 284C240 278 300 290 370 286L370 356L-10 356'
          'Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch('M24 294L120 288L240 288L336 290L290 306L70 308Z', 4.4,
            -18,
            alpha: .36),
      ],
    ),
    PenFigure(maryKneeling, x: 178, y: 300, scale: 1.4),
    PenFigure(manHead, x: 184, y: 198, scale: 1.42, turn: -18),
    PenFigure(
      [
        PenStroke(
          'M30 312C64 306 96 318 130 311M220 316C254 309 290 320 330 313M80 332'
          'C120 325 160 337 200 330',
          width: 1,
          alpha: .5,
        ),
      ],
      motion: PenMotion(turns: 3, dx: 7),
    ),
    PenFigure(
      _bubbles,
      x: 70,
      y: 230,
      scale: .7,
      motion: PenMotion.fall(4, -50, turns: 3),
    ),
    PenFigure(
      _bubbles,
      x: 290,
      y: 240,
      scale: .7,
      motion: PenMotion.fall(-4, -50, turns: 3, phase: .5),
    ),
  ],
);

/// The city listens.
const jonahCity = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5800),
  lights: [
    PenLight(
      Offset(120, 130),
      160,
      .34,
      from: .35,
      motion: PenMotion(turns: 2, fade: .18),
    ),
  ],
  figures: [
    PenFigure(birds, x: 52, y: 62, motion: PenMotion(turns: 1, dx: 9, dy: 5)),
    PenFigure(
      [
        PenStroke(
          'M0 226C40 208 90 208 140 222L140 250L0 250Z',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M8 226L56 212L124 220L80 236Z', 4, 24, alpha: .3),
      ],
    ),
    // The walls and the gate of Nineveh.
    PenFigure(
      [
        PenStroke(
          'M262 96L262 70L284 70L284 56L330 56L330 72L370 72L370 142L262 142Z',
          width: 1.1,
          alpha: .75,
          paper: true,
        ),
        PenStroke(
          'M276 84L284 84M300 70L308 70M340 88L348 88M306 88L314 88',
          width: 1.2,
          alpha: .6,
        ),
        PenStroke(
          'M146 262L146 122L158 122L158 112L170 112L170 122L182 122L182 112L194 112'
          'L194 122L206 122L206 262Z',
          width: 1.3,
          paper: true,
        ),
        PenStroke(
          'M206 262L206 136L218 136L218 126L230 126L230 136L242 136L242 126L254 126'
          'L254 136L266 136L266 126L278 126L278 136L290 136L290 126L302 126L302'
          ' 136L314 136L314 262Z',
          width: 1.3,
          paper: true,
        ),
        PenStroke(
          'M314 262L314 122L326 122L326 112L338 112L338 122L350 122L350 112L372 112'
          'L372 262Z',
          width: 1.3,
          paper: true,
        ),
        PenStroke.hatch('M148 124L168 124L166 260L148 260Z', 3.6, -50,
            alpha: .36),
        PenStroke.hatch('M316 124L336 124L334 260L316 260Z', 3.6, -50,
            alpha: .36),
        PenStroke(
          'M228 262L228 194C228 160 292 160 292 194L292 262Z',
          width: 1.3,
          paper: true,
          tint: .16,
        ),
        PenStroke(
          'M220 262L220 194C220 148 300 148 300 194L300 262',
          width: 1.1,
          alpha: .85,
        ),
        PenStroke(
          'M170 144L182 144M174 172L188 172M184 204L196 204M340 146L354 146M346'
          ' 180L358 180M212 150L224 150M296 150L308 150M172 232L184 232',
          width: .9,
          alpha: .45,
        ),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M-10 258C60 250 130 260 190 257C250 254 310 262 370 256L370 356L-10 356'
          'Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch(
          'M10 262L190 262L350 262L300 280L160 286L50 280Z',
          4.4,
          -18,
          alpha: .36,
        ),
        PenStroke(
          'M26 334C80 326 140 338 196 332M236 338C276 330 312 338 340 333',
          width: .9,
          alpha: .4,
        ),
      ],
    ),
    PenFigure(commanding, x: 84, y: 310, scale: 1.46),
    PenFigure(manHead, x: 89, y: 182, scale: 1.44, turn: -4),
    PenFigure(standing, x: 262, y: 270, scale: .74, flip: true),
    PenFigure(womanHead, x: 259, y: 206, scale: .74, flip: true, turn: 6),
    PenFigure(kneeling, x: 330, y: 292, scale: .92, flip: true),
    PenFigure(hoodedHead, x: 326, y: 228, scale: .92, flip: true, turn: -20),
    PenFigure(maryKneeling, x: 214, y: 304, scale: .92, flip: true),
    PenFigure(womanHead, x: 210, y: 239, scale: .9, flip: true, turn: -12),
    // The king has left his throne.
    PenFigure(kneeling, x: 286, y: 326, scale: 1.12, flip: true),
    PenFigure(manHead, x: 280, y: 247, scale: 1.12, flip: true, turn: -14),
    PenFigure(
      [
        PenStroke(
          'M190 330L186 314L193 320L198 310L203 320L210 313L208 330Z',
          width: 1.1,
          accent: true,
          paper: true,
          tint: .26,
        ),
      ],
    ),
    PenFigure(grass, x: 26, y: 300),
    PenFigure(grass, x: 152, y: 324),
  ],
);
