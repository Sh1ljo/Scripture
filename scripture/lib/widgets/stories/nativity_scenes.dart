import 'dart:ui';
import '../pen_drawing.dart';
import 'story_figures.dart';

const _twinkle = PenMotion(turns: 3, fade: .6);

const _twinkle2 = PenMotion(turns: 2, phase: .4, fade: .6);

const _starsA = [
  PenStroke(
    'M40 52L46 52M43 48L43 56M128 30L134 30M131 26L131 34M318 118L324 118'
    'M321 114L321 122',
    width: .9,
    alpha: .7,
  ),
  PenStroke('O84 84 1O176 62 1.2O236 34 0.9O340 60 1', solid: true, alpha: .6),
];

const _starsB = [
  PenStroke(
    'M66 118L71 118M68.5 114.5L68.5 121.5M204 96L209 96M206.5 92.5L206.5 99.5',
    width: .8,
    alpha: .6,
  ),
  PenStroke(
    'O24 96 1O108 58 0.9O150 108 1O330 30 1.2O60 26 1',
    solid: true,
    alpha: .6,
  ),
];

/// Mary and Joseph on the way to Bethlehem.
const nativityJourney = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5200),
  lights: [
    PenLight(
      Offset(276, 66),
      120,
      .3,
      from: .2,
      motion: PenMotion(turns: 3, fade: .3),
    ),
    PenLight(Offset(276, 190), 60, .14, from: .5),
  ],
  figures: [
    PenFigure(
      bethlehemStar,
      x: 276,
      y: 66,
      motion: PenMotion(turns: 3, fade: .25),
    ),
    PenFigure(_starsA, motion: _twinkle),
    PenFigure(_starsB, motion: _twinkle2),
    PenFigure(
      [
        PenStroke(
          'M0 214C40 190 80 186 122 204C160 184 200 178 232 196C270 184 320'
          ' 184 360 204',
          width: 1,
          alpha: .5,
        ),
        PenStroke(
          'M238 194L238 180L250 180L250 170L262 170L262 178L270 178C270 166'
          ' 286 166 286 178L286 184L298 184L298 174L310 174L310 190',
          width: 1,
          alpha: .75,
          paper: true,
        ),
        PenStroke(
          'M243 187L246 187M255 176L258 176M277 180L280 180M303 180L306 180'
          'M291 189L294 189',
          width: 1.2,
          accent: true,
        ),
        PenStroke.hatch(
          'M132 208L180 190L226 198L200 214L150 220Z',
          4,
          -30,
          alpha: .3,
        ),
        PenStroke.hatch('M4 220L60 196L110 206L70 224Z', 4, -30, alpha: .3),
        PenStroke(
          'M0 250C70 228 150 230 220 238C280 244 330 236 360 228',
          width: 1.1,
          alpha: .65,
        ),
        PenStroke.hatch(
          'M230 242L300 242L356 232L356 250L290 262Z',
          4,
          -24,
          alpha: .3,
        ),
      ],
    ),
    PenFigure(palm, x: 50, y: 293, scale: 1.25),
    PenFigure(
      palmLeaves,
      x: 50,
      y: 293,
      scale: 1.25,
      motion: PenMotion(turns: 2, sway: 1.6, x: 62, y: 177),
    ),
    PenFigure(
      [
        PenStroke(
          'M0 296C60 284 120 302 190 300C250 298 310 288 360 294',
          width: 1.4,
        ),
        PenStroke.hatch(
          'M20 298L90 300L190 304L340 296L300 312L180 318L60 312Z',
          4.4,
          -18,
          alpha: .36,
        ),
        PenStroke(
          'M30 330C90 322 150 334 210 328M250 334C290 326 320 330 344 326',
          width: .9,
          alpha: .35,
        ),
        PenStroke(
          'M22 294L18 284M25 294L25 282M28 294L33 285M330 291L326 281M333'
          ' 291L333 279M336 291L341 282',
          width: 1,
          alpha: .8,
        ),
        PenStroke(
          'M300 316C302 308 316 308 320 316ZM76 322C78 316 88 316 91 322Z',
          width: 1,
          alpha: .8,
          paper: true,
        ),
      ],
    ),
    PenFigure(donkey, x: 158, y: 300, scale: 1.2),
    PenFigure(maryRiding, x: 152, y: 300, scale: 1.2),
    PenFigure(manStanding, x: 270, y: 298, scale: 1.3),
    PenFigure(manHead, x: 274, y: 185, scale: 1.3),
    PenFigure(
      [PenStroke('M236 212C250 226 280 226 302 222', width: .9, alpha: .75)],
    ),
  ],
);

