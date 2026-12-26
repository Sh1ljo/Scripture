import 'dart:ui';
import '../pen_drawing.dart';
import 'story_figures.dart';

const _twinkleS = PenMotion(turns: 3, fade: .6);

const _swellA = PenMotion(turns: 2, dx: 7, dy: 2);

const _swellB = PenMotion(turns: 2, phase: .5, dx: 7, dy: 2);

const _calmBoat = PenMotion(turns: 3, sway: 1.4, dy: 2, x: 176, y: 262);

const _evening = [
  PenStroke(
    'M0 196C40 176 84 178 120 190C160 170 214 172 250 188C290 176 330 180'
    ' 360 190',
    width: 1,
    alpha: .5,
  ),
  PenStroke.hatch('M4 196L50 182L110 190L70 198Z', 3.6, 24, alpha: .32),
  PenStroke.hatch('M140 192L190 176L240 188L210 198Z', 3.6, 24, alpha: .32),
];

/// The boat leaves in the evening.
const stormDeparture = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5200),
  lights: [
    PenLight(
      Offset(300, 178),
      150,
      .34,
      from: .2,
      motion: PenMotion(turns: 2, fade: .15),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M270 198C268 160 332 160 330 198',
          width: 1.2,
          accent: true,
          tint: .2,
        ),
        PenStroke(
          'M300 156L300 144M274 164L265 155M326 164L335 155M260 182L248 178'
          'M340 182L352 178',
          width: 1,
          accent: true,
          alpha: .7,
        ),
      ],
    ),
    PenFigure(_evening),
    PenFigure(
      [PenStroke('M0 200C90 197 250 202 360 199', width: 1.1, alpha: .7)],
    ),
    PenFigure(
      [
        PenStroke(
          'M60 70C64 64 70 64 73 69C76 64 82 64 86 69M100 92C103 87 108 87'
          ' 110 91C113 87 118 87 121 91M44 104C47 100 51 100 53 103C55'
          ' 100 59 100 62 103',
          width: 1.1,
          alpha: .75,
        ),
      ],
      motion: PenMotion(turns: 1, dx: 9, dy: 5),
    ),
    PenFigure(hull, x: 44, y: 212, scale: .26, motion: _swellB),
    PenFigure(sail, x: 44, y: 212, scale: .26, motion: _swellB),
    PenFigure(
      [
        PenStroke(
          'M280 212L320 212M272 222L330 222M284 232L316 232M270 243L334 243',
          width: 1,
          accent: true,
          alpha: .6,
        ),
        PenStroke(
          'M20 228C34 224 44 230 58 227M300 258C314 254 326 260 344 256',
          width: .9,
          alpha: .45,
        ),
      ],
      motion: _swellA,
    ),
    PenFigure(mast, x: 176, y: 262, scale: 1.12, motion: _calmBoat),
    PenFigure(sail, x: 176, y: 262, scale: 1.12, motion: _calmBoat),
    PenFigure(seated, x: 104, y: 232, scale: 1, motion: _calmBoat),
    PenFigure(hoodedHead, x: 105, y: 190, scale: .9, motion: _calmBoat),
    PenFigure(seated, x: 146, y: 236, scale: 1, motion: _calmBoat),
    PenFigure(manHead, x: 147, y: 194, scale: .9, motion: _calmBoat),
    PenFigure(seated, x: 212, y: 236, scale: 1, flip: true, motion: _calmBoat),
    PenFigure(
      manHead,
      x: 211,
      y: 194,
      scale: .9,
      flip: true,
      motion: _calmBoat,
    ),
    PenFigure(
      seated,
      x: 250,
      y: 230,
      scale: 1.06,
      flip: true,
      motion: _calmBoat,
    ),
    PenFigure(
      jesusHead,
      x: 249,
      y: 185,
      scale: .96,
      flip: true,
      motion: _calmBoat,
    ),
    PenFigure(hull, x: 176, y: 262, scale: 1.12, motion: _calmBoat),
    PenFigure(
      [
        PenStroke('M118 226L70 292M116 225L112 230', width: 1.8),
        PenStroke('M74 284L62 300L70 303L79 288Z', width: 1.1, paper: true),
      ],
      motion: PenMotion(turns: 3, sway: 3, x: 118, y: 226),
    ),
    PenFigure(
      [
        PenStroke(
          'M20 282C50 274 70 288 100 281C130 274 160 288 190 281C220 274 250'
          ' 288 280 280C300 275 324 284 346 279',
          width: 1.2,
          alpha: .85,
        ),
        PenStroke.hatch(
          'M74 284L270 284L240 294L110 294Z',
          3.4,
          -14,
          alpha: .45,
        ),
      ],
      motion: _swellB,
    ),
    PenFigure(
      [
        PenStroke(
          'M0 302C30 296 60 308 96 302M140 306C170 298 210 310 250 303M286'
          ' 300C310 294 336 304 360 299M40 324C76 317 110 330 150 323'
          'M200 328C240 320 280 332 330 324',
          width: 1,
          alpha: .5,
        ),
      ],
      motion: _swellA,
    ),
  ],
);

