import 'dart:ui';
import '../pen_drawing.dart';
import 'story_figures.dart';
import 'story_scenery.dart';

const _crown = [
  PenStroke(
    'M-11 -6L-14 -20L-7 -14L-1 -24L4 -14L11 -20L9 -6C4 -3 -5 -3 -11 -6Z',
    width: 1,
    accent: true,
    paper: true,
    tint: .24,
  ),
];

/// Daniel prays, as he always did.
const danielPrayer = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5400),
  lights: [
    PenLight(
      Offset(256, 140),
      160,
      .4,
      from: .35,
      motion: PenMotion(turns: 2, fade: .15),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M192 236L192 102C192 38 320 38 320 102L320 236Z',
          width: 1.3,
          paper: true,
          tint: .05,
        ),
      ],
    ),
    PenFigure(sun, x: 282, y: 116, scale: .82),
    PenFigure(birds, x: 208, y: 104, scale: .7,
        motion: PenMotion(turns: 1, dx: 6, dy: 4)),
    // Far away: Jerusalem.
    PenFigure(
      [
        PenStroke(
          'M193 206C214 190 240 184 262 186C286 188 304 196 319 204L319 234L193 234'
          'Z',
          width: 1.1,
          alpha: .75,
          paper: true,
        ),
        PenStroke(
          'M222 190L222 176L232 176L232 168L242 168L242 174L250 174C250 162 268 162'
          ' 268 174L278 174L278 166L288 166L288 190',
          width: 1,
          alpha: .8,
          paper: true,
        ),
        PenStroke.hatch('M196 208L240 190L290 194L316 206L270 218L206 222Z', 4,
            24,
            alpha: .34),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M182 240L182 102C182 26 330 26 330 102L330 240',
          width: 1.3,
        ),
        PenStroke(
          'M174 236L338 236L342 248L170 248Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke.hatch('M172 243L340 243L342 248L170 248Z', 3, -50),
        // The open shutters.
        PenStroke(
          'M182 104L150 118L150 254L182 238ZM330 104L360 118L360 254L330 238Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M156 128L176 119M156 146L176 138M156 164L176 157M156 182L176 176M156 200'
          'L176 195M156 218L176 214M156 236L176 232M336 119L356 128M336 138L356'
          ' 146M336 157L356 164M336 176L356 182M336 195L356 200M336 214L356 218',
          width: .9,
          alpha: .6,
        ),
        PenStroke(
          'M0 40L118 28M60 0L62 34M22 92L36 91M28 92L28 104M96 74L110 73M104 74'
          'L104 84M14 176L28 175M120 60L134 59',
          width: .8,
          alpha: .45,
        ),
        PenStroke.hatch('M0 0L44 0L30 120L22 250L0 260Z', 4.4, -50, alpha: .32),
      ],
    ),
    // A shelf with his scrolls.
    PenFigure(
      [
        PenStroke('M28 158L122 155L122 162L28 165Z', width: 1.2, paper: true),
        PenStroke(
          'M38 157L38 144C38 139 48 139 48 144L48 157ZM50 157L52 138C53 133 63 134'
          ' 62 139L60 157ZM88 156C80 150 80 138 88 136L88 130L98 130L98 136C106'
          ' 138 106 150 98 156Z',
          width: 1.1,
          paper: true,
        ),
        PenStroke('M39 148L48 148M52 148L61 149', width: 1, accent: true),
        PenStroke.hatch('M94 138L102 140L102 150L94 155Z', 2, -48),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M-10 286C60 282 150 288 220 284C280 282 330 286 370 283',
          width: 1.4,
        ),
        PenStroke.hatch('M8 292L200 290L352 290L300 306L140 310L40 306Z', 4.4,
            -18,
            alpha: .34),
        PenStroke(
          'M64 308L236 304L262 326L38 330Z',
          width: 1.2,
          accent: true,
          paper: true,
          tint: .16,
        ),
        PenStroke(
          'M74 312L228 309L246 322L56 325Z',
          width: .9,
          accent: true,
          alpha: .7,
        ),
      ],
    ),
    PenFigure(maryKneeling, x: 134, y: 316, scale: 1.52),
    PenFigure(manHead, x: 141, y: 205, scale: 1.52, turn: -12),
  ],
);