/// No room for them.
const nativityInn = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5200),
  lights: [
    PenLight(
      Offset(290, 220),
      110,
      .32,
      from: .45,
      motion: PenMotion(turns: 5, fade: .16),
    ),
  ],
  figures: [
    PenFigure(_starsA, y: -6, motion: _twinkle),
    PenFigure(
      [
        PenStroke(
          'M28 60C38 60 44 50 40 40C54 46 54 70 34 72C26 72 20 66 20 60C22'
          ' 61 25 61 28 60Z',
          width: 1.1,
          accent: true,
          tint: .14,
        ),
        PenStroke(
          'M0 214L22 214L22 188L62 188L62 206L84 206C84 184 116 184 116 206'
          'L128 206L128 226L160 226',
          width: 1,
          alpha: .55,
        ),
        PenStroke(
          'M36 198L42 198M98 214L104 214M138 236L144 236',
          width: 1.1,
          alpha: .5,
        ),
        PenStroke.hatch('M24 190L60 190L60 230L24 230Z', 3.6, -50, alpha: .28),
        // The house.
        PenStroke('M204 304L206 96L376 92L376 304Z', width: 1.3, paper: true),
        PenStroke(
          'M198 98L198 86L376 81M198 98L376 94',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M214 118L232 117M214 118L214 128L231 127M328 130L346 129M334 130'
          'L334 140M218 206L232 206M224 206L224 216M216 266L230 266M334'
          ' 226L350 226M340 226L340 236M246 108L262 107',
          width: .8,
          alpha: .4,
        ),
        PenStroke.hatch(
          'M206 100L230 100L226 300L206 300Z',
          4,
          -50,
          alpha: .32,
        ),
        PenStroke(
          'M282 116L306 115L306 142L282 142ZM294 116L294 142M282 128L306 128',
          width: 1,
          alpha: .85,
        ),
        PenStroke(
          'M246 304L246 214C246 176 326 176 326 214L326 304Z',
          width: 1.3,
          paper: true,
          tint: .1,
        ),
        PenStroke(
          'M236 304L236 214C236 164 336 164 336 214L336 304',
          width: 1.1,
          alpha: .8,
        ),
        PenStroke(
          'M240 190L250 196M256 176L262 185M286 167L286 178M316 176L310 185'
          'M332 190L322 196',
          width: .9,
          alpha: .5,
        ),
      ],
    ),
    // The innkeeper, with his lamp.
    PenFigure(manStanding, x: 298, y: 304, scale: 1.05, flip: true),
    PenFigure(hoodedHead, x: 295, y: 212, scale: 1.05, flip: true),
    PenFigure(
      [
        PenStroke('M0 304C80 298 170 308 240 304L360 304', width: 1.4),
        PenStroke('M228 304L228 313L346 313L346 304', width: 1.1, paper: true),
        PenStroke.hatch(
          'M20 306L200 308L226 316L120 326L40 318Z',
          4.4,
          -18,
          alpha: .36,
        ),
        PenStroke(
          'M60 334C110 328 170 338 220 332M260 330C290 326 316 332 340 328',
          width: .9,
          alpha: .35,
        ),
      ],
    ),
    PenFigure(donkey, x: 64, y: 306, scale: 1.08),
    PenFigure(maryRiding, x: 59, y: 306, scale: 1.08),
    PenFigure(manStanding, x: 164, y: 305, scale: 1.18),
    PenFigure(manHead, x: 168, y: 202, scale: 1.18, turn: 6),
  ],
);