const _stormBoat = PenMotion(
  turns: 4,
  tilt: -13,
  sway: 5,
  dy: 6,
  x: 180,
  y: 226,
);

const _cloud = [
  PenStroke(
    'M-10 66C10 50 26 58 34 66C46 44 78 44 88 62C104 46 132 50 138 68C156 54'
    ' 186 56 194 72C212 56 244 60 250 74C268 58 300 58 308 72C322 60 350'
    ' 60 370 70',
    width: 1.2,
    alpha: .85,
  ),
  PenStroke(
    'M20 40C34 26 58 28 66 40M150 38C164 22 192 24 202 38M270 40C284 28 306'
    ' 28 314 40',
    width: 1,
    alpha: .5,
  ),
  PenStroke.hatch(
    'M0 4L360 4L360 64L310 66L250 68L196 66L140 62L88 56L36 60L0 60Z',
    4.2,
    -28,
    alpha: .4,
  ),
  PenStroke.hatch('M0 4L360 4L360 40L200 46L80 40L0 44Z', 6, 24, alpha: .3),
];

const _rain = [
  PenStroke(
    'M20 90L12 118M58 104L50 132M96 84L88 112M134 100L126 128M170 88L162 116'
    'M212 104L204 132M250 86L242 114M288 100L280 128M326 88L318 116M352'
    ' 108L344 136M36 150L28 178M80 164L72 192M322 156L314 184M276 146'
    'L268 174',
    width: .8,
    alpha: .5,
  ),
];