/// The pit seen from the side.
const _pit = [
  PenStroke(
    'M-10 146L92 142C98 170 86 196 70 214C44 240 34 280 40 316C100 330 260 330'
    ' 322 316C328 280 316 240 290 214C272 196 262 170 268 142L370 146L370 360'
    'L-10 360Z',
    width: 1.5,
    paper: true,
  ),
  PenStroke.hatch(
    'M0 152L90 148L86 186L66 212L40 246L36 312L60 324L60 356L0 356Z',
    4,
    -50,
    alpha: .4,
  ),
  PenStroke.hatch(
    'M360 152L270 148L274 186L294 212L320 246L326 312L300 324L300 356L360 356Z',
    4,
    -50,
    alpha: .4,
  ),
  PenStroke.hatch('M60 326L180 330L300 326L300 356L60 356Z', 4, -50, alpha: .4),
  PenStroke(
    'M76 160L62 172L70 190M30 200L44 214L30 232M12 270L26 282M286 160L300 172'
    'L292 190M332 204L318 216L330 236M348 276L334 286',
    width: 1,
    alpha: .7,
  ),
];

/// Daniel is thrown to the lions.
const danielPit = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(180, 190),
      100,
      .26,
      from: .5,
      motion: PenMotion(turns: 4, fade: .2),
    ),
  ],
  figures: [
    PenFigure(moon, x: 40, y: 52),
    PenFigure(starsA, motion: PenMotion(turns: 3, fade: .6)),
    PenFigure(starsB, motion: PenMotion(turns: 2, phase: .4, fade: .6)),
    PenFigure(_pit),
    PenFigure(lion, x: 104, y: 306, scale: .92),
    PenFigure(lion, x: 262, y: 304, scale: .92, flip: true),
    PenFigure(
      [
        PenStroke('M180 60C181 100 179 140 180 188', width: 1.2),
      ],
      motion: PenMotion(turns: 3, sway: 1.6, x: 180, y: 60),
    ),
    PenFigure(
      standing,
      x: 178,
      y: 248,
      scale: .98,
      motion: PenMotion(turns: 3, sway: 1.6, x: 180, y: 60),
    ),
    PenFigure(
      manHead,
      x: 181,
      y: 163,
      scale: .98,
      turn: -14,
      motion: PenMotion(turns: 3, sway: 1.6, x: 180, y: 60),
    ),
    PenFigure(
      [
        PenStroke(
          'M162 192C170 196 186 196 193 191M162 196C170 200 186 200 193 195',
          width: 1.2,
        ),
      ],
      motion: PenMotion(turns: 3, sway: 1.6, x: 180, y: 60),
    ),
    // Those who hold the rope, and the sad king.
    PenFigure(walking, x: 118, y: 144, scale: .8),
    PenFigure(manHead, x: 121, y: 74, scale: .8, turn: 8),
    PenFigure(walking, x: 236, y: 144, scale: .8, flip: true),
    PenFigure(hoodedHead, x: 233, y: 74, scale: .8, flip: true, turn: 8),
    PenFigure(
      [
        PenStroke('M139 91C152 84 166 74 180 62C194 74 206 84 215 91',
            width: 1.2),
      ],
    ),
    PenFigure(standing, x: 316, y: 146, scale: .92, flip: true),
    PenFigure(manHead, x: 313, y: 66, scale: .92, flip: true, turn: -16),
    PenFigure(_crown, x: 313, y: 66, scale: .92, flip: true, turn: -16),
    PenFigure(
      [
        PenStroke(
          'M26 144C14 124 26 96 52 96C78 96 86 124 76 144Z',
          width: 1.3,
          paper: true,
        ),
        PenStroke('M34 118L46 108L56 116L66 110M50 130L60 124', width: .9,
            alpha: .6),
        PenStroke.hatch('M28 142L24 124L38 104L50 142Z', 3, -50),
      ],
    ),
  ],
);