/// The Child in the manger.
const nativityManger = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(166, 246),
      130,
      .34,
      from: .5,
      motion: PenMotion(turns: 3, fade: .2),
    ),
    PenLight(
      Offset(180, 50),
      70,
      .22,
      from: .3,
      motion: PenMotion(turns: 3, phase: .5, fade: .3),
    ),
  ],
  figures: [
    PenFigure(
      bethlehemStar,
      x: 180,
      y: 52,
      scale: .9,
      motion: PenMotion(turns: 3, phase: .5, fade: .25),
    ),
    PenFigure(
      [
        PenStroke(
          'M172 84L160 200M180 88L180 190M188 84L200 200',
          width: .8,
          alpha: .4,
          accent: true,
        ),
        PenStroke(
          'O96 84 1O262 80 1.1O120 60 0.9O236 58 1',
          solid: true,
          alpha: .6,
        ),
        // Posts and roof.
        PenStroke(
          'M6 128L172 14L188 14L354 128L344 138L180 28L16 138Z',
          width: 1.3,
          paper: true,
        ),
        PenStroke.hatch(
          'M10 128L174 16L186 16L350 128L344 136L180 27L16 136Z',
          3.4,
          80,
          alpha: .5,
        ),
        PenStroke('M36 126L324 126L324 136L36 136Z', width: 1.2, paper: true),
        PenStroke(
          'M42 136L42 306L54 306L54 136M306 136L306 306L318 306L318 136',
          width: 1.2,
        ),
        PenStroke.hatch('M43 137L54 137L54 304L43 304Z', 3.4, -50),
        PenStroke.hatch('M307 137L318 137L318 304L307 304Z', 3.4, -50),
        PenStroke(
          'M54 164L82 136M306 164L278 136M60 131L120 130M150 131L230 131',
          width: 1,
          alpha: .7,
        ),
        PenStroke.hatch('M56 138L110 138L76 190L56 210Z', 4.4, -38, alpha: .3),
        PenStroke.hatch(
          'M304 138L250 138L284 190L304 210Z',
          4.4,
          218,
          alpha: .3,
        ),
      ],
    ),
    PenFigure(ox, x: 246, y: 292, scale: 1.1, flip: true),
    PenFigure(
      [
        PenStroke('M8 306C90 300 260 310 352 304', width: 1.4),
        PenStroke.hatch(
          'M30 308L330 308L290 322L180 328L70 322Z',
          4.4,
          -18,
          alpha: .36,
        ),
        PenStroke(
          'M60 316L72 312M96 324L106 318M250 318L262 322M286 314L296 318M140'
          ' 334L150 330M216 334L228 336',
          width: .9,
          accent: true,
          alpha: .7,
        ),
      ],
    ),
    PenFigure(manStanding, x: 280, y: 308, scale: 1.3, flip: true),
    PenFigure(manHead, x: 275, y: 195, scale: 1.3, flip: true, turn: -10),
    PenFigure(maryKneeling, x: 92, y: 312, scale: 1.3),
    PenFigure(maryHead, x: 98, y: 218, scale: 1.3, turn: 14),
    PenFigure(manger, x: 176, y: 312, scale: 1.15),
    PenFigure(sheepLying, x: 326, y: 320, scale: 1.05, flip: true),
  ],
);