/// The storm.
const stormWaves = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5200),
  lights: [
    PenLight(
      Offset(294, 110),
      130,
      .5,
      from: .3,
      motion: PenMotion(turns: 3, phase: .13, flash: true),
    ),
  ],
  figures: [
    PenFigure(_cloud, motion: PenMotion(turns: 1, dx: 6)),
    PenFigure(
      [
        PenStroke(
          'M296 72L280 104L294 102L274 142L282 141L262 176',
          width: 1.5,
          accent: true,
        ),
      ],
      motion: PenMotion(turns: 3, phase: .13, flash: true),
    ),
    PenFigure(_rain, motion: PenMotion.fall(-28, 98, turns: 11)),
    PenFigure(
      _rain,
      x: 18,
      y: 26,
      motion: PenMotion.fall(-28, 98, turns: 11, phase: .33),
    ),
    PenFigure(
      _rain,
      x: -14,
      y: 50,
      motion: PenMotion.fall(-28, 98, turns: 11, phase: .66),
    ),
    PenFigure(
      crest,
      x: 66,
      y: 238,
      scale: 1.15,
      motion: PenMotion(turns: 4, dx: 9, dy: 6),
    ),
    PenFigure(
      crest,
      x: 330,
      y: 244,
      scale: 1.05,
      flip: true,
      motion: PenMotion(turns: 4, phase: .3, dx: 9, dy: 6),
    ),
    PenFigure(mast, x: 180, y: 240, scale: .95, motion: _stormBoat),
    PenFigure(
      [
        PenStroke('M-60 -138L64 -148', width: 1.8),
        PenStroke(
          'M-56 -138C-20 -134 30 -138 60 -147C82 -128 88 -110 84 -96C74 -104'
          ' 70 -100 66 -90C58 -100 50 -98 46 -86C36 -98 26 -98 20 -84C10'
          ' -98 0 -96 -8 -86C-14 -98 -26 -98 -32 -92C-36 -110 -46 -126'
          ' -56 -138Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M-20 -137C-14 -122 -12 -108 -12 -96M22 -140C32 -126 36 -112 36 -98',
          width: .8,
          alpha: .55,
        ),
        PenStroke.hatch(
          'M30 -138L60 -146L82 -116L78 -102L48 -92L40 -112Z',
          3,
          -50,
          alpha: .4,
        ),
      ],
      x: 180,
      y: 240,
      scale: .95,
      motion: _stormBoat,
    ),
    PenFigure(seated, x: 122, y: 214, scale: .9, turn: -14, motion: _stormBoat),
    PenFigure(
      hoodedHead,
      x: 113,
      y: 178,
      scale: .82,
      turn: -10,
      motion: _stormBoat,
    ),
    PenFigure(seated, x: 160, y: 218, scale: .9, turn: 8, motion: _stormBoat),
    PenFigure(
      manHead,
      x: 166,
      y: 181,
      scale: .82,
      turn: 12,
      motion: _stormBoat,
    ),
    PenFigure(
      seated,
      x: 216,
      y: 218,
      scale: .9,
      flip: true,
      turn: 6,
      motion: _stormBoat,
    ),
    PenFigure(
      manHead,
      x: 219,
      y: 180,
      scale: .82,
      turn: -12,
      motion: _stormBoat,
    ),
    PenFigure(
      [
        PenStroke(
          'M126 196L144 158L149 160M212 194C204 176 196 166 188 162',
          width: 1.6,
        ),
      ],
      motion: _stormBoat,
    ),
    PenFigure(hull, x: 180, y: 240, scale: .95, motion: _stormBoat),
    PenFigure(
      crest,
      x: 96,
      y: 312,
      scale: 1.25,
      motion: PenMotion(turns: 4, phase: .55, dx: 11, dy: 7),
    ),
    PenFigure(
      crest,
      x: 282,
      y: 318,
      scale: 1.2,
      flip: true,
      motion: PenMotion(turns: 4, phase: .8, dx: 11, dy: 7),
    ),
    PenFigure(
      [
        PenStroke(
          'M0 336C40 326 80 340 130 332C190 322 240 340 290 332C320 328 344'
          ' 334 360 330',
          width: 1.2,
          alpha: .8,
        ),
      ],
      motion: PenMotion(turns: 4, dx: 8, dy: 3),
    ),
  ],
);