/// An angel among the lions.
const danielLions = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 6000),
  lights: [
    PenLight(
      Offset(196, 108),
      180,
      .44,
      from: .35,
      motion: PenMotion(turns: 3, fade: .2),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke.hatch('M0 0L70 0L40 60L24 140L20 230L0 260Z', 4.2, -50,
            alpha: .44),
        PenStroke.hatch('M360 0L296 0L324 60L338 140L340 230L360 260Z', 4.2,
            -50,
            alpha: .44),
        PenStroke(
          'M72 -6C44 50 26 120 26 180C24 220 14 246 -8 268M294 -6C320 50 336 120'
          ' 336 180C338 220 346 246 368 268',
          width: 1.4,
        ),
        PenStroke(
          'M52 62L64 74L56 92M34 150L48 160L38 180M314 70L302 84L312 100M332 160'
          'L318 172L330 190',
          width: 1,
          alpha: .65,
        ),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M196 14L196 2M246 26L256 10M146 26L136 10M284 60L304 48M108 60L88 48'
          'M296 112L318 114M96 112L74 114',
          width: 1,
          accent: true,
          alpha: .65,
        ),
      ],
      motion: PenMotion(turns: 3, fade: .5),
    ),
    PenFigure(
      wing,
      x: 200,
      y: 88,
      motion: PenMotion(turns: 4, sway: 3, x: 200, y: 88),
    ),
    PenFigure(
      wing,
      x: 192,
      y: 88,
      flip: true,
      motion: PenMotion(turns: 4, sway: -3, x: 192, y: 88),
    ),
    PenFigure(angel, x: 196, y: 94),
    PenFigure(
      [
        PenStroke(
          'M-10 262C60 254 130 264 190 260C250 256 310 264 370 260L370 356L-10 356'
          'Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch(
          'M10 266L190 266L350 266L300 284L160 290L50 284Z',
          4.4,
          -18,
          alpha: .36,
        ),
      ],
    ),
    PenFigure(lion, x: 56, y: 272, scale: .92),
    PenFigure(lion, x: 304, y: 270, scale: .92, flip: true),
    PenFigure(shepherdSitting, x: 172, y: 304, scale: 1.4),
    PenFigure(manHead, x: 174, y: 230, scale: 1.38, turn: -26),
    PenFigure(lion, x: 102, y: 328, scale: 1.2),
    PenFigure(lion, x: 270, y: 330, scale: 1.2, flip: true),
  ],
);

/// The king comes at dawn.
const danielMorning = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5800),
  lights: [
    PenLight(
      Offset(180, 90),
      170,
      .44,
      from: .3,
      motion: PenMotion(turns: 2, fade: .15),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M120 146C120 66 240 66 240 146Z',
          width: 1.2,
          accent: true,
          tint: .18,
        ),
        PenStroke(
          'M180 72L180 48M212 80L224 58M148 80L136 58M236 102L256 88M124 102L104 88',
          width: 1.1,
          accent: true,
          alpha: .75,
        ),
      ],
    ),
    PenFigure(birds, x: 36, y: 44, motion: PenMotion(turns: 1, dx: 9, dy: 5)),
    PenFigure(_pit),
    PenFigure(lion, x: 104, y: 308, scale: .9),
    PenFigure(lion, x: 262, y: 306, scale: .9, flip: true),
    PenFigure(lion, x: 188, y: 322, scale: .84),
    // Daniel is already up, without a scratch.
    PenFigure(walking, x: 256, y: 146, scale: 1.02, flip: true),
    PenFigure(manHead, x: 253, y: 57, scale: 1.02, flip: true),
    PenFigure(walking, x: 104, y: 146, scale: 1.02),
    PenFigure(manHead, x: 107, y: 57, scale: 1.02),
    PenFigure(_crown, x: 107, y: 57, scale: 1.02),
    PenFigure(
      [
        PenStroke(
          'M94 84C74 92 62 116 56 140L80 142C86 122 92 104 98 90Z',
          width: 1.1,
          accent: true,
          paper: true,
          tint: .2,
        ),
        PenStroke('M88 94C78 106 70 124 68 140', width: .8, accent: true,
            alpha: .7),
        PenStroke(
          'M282 146C278 126 292 112 310 114C328 116 334 132 328 146Z',
          width: 1.3,
          paper: true,
        ),
        PenStroke('M294 130L304 122L314 130', width: .9, alpha: .6),
        PenStroke.hatch('M284 144L284 128L296 118L304 144Z', 3, -50),
      ],
    ),
    PenFigure(
      [
        // The rope he came up on.
        PenStroke(
          'M298 150C286 144 270 146 256 152C244 160 246 190 242 220C240 232 244 240'
          ' 240 250',
          width: 1.3,
        ),
      ],
      motion: PenMotion(turns: 3, sway: 1.2, x: 256, y: 150),
    ),
  ],
);