/// The angel and the shepherds.
const nativityAngel = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(196, 96),
      150,
      .36,
      from: .35,
      motion: PenMotion(turns: 3, fade: .2),
    ),
    PenLight(
      Offset(112, 296),
      60,
      .3,
      from: .6,
      motion: PenMotion(turns: 7, fade: .3),
    ),
  ],
  figures: [
    PenFigure(_starsB, y: 8, motion: _twinkle2),
    PenFigure(
      [
        PenStroke(
          'M196 6L196 -4M250 18L262 -2M142 18L130 -2M292 52L318 36M100 52L74'
          ' 36M306 104L336 104M86 104L56 104M290 150L316 164M102 150L76'
          ' 164M262 184L276 206M130 184L116 206',
          width: 1,
          accent: true,
          alpha: .65,
        ),
        PenStroke(
          'M272 24L284 10M120 24L108 10M302 78L326 72M90 78L66 72M300 128'
          'L326 136M92 128L66 136',
          width: .9,
          accent: true,
          alpha: .45,
        ),
      ],
      motion: PenMotion(turns: 3, fade: .45),
    ),
    PenFigure(
      wing,
      x: 200,
      y: 86,
      scale: 1.05,
      motion: PenMotion(turns: 4, sway: 3, x: 200, y: 86),
    ),
    PenFigure(
      wing,
      x: 192,
      y: 86,
      scale: 1.05,
      flip: true,
      motion: PenMotion(turns: 4, sway: -3, x: 192, y: 86),
    ),
    PenFigure(angel, x: 196, y: 92, scale: 1.05),
    PenFigure(
      [
        PenStroke(
          'M0 250C60 226 110 236 160 246C220 258 290 226 360 238',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M10 252L70 236L140 246L90 262Z', 4, -26, alpha: .3),
        PenStroke.hatch(
          'M230 254L300 236L356 242L356 256L280 268Z',
          4,
          -26,
          alpha: .3,
        ),
        PenStroke(
          'M0 306C60 292 120 300 190 304C260 306 310 290 360 298',
          width: 1.4,
        ),
        PenStroke.hatch(
          'M10 310L120 304L200 308L350 300L310 318L180 326L60 322Z',
          4.4,
          -18,
          alpha: .36,
        ),
        PenStroke(
          'M30 338C90 330 150 342 210 336M250 340C290 334 320 338 344 334',
          width: .9,
          alpha: .35,
        ),
        PenStroke(
          'M14 302L10 292M17 302L17 290M20 301L25 293M342 296L338 286M345'
          ' 296L345 284M348 296L353 287',
          width: 1,
          alpha: .8,
        ),
      ],
    ),
    PenFigure(sheepLying, x: 222, y: 304, scale: 1.05),
    PenFigure(sheep, x: 326, y: 298, scale: 1.1, flip: true),
    PenFigure(shepherd, x: 272, y: 306, scale: 1.1, flip: true),
    PenFigure(shepherdSitting, x: 62, y: 304, scale: 1.2),
    PenFigure(hoodedHead, x: 63, y: 241, scale: 1.15, turn: -28),
    PenFigure(sheepLying, x: 166, y: 318, scale: 1.1, flip: true),
    PenFigure(
      fire,
      x: 114,
      y: 312,
      scale: 1.05,
      motion: PenMotion(turns: 7, sway: 2.5, x: 114, y: 312),
    ),
  ],
);

/// The wise men follow the star.
const nativityMagi = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(290, 64),
      130,
      .34,
      from: .15,
      motion: PenMotion(turns: 3, fade: .3),
    ),
  ],
  figures: [
    PenFigure(
      bethlehemStar,
      x: 290,
      y: 64,
      scale: 1.2,
      motion: PenMotion(turns: 3, fade: .25),
    ),
    PenFigure(
      [
        PenStroke(
          'M272 56C220 34 160 30 96 44M270 64C224 52 180 50 132 60M274 72'
          'C240 68 214 68 186 74',
          width: .9,
          accent: true,
          alpha: .5,
        ),
      ],
      motion: PenMotion(turns: 3, fade: .5),
    ),
    PenFigure(_starsB, motion: _twinkle2),
    PenFigure(
      [
        PenStroke(
          'M0 214C50 188 96 196 140 214C190 186 250 186 300 206C324 196 346'
          ' 196 360 202',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M150 214L210 194L270 200L220 220Z', 4, 24, alpha: .3),
        PenStroke.hatch('M8 216L54 198L100 204L60 222Z', 4, 24, alpha: .3),
        PenStroke(
          'M0 282C60 262 110 246 180 250C250 254 300 268 360 258',
          width: 1.1,
          alpha: .7,
        ),
      ],
    ),
    PenFigure(camel, x: 58, y: 250, scale: .82),
    PenFigure(kingRiding, x: 55, y: 250, scale: .82),
    PenFigure(camel, x: 156, y: 240, scale: .95),
    PenFigure(kingRiding, x: 153, y: 240, scale: .95),
    PenFigure(camel, x: 270, y: 256, scale: 1.15),
    PenFigure(kingRiding, x: 266, y: 256, scale: 1.15),
    PenFigure(
      [
        PenStroke(
          'M0 276C50 270 110 262 170 262C230 264 290 286 360 282',
          width: 1.4,
        ),
        PenStroke.hatch(
          'M10 280L110 268L170 268L260 282L350 288L250 300L120 296L40 292Z',
          4.4,
          14,
          alpha: .36,
        ),
        PenStroke(
          'M10 318C80 300 140 316 200 322C260 328 320 312 356 316M40 340C90'
          ' 330 140 344 190 342',
          width: .9,
          alpha: .4,
        ),
        PenStroke(
          'M22 282L26 283M40 281L44 281M58 279L62 279M100 274L104 274M118'
          ' 272L122 272M210 274L214 275M228 278L232 279',
          width: 1.2,
          alpha: .5,
        ),
      ],
    ),
  ],
);