/// Jesus asleep in the stern, and a disciple waking him.
const stormAsleep = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(56, 116),
      110,
      .34,
      from: .35,
      motion: PenMotion(turns: 5, fade: .25),
    ),
    PenLight(Offset(118, 232), 70, .16, from: .6),
  ],
  figures: [
    PenFigure(_rain, motion: PenMotion.fall(-28, 98, turns: 11)),
    PenFigure(
      _rain,
      x: 18,
      y: -34,
      motion: PenMotion.fall(-28, 98, turns: 11, phase: .5),
    ),
    PenFigure(
      [
        PenStroke.hatch(
          'M0 4L360 4L360 44L240 52L120 44L0 50Z',
          4.6,
          -28,
          alpha: .36,
        ),
        PenStroke(
          'M0 52C30 38 60 42 74 54C96 38 130 42 144 56C170 42 206 44 220 58'
          'C246 44 280 46 294 58C316 48 340 48 360 56',
          width: 1.1,
          alpha: .7,
        ),
      ],
      motion: PenMotion(turns: 1, dx: 6),
    ),
    PenFigure(
      crest,
      x: 296,
      y: 196,
      scale: 1.3,
      flip: true,
      motion: PenMotion(turns: 4, dx: 9, dy: 6),
    ),
    PenFigure(
      crest,
      x: 128,
      y: 190,
      scale: .9,
      motion: PenMotion(turns: 4, phase: .4, dx: 9, dy: 6),
    ),
    PenFigure(
      [
        PenStroke('M30 86C24 74 42 66 56 78', width: 1.6),
        PenStroke('M18 116C16 100 22 84 34 74', width: 1.3),
      ],
    ),
    PenFigure(
      lantern,
      x: 56,
      y: 78,
      scale: 1.8,
      motion: PenMotion(turns: 4, sway: 9, x: 56, y: 78),
    ),
    // The inside of the stern.
    PenFigure(
      [
        PenStroke(
          'M18 112C22 176 44 232 92 268L370 276L370 196C280 210 190 204 120'
          ' 184C78 172 40 148 18 112Z',
          width: 1.3,
          paper: true,
        ),
        PenStroke(
          'M28 144C70 186 130 206 210 214C270 219 320 216 360 210M46 184C90'
          ' 214 150 232 220 238C280 242 330 240 360 236',
          width: .9,
          alpha: .55,
        ),
        PenStroke(
          'M96 176C96 200 106 236 122 268M170 200C168 224 172 250 180 270'
          'M250 208C248 230 250 252 254 272M330 202C328 226 330 250 332'
          ' 274',
          width: 1,
          alpha: .6,
        ),
        PenStroke.hatch(
          'M30 150L90 184L180 206L170 236L70 238Z',
          3.8,
          -46,
          alpha: .34,
        ),
      ],
    ),
    // A disciple bends down to wake him.
    PenFigure(seated, x: 252, y: 236, scale: 1.75, flip: true, turn: -16),
    PenFigure(hoodedHead, x: 218, y: 166, scale: 1.55, flip: true, turn: -18),
    PenFigure(seated, x: 326, y: 238, scale: 1.55, flip: true, turn: 4),
    PenFigure(manHead, x: 326, y: 170, scale: 1.4, flip: true, turn: 8),
    PenFigure(
      [
        PenStroke(
          'M66 250C64 236 84 232 104 234C124 234 142 238 142 252C144 266 134'
          ' 272 116 272L84 272C70 270 66 262 66 250Z',
          width: 1.2,
          accent: true,
          paper: true,
          tint: .14,
        ),
        PenStroke(
          'M80 236C76 248 78 262 84 271M96 234C92 248 94 262 98 272M128 236'
          'C130 248 130 262 126 271',
          width: .9,
          accent: true,
          alpha: .6,
        ),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M122 238C140 222 168 220 196 226C222 214 246 214 262 232C290 238'
          ' 316 246 336 262L338 280L140 282C124 276 114 252 122 238Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke(
          'M150 236C170 246 200 250 226 240M226 240C240 246 250 258 256 276'
          'M196 226C210 232 216 244 214 262M262 232C276 246 290 262 296'
          ' 278',
          width: .9,
          alpha: .65,
        ),
        PenStroke.hatch(
          'M136 258L210 262L256 256L320 264L336 278L142 280Z',
          3.2,
          -46,
        ),
        PenStroke(
          'M132 246C146 254 164 258 180 254L196 246L199 252C188 264 158 268'
          ' 138 260',
          width: 1.1,
          paper: true,
        ),
        PenStroke(
          'M196 246C202 243 207 244 209 247C206 251 202 252 199 252',
          width: 1,
          paper: true,
        ),
        PenStroke(
          'M338 270C346 266 352 268 354 274C352 280 344 281 338 280',
          width: 1,
          paper: true,
        ),
      ],
    ),
    PenFigure(jesusHead, x: 112, y: 234, scale: 1.4, turn: -78),
    PenFigure(
      [
        PenStroke('M108 230C108 228 109 226 110 225', width: 1),
        PenStroke(
          'M234 196C214 208 196 214 176 220L172 228C194 230 222 222 246 212',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M176 220C168 218 160 220 156 224C160 228 166 229 172 228',
          width: 1,
          paper: true,
        ),
        PenStroke('M60 268C130 276 260 284 360 280', width: 1.5),
        PenStroke(
          'M84 284C160 292 270 296 360 292M110 304C190 310 280 312 350 308',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M84 278L356 286L350 304L140 302Z', 4, -18, alpha: .36),
      ],
    ),
  ],
);

const _afterBoat = PenMotion(turns: 3, sway: 1.6, dy: 3, x: 180, y: 290);

/// “Be still!”
const stormCommand = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(196, 110),
      170,
      .36,
      from: .4,
      motion: PenMotion(turns: 2, fade: .15),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M-6 54C16 38 44 42 54 56C72 42 98 44 106 60M262 58C276 42 304 42'
          ' 314 56C326 46 346 46 366 54',
          width: 1.1,
          alpha: .7,
        ),
        PenStroke.hatch('M0 6L96 6L104 50L50 48L0 48Z', 4.6, -28, alpha: .36),
        PenStroke.hatch(
          'M270 6L360 6L360 48L312 50L264 50Z',
          4.6,
          -28,
          alpha: .36,
        ),
      ],
      motion: PenMotion(turns: 1, dx: 5),
    ),
    PenFigure(
      [
        PenStroke(
          'M186 28L186 8M228 38L238 20M144 38L134 20M260 66L278 54M112 66L94'
          ' 54M276 102L298 98M98 104L76 100M276 138L296 144',
          width: 1,
          accent: true,
          alpha: .65,
        ),
        PenStroke(
          'M206 30L210 14M166 30L162 14M246 50L258 36M126 50L114 36M270 84'
          'L288 76M104 84L86 78',
          width: .9,
          accent: true,
          alpha: .4,
        ),
      ],
      motion: PenMotion(turns: 2, fade: .5),
    ),
    PenFigure(
      crest,
      x: 318,
      y: 262,
      scale: 1.25,
      flip: true,
      motion: PenMotion(turns: 2, dx: 7, dy: 5),
    ),
    PenFigure(
      crest,
      x: 34,
      y: 262,
      scale: 1.05,
      motion: PenMotion(turns: 2, phase: .4, dx: 7, dy: 5),
    ),
    PenFigure(commanding, x: 178, y: 270, scale: 1.55, motion: _afterBoat),
    PenFigure(
      jesusHead,
      x: 183,
      y: 134,
      scale: 1.5,
      turn: -4,
      motion: _afterBoat,
    ),
    PenFigure(seated, x: 96, y: 258, scale: 1.3, turn: 6, motion: _afterBoat),
    PenFigure(
      hoodedHead,
      x: 103,
      y: 204,
      scale: 1.15,
      turn: -16,
      motion: _afterBoat,
    ),
    PenFigure(
      seated,
      x: 252,
      y: 262,
      scale: 1.25,
      flip: true,
      motion: _afterBoat,
    ),
    PenFigure(
      manHead,
      x: 249,
      y: 210,
      scale: 1.1,
      flip: true,
      turn: 18,
      motion: _afterBoat,
    ),
    PenFigure(hull, x: 176, y: 294, scale: 1.45, motion: _afterBoat),
    PenFigure(
      [
        PenStroke(
          'M0 312C40 300 76 318 116 310C160 300 204 318 246 309C284 301 324'
          ' 316 360 308',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch('M10 314L350 314L320 326L40 328Z', 4, -14, alpha: .4),
      ],
      motion: PenMotion(turns: 2, dx: 8, dy: 3),
    ),
    PenFigure(
      [
        PenStroke(
          'M10 334C50 326 90 340 140 332M190 336C230 328 280 340 340 331',
          width: 1,
          alpha: .5,
        ),
      ],
      motion: PenMotion(turns: 2, phase: .5, dx: 8, dy: 2),
    ),
  ],
);

const _nightBoat = PenMotion(turns: 2, sway: .9, dy: 1.5, x: 170, y: 236);

/// The great calm.
const stormCalm = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(286, 70),
      120,
      .28,
      from: .2,
      motion: PenMotion(turns: 2, fade: .2),
    ),
    PenLight(Offset(236, 176), 50, .16, from: .6),
  ],
  figures: [
    PenFigure(
      [
        PenStroke('O286 70 22', width: 1.2, accent: true, tint: .16),
        PenStroke.hatch(
          'M290 52L304 62L306 78L294 90L286 88L296 70Z',
          2.4,
          -48,
          accent: true,
          alpha: .4,
        ),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M50 56L57 56M53.5 51.5L53.5 60.5M150 34L156 34M153 30L153 38M340'
          ' 128L346 128M343 124L343 132M214 60L219 60M216.5 56.5L216.5'
          ' 63.5',
          width: .9,
          alpha: .7,
        ),
        PenStroke(
          'O92 92 1O28 120 1.1O196 104 .9O322 26 1',
          solid: true,
          alpha: .6,
        ),
      ],
      motion: _twinkleS,
    ),
    PenFigure(
      [
        PenStroke(
          'M104 56L109 56M106.5 52.5L106.5 59.5M22 32L27 32M24.5 28.5L24.5'
          ' 35.5M250 120L255 120M252.5 116.5L252.5 123.5',
          width: .8,
          alpha: .6,
        ),
        PenStroke(
          'O70 26 1O240 26 1.1O60 134 .9O310 112 1',
          solid: true,
          alpha: .6,
        ),
      ],
      motion: PenMotion(turns: 2, phase: .4, fade: .6),
    ),
    PenFigure(_evening, y: 8),
    PenFigure(
      [PenStroke('M0 208C90 205 250 210 360 207', width: 1.1, alpha: .7)],
    ),
    PenFigure(mast, x: 170, y: 240, scale: .92, motion: _nightBoat),
    PenFigure(
      [
        PenStroke('M-60 -138L64 -148', width: 1.8),
        PenStroke(
          'M-58 -138C-40 -128 -30 -128 -20 -134C-8 -126 6 -128 18 -138C30'
          ' -130 48 -132 62 -147',
          width: 1.2,
          paper: true,
        ),
      ],
      x: 170,
      y: 240,
      scale: .92,
      motion: _nightBoat,
    ),
    PenFigure(seated, x: 108, y: 216, scale: .84, motion: _nightBoat),
    PenFigure(hoodedHead, x: 109, y: 181, scale: .76, motion: _nightBoat),
    PenFigure(seated, x: 142, y: 219, scale: .84, motion: _nightBoat),
    PenFigure(manHead, x: 143, y: 184, scale: .76, motion: _nightBoat),
    PenFigure(seated, x: 194, y: 219, scale: .84, motion: _nightBoat),
    PenFigure(
      hoodedHead,
      x: 195,
      y: 184,
      scale: .76,
      turn: -8,
      motion: _nightBoat,
    ),
    PenFigure(
      seated,
      x: 234,
      y: 214,
      scale: .92,
      flip: true,
      motion: _nightBoat,
    ),
    PenFigure(
      jesusHead,
      x: 233,
      y: 175,
      scale: .84,
      flip: true,
      motion: _nightBoat,
    ),
    PenFigure(hull, x: 170, y: 240, scale: .92, motion: _nightBoat),
    PenFigure(
      [
        PenStroke(
          'M84 258C120 255 220 260 262 256M100 268L240 268M122 278L226 277'
          'M146 288L206 288M158 298L190 298',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M92 258L252 258L226 272L116 272Z', 3.4, 0, alpha: .34),
      ],
      motion: PenMotion(turns: 2, dx: 4),
    ),
    PenFigure(
      [
        PenStroke(
          'M272 222L300 222M264 234L308 234M274 246L298 246M260 259L312 259'
          'M276 272L298 272M266 287L306 287',
          width: 1,
          accent: true,
          alpha: .6,
        ),
      ],
      motion: PenMotion(turns: 2, phase: .3, dx: 5, fade: .3),
    ),
    PenFigure(
      [
        PenStroke(
          'M10 236C24 233 40 238 54 235M20 280C40 276 58 283 78 279M316 304'
          'C330 301 344 306 356 303M60 316C90 311 120 320 152 315M206'
          ' 322C236 317 264 326 296 321',
          width: .9,
          alpha: .4,
        ),
      ],
      motion: _swellA,
    ),
  ],
);
