import 'dart:ui';
import '../pen_drawing.dart';
import 'story_figures.dart';
import 'story_scenery.dart';

/// The last supper.
const easterSupper = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 6000),
  lights: [
    PenLight(
      Offset(180, 150),
      170,
      .4,
      from: .4,
      motion: PenMotion(turns: 4, fade: .14),
    ),
  ],
  figures: [
    PenFigure(
      [
        // The upper room.
        PenStroke('M-6 22L366 22M-6 34L366 34', width: 1.1, alpha: .7),
        PenStroke(
          'M40 22L40 34M100 22L100 34M260 22L260 34M320 22L320 34',
          width: 1,
          alpha: .6,
        ),
        PenStroke(
          'M126 196L126 104C126 60 234 60 234 104L234 196Z',
          width: 1.2,
          paper: true,
          tint: .1,
        ),
        PenStroke(
          'M118 196L118 104C118 48 242 48 242 104L242 196',
          width: 1.1,
          alpha: .8,
        ),
        PenStroke(
          'M34 150L34 96C34 74 78 74 78 96L78 150ZM282 150L282 96C282 74 326 74 326'
          ' 96L326 150Z',
          width: 1.1,
          alpha: .75,
        ),
        PenStroke('M56 82L56 150M34 116L78 116M304 82L304 150M282 116L326 116',
            width: .9, alpha: .55),
        PenStroke.hatch('M0 36L26 36L22 190L0 200Z', 4.2, -50, alpha: .34),
        PenStroke.hatch('M360 36L336 36L340 190L360 200Z', 4.2, -50,
            alpha: .34),
      ],
    ),
    PenFigure(
      lantern,
      x: 98,
      y: 36,
      scale: 1.2,
      motion: PenMotion(turns: 3, sway: 4, x: 98, y: 36),
    ),
    PenFigure(
      lantern,
      x: 262,
      y: 36,
      scale: 1.2,
      motion: PenMotion(turns: 3, phase: .4, sway: 4, x: 262, y: 36),
    ),
    // The disciples, the farther ones first.
    PenFigure(seated, x: 30, y: 226, scale: 1.24),
    PenFigure(manHead, x: 33, y: 174, scale: 1.1),
    PenFigure(seated, x: 330, y: 226, scale: 1.24, flip: true),
    PenFigure(manHead, x: 327, y: 174, scale: 1.1, flip: true),
    PenFigure(seated, x: 70, y: 224, scale: 1.24),
    PenFigure(hoodedHead, x: 73, y: 172, scale: 1.1),
    PenFigure(seated, x: 290, y: 224, scale: 1.24, flip: true),
    PenFigure(hoodedHead, x: 287, y: 172, scale: 1.1, flip: true),
    PenFigure(seated, x: 112, y: 226, scale: 1.24),
    PenFigure(manHead, x: 115, y: 174, scale: 1.1, turn: -6),
    PenFigure(seated, x: 250, y: 226, scale: 1.24, flip: true),
    PenFigure(manHead, x: 247, y: 174, scale: 1.1, flip: true, turn: -6),
    // Jesus gives thanks and breaks the bread.
    PenFigure(
      [
        PenStroke(
          'M170 152C150 158 144 184 142 228L220 228C218 186 212 160 192 152Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke(
          'M192 152C206 158 216 184 220 228L196 228C198 200 194 174 180 154Z',
          width: 1.1,
          accent: true,
          paper: true,
          tint: .18,
        ),
        PenStroke('M196 164C206 184 208 206 208 226', width: .8,
            accent: true, alpha: .7),
        PenStroke.hatch('M150 180L160 172L160 226L144 226Z', 2.6, -48),
        PenStroke(
          'M152 172C144 190 148 204 164 208L172 200C164 196 162 188 166 176Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M208 172C218 190 214 204 198 208L190 200C198 196 200 188 196 176Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M150 202C152 196 160 195 166 199C169 203 167 208 162 209C156 210 151 207'
          ' 150 202ZM212 202C210 196 202 195 196 199C193 203 195 208 200 209C206 210'
          ' 211 207 212 202Z',
          width: 1,
          paper: true,
        ),
        PenStroke(
          'M177 183L174 189L178 194L174 201C164 205 153 202 153 194C154 185 168 180'
          ' 177 183ZM185 183L188 189L184 194L188 201C198 205 209 202 209 194C208 185'
          ' 194 180 185 183Z',
          width: 1.2,
          accent: true,
          paper: true,
          tint: .22,
        ),
      ],
    ),
    PenFigure(jesusHead, x: 182, y: 138, scale: 1.4, turn: 10),
    PenFigure(
      [
        PenStroke(
          'M181 178L181 170M168 178L163 171M194 178L199 171',
          width: 1,
          accent: true,
          alpha: .7,
        ),
      ],
      motion: PenMotion(turns: 4, fade: .6),
    ),
    // The table.
    PenFigure(
      [
        PenStroke('M-10 222L370 222L370 244L-10 244Z', width: 1.4, paper: true),
        PenStroke(
          'M-10 244L370 244L370 360L-10 360Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M30 246C34 274 28 300 32 326M88 246C84 276 92 300 88 328M150 246C154 276'
          ' 148 302 152 328M212 246C208 274 216 300 212 328M272 246C276 276 270 302'
          ' 274 328M330 246C326 274 334 300 330 326',
          width: .9,
          alpha: .5,
        ),
        PenStroke.hatch('M8 250L350 250L340 270L20 272Z', 4, -50, alpha: .32),
        PenStroke(
          'M-4 318L364 318M-4 324L364 324',
          width: 1,
          accent: true,
          alpha: .7,
        ),
        // The cup.
        PenStroke(
          'M216 208L238 208C238 220 234 225 229 226L230 234L237 237L217 237L224 234'
          'L225 226C220 225 216 220 216 208Z',
          width: 1.2,
          accent: true,
          paper: true,
          tint: .24,
        ),
        PenStroke(
          'M44 236C40 230 48 227 58 227C68 227 74 230 70 236ZM100 236C96 230 104 228'
          ' 112 228C120 228 128 230 124 236ZM240 236C236 230 244 228 252 228C260'
          ' 228 268 230 264 236ZM292 236C288 230 296 227 306 227C316 227 322 230'
          ' 318 236Z',
          width: 1.1,
          paper: true,
        ),
        PenStroke(
          'M134 238C130 232 144 230 154 233C158 236 154 239 150 239ZM172 239C168'
          ' 233 182 231 192 234C196 237 192 240 188 240Z',
          width: 1,
          paper: true,
        ),
      ],
    ),
  ],
);

/// The trunk of an old olive tree.
const _olive = [
  PenStroke(
    'M-16 0C-10 -18 -18 -32 -10 -48C-8 -62 -20 -72 -34 -82M18 0C12 -16 20 -30 12'
    ' -46C10 -60 22 -70 38 -78M-10 -48C-2 -56 4 -56 12 -46M0 -52C2 -66 0 -76 4'
    ' -90',
    width: 1.5,
  ),
  PenStroke(
    'M-6 -4C0 -18 -8 -30 0 -44M6 -4C2 -16 10 -28 4 -42',
    width: .9,
    alpha: .7,
  ),
  PenStroke.hatch('M2 -2L14 -2L16 -26L11 -44L2 -46Z', 2.6, -48),
];

const _oliveLeaves = [
  PenStroke(
    'M-46 -72C-66 -74 -68 -96 -52 -100C-54 -118 -32 -126 -20 -116C-10 -132 18'
    ' -130 24 -114C40 -122 60 -108 54 -94C68 -84 56 -66 42 -70C32 -58 14 -62 6'
    ' -70C-6 -60 -20 -62 -26 -72C-32 -66 -42 -66 -46 -72Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-44 -88L-36 -92M-30 -104L-22 -106M-12 -92L-4 -96M6 -112L14 -114M20 -90L28'
    ' -94M38 -102L44 -98M-24 -80L-16 -84M4 -80L12 -84M36 -82L44 -84M-6 -114L0'
    ' -118M-50 -100L-44 -104',
    width: 1,
    alpha: .65,
  ),
  PenStroke.hatch(
    'M-50 -78L-20 -82L40 -80L50 -74L40 -70L14 -66L0 -74L-22 -70Z',
    2.8,
    -40,
  ),
];

/// Not my will, but yours.
const easterGarden = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(268, 90),
      170,
      .4,
      from: .35,
      motion: PenMotion(turns: 2, fade: .2),
    ),
  ],
  figures: [
    PenFigure(moon, x: 58, y: 58),
    PenFigure(starsA, x: 10, motion: PenMotion(turns: 3, fade: .6)),
    PenFigure(
      [
        PenStroke(
          'M0 214C44 190 100 188 150 206C200 180 270 178 320 198C334 197 348 198 360'
          ' 200',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M8 216L62 194L134 206L84 222Z', 4, 24, alpha: .3),
        PenStroke.hatch('M164 206L232 186L310 200L256 220Z', 4, 24, alpha: .3),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M296 8L236 176M312 10L282 180M326 14L326 176M280 8L200 152',
          width: .9,
          accent: true,
          alpha: .5,
        ),
      ],
      motion: PenMotion(turns: 2, fade: .5),
    ),
    PenFigure(_olive, x: 74, y: 268, scale: 1.4),
    PenFigure(
      _oliveLeaves,
      x: 74,
      y: 268,
      scale: 1.4,
      motion: PenMotion(turns: 2, sway: 1, x: 74, y: 200),
    ),
    PenFigure(
      [
        PenStroke(
          'M-10 270C60 258 130 272 190 268C250 264 310 272 370 266L370 356L-10 356Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch(
          'M10 274L190 274L350 274L300 292L160 298L50 292Z',
          4.4,
          -18,
          alpha: .38,
        ),
        PenStroke(
          'M26 336C80 328 140 340 196 334M236 340C276 332 312 340 340 335',
          width: .9,
          alpha: .4,
        ),
      ],
    ),
    // The rock he leans on.
    PenFigure(
      [
        PenStroke(
          'M252 306L258 262L278 246L312 242L340 258L354 306Z',
          width: 1.3,
          paper: true,
        ),
        PenStroke('M258 262L290 266L340 258M290 266L296 304', width: .9,
            alpha: .7),
        PenStroke.hatch('M290 266L340 258L352 304L296 304Z', 3.4, -56),
      ],
    ),
    PenFigure(maryKneeling, x: 220, y: 312, scale: 1.52),
    PenFigure(jesusHead, x: 228, y: 202, scale: 1.52, turn: -22),
    // The disciples sleep.
    PenFigure(shepherdSitting, x: 52, y: 292, scale: 1.02),
    PenFigure(hoodedHead, x: 58, y: 242, scale: 1, turn: 34),
    PenFigure(shepherdSitting, x: 110, y: 300, scale: 1.02, flip: true),
    PenFigure(manHead, x: 104, y: 250, scale: 1, flip: true, turn: 34),
    PenFigure(grass, x: 160, y: 326),
    PenFigure(grass, x: 26, y: 316),
    PenFigure(grass, x: 332, y: 326),
  ],
);

const _cross = [
  PenStroke(
    'M-6 0L-5 -112L-44 -112L-44 -124L-5 -124L-5 -146L7 -146L7 -124L46 -124L46'
    ' -112L7 -112L8 0Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke.hatch('M1 -2L7 -2L6 -144L1 -144Z', 2.4, -48),
  PenStroke.hatch('M-43 -118L45 -118L45 -113L-43 -113Z', 2.6, -48),
];

/// On the cross, seen from the front.
const _crucified = [
  PenStroke(
    'M-4 -106C-16 -108 -28 -114 -40 -122L-43 -117C-32 -106 -18 -99 -7 -96M6 -106'
    'C18 -108 30 -114 42 -122L45 -117C34 -106 20 -99 9 -96',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-8 -106C-10 -92 -8 -78 -7 -66C-8 -48 -5 -30 -3 -14L5 -14C7 -30 9 -48 8 -66'
    'C10 -78 12 -92 10 -106C4 -102 -3 -102 -8 -106Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke('M1 -98L1 -80M-4 -90C-2 -88 4 -88 6 -90M1 -50L1 -16', width: .8,
      alpha: .6),
  PenStroke(
    'M-9 -72C-3 -68 5 -68 10 -72L10 -54C4 -49 -4 -49 -9 -54Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .16,
  ),
  // His head has sunk to the side.
  PenStroke(
    'M-9 -120C-12 -112 -11 -104 -9 -98C-4 -97 6 -98 9 -101C11 -108 9 -118 6 -123C2'
    ' -128 -6 -127 -9 -120Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke.hatch('M-9 -120L-4 -126L5 -124L9 -112L9 -102L-8 -99L-11 -110Z', 1.5,
      -60,
      alpha: .7),
  PenStroke(
    'M-7 -115C-6 -120 4 -120 6 -115C6 -108 3 -102 -1 -99C-5 -102 -8 -108 -7 -115Z',
    width: 1,
    paper: true,
  ),
  PenStroke.hatch('M-7 -108L6 -109L3 -103L-1 -99L-5 -103Z', 1.3, 70, alpha: .7),
  PenStroke(
    'M-5 -112C-4 -111 -3 -111 -2 -112M1 -112C2 -111 3 -111 4 -112M-1 -110L-1 -108',
    width: .8,
  ),
  PenStroke(
    'M-9 -119C-5 -122 3 -122 7 -119M-7 -121L-9 -124M-2 -122L-1 -126M3 -121L6 -125',
    width: 1,
  ),
  PenStroke('O0 -115 15', width: 1, accent: true, alpha: .85),
];

/// Golgotha.
const easterCross = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 6200),
  lights: [
    PenLight(
      Offset(180, 130),
      170,
      .42,
      from: .5,
      motion: PenMotion(turns: 2, fade: .2),
    ),
  ],
  figures: [
    PenFigure(clouds, y: -16, motion: PenMotion(turns: 1, dx: 5)),
    PenFigure(
      [
        PenStroke.hatch('M0 40L64 52L40 120L0 150Z', 5, -28, alpha: .3),
        PenStroke.hatch('M360 40L300 52L322 120L360 150Z', 5, -28, alpha: .3),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M0 236L14 236L14 222L30 222L30 212L44 212L44 222L56 222C56 208 76 208 76'
          ' 222L88 222L88 238',
          width: 1,
          alpha: .55,
        ),
        PenStroke(
          'M-10 300C40 280 90 252 130 238C160 230 204 230 234 238C276 252 320 280'
          ' 370 296L370 356L-10 356Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch('M20 296L130 244L180 236L236 244L330 290L230 280L120 284Z',
            4.4, -18,
            alpha: .36),
        PenStroke(
          'M26 336C80 328 140 340 196 334M236 340C276 332 312 340 340 335M150 256L162'
          ' 262M206 250L218 258M96 288L108 292',
          width: .9,
          alpha: .45,
        ),
      ],
    ),
    PenFigure(_cross, x: 72, y: 276, scale: .82),
    PenFigure(_cross, x: 290, y: 272, scale: .82),
    PenFigure(_cross, x: 180, y: 252, scale: 1.34),
    PenFigure(_crucified, x: 180, y: 252, scale: 1.34),
    PenFigure(
      [
        PenStroke('M168 48L196 47L196 57L168 58Z', width: 1, paper: true),
        PenStroke('M172 53L192 52', width: .9, alpha: .7),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M134 66L118 52M226 66L242 52M116 116L96 122M244 116L264 122',
          width: 1,
          accent: true,
          alpha: .55,
        ),
      ],
      motion: PenMotion(turns: 2, fade: .5),
    ),
    // His mother and the beloved disciple.
    PenFigure(standing, x: 122, y: 312, scale: .98),
    PenFigure(maryHead, x: 126, y: 227, scale: .98, turn: -16),
    PenFigure(standing, x: 242, y: 312, scale: 1, flip: true),
    PenFigure(manHead, x: 238, y: 225, scale: .98, flip: true, turn: -16),
    PenFigure(kneeling, x: 176, y: 328, scale: .84),
    PenFigure(womanHead, x: 181, y: 270, scale: .82, turn: 20),
    PenFigure(grass, x: 44, y: 314),
    PenFigure(grass, x: 320, y: 312),
  ],
);

/// The empty tomb.
const easterTomb = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 6000),
  lights: [
    PenLight(
      Offset(232, 214),
      180,
      .52,
      from: .4,
      motion: PenMotion(turns: 3, fade: .16),
    ),
  ],
  figures: [
    PenFigure(birds, x: 48, y: 66, motion: PenMotion(turns: 1, dx: 9, dy: 5)),
    PenFigure(
      [
        PenStroke(
          'M0 220C30 206 70 206 110 218',
          width: 1,
          alpha: .5,
        ),
        // Three empty crosses, far away.
        PenStroke(
          'M52 208L52 184M44 191L60 191M34 211L34 194M28 199L40 199M70 210L70 194'
          'M64 199L76 199',
          width: 1.2,
          alpha: .7,
        ),
        // The rock with the tomb.
        PenStroke(
          'M96 280C100 230 108 196 126 176C134 140 164 112 198 106C230 84 288 86 316'
          ' 108C342 118 360 134 372 150L372 300L96 300Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke(
          'M126 176L146 188L138 214M198 106L206 124L190 138M316 108L308 126L324 140'
          'M340 180L352 196L344 214',
          width: 1,
          alpha: .6,
        ),
        PenStroke.hatch(
          'M104 270L112 212L128 180L144 190L140 220L150 274Z',
          3.8,
          -56,
          alpha: .4,
        ),
        PenStroke.hatch(
          'M320 112L356 138L366 160L366 290L330 288L336 220L326 160Z',
          3.8,
          -56,
          alpha: .4,
        ),
        PenStroke(
          'M172 292L172 212C172 156 280 156 280 212L280 292Z',
          width: 1.4,
          paper: true,
          tint: .22,
        ),
        PenStroke(
          'M162 292L162 212C162 142 290 142 290 212L290 292',
          width: 1.1,
          alpha: .8,
        ),
        // The linen on the bench.
        PenStroke('M182 262L270 262L274 282L178 282Z', width: 1.2, paper: true),
        PenStroke(
          'M192 262C196 254 214 252 222 257C232 252 248 254 252 262L250 268C240 266'
          ' 232 270 222 266C212 270 200 268 194 268Z',
          width: 1,
          paper: true,
        ),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M226 146L226 130M264 156L274 142M188 156L178 142M296 190L312 182M156 190'
          'L142 182',
          width: 1.1,
          accent: true,
          alpha: .7,
        ),
      ],
      motion: PenMotion(turns: 3, fade: .55),
    ),
    PenFigure(
      [
        PenStroke(
          'M-10 292C60 282 130 294 190 290C250 286 310 294 370 288L370 356L-10 356Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch(
          'M10 296L190 295L350 294L300 312L160 318L50 312Z',
          4.4,
          -18,
          alpha: .36,
        ),
        PenStroke(
          'M26 338C80 330 140 342 196 336',
          width: .9,
          alpha: .4,
        ),
        // The stone, rolled away.
        PenStroke('O318 262 40', width: 1.5, paper: true),
        PenStroke('M296 244L310 236L322 246M326 276L340 268M302 280L312 286',
            width: 1, alpha: .6),
        PenStroke.hatch('M286 276L300 246L316 260L340 292L318 301L296 294Z', 3.2,
            -50),
      ],
    ),
    // The angel.
    PenFigure(
      wing,
      x: 230,
      y: 214,
      scale: .72,
      motion: PenMotion(turns: 4, sway: 3, x: 230, y: 214),
    ),
    PenFigure(
      wing,
      x: 224,
      y: 214,
      scale: .72,
      flip: true,
      motion: PenMotion(turns: 4, sway: -3, x: 224, y: 214),
    ),
    PenFigure(angel, x: 227, y: 222, scale: .86),
    // The women with their spices.
    PenFigure(standing, x: 48, y: 308, scale: 1.12),
    PenFigure(womanHead, x: 52, y: 211, scale: 1.12, turn: -4),
    PenFigure(walking, x: 106, y: 316, scale: 1.18),
    PenFigure(womanHead, x: 110, y: 212, scale: 1.18, turn: -6),
    PenFigure(
      [
        PenStroke(
          'M130 240C124 234 124 222 131 219L131 213L143 213L143 219C150 222 150 234'
          ' 144 240Z',
          width: 1.1,
          accent: true,
          paper: true,
          tint: .24,
        ),
      ],
    ),
    PenFigure(grass, x: 160, y: 326),
    PenFigure(grass, x: 252, y: 324),
  ],
);

/// Jesus seen with both arms open.
const _risen = [
  PenStroke(
    'M-12 -5L-16 0L-5 1L-3 -4M6 -4L8 1L18 0L14 -5',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-7 -80C-16 -74 -17 -56 -16 -42C-17 -28 -21 -14 -26 -5C-10 1 10 1 24 -5C20'
    ' -16 17 -30 16 -42C16 -58 14 -74 7 -80Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-14 -46C-6 -42 8 -42 15 -46M-6 -41C-8 -28 -12 -16 -14 -4M3 -42C4 -28 3 -14 2'
    ' -1M10 -42C13 -28 15 -16 17 -5',
    width: .8,
    alpha: .6,
  ),
  PenStroke(
    'M8 -80C16 -72 18 -60 16 -46C12 -34 0 -28 -14 -26L-20 -14C-26 -30 -20 -44 -6'
    ' -50C4 -56 8 -66 4 -80Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .18,
  ),
  PenStroke('M12 -68C12 -54 4 -44 -10 -38', width: .8, accent: true, alpha: .7),
  PenStroke(
    'M-8 -77C-20 -72 -30 -62 -42 -60L-41 -53C-28 -52 -14 -58 -6 -66Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-10 -70L-28 -60L-40 -58L-30 -54L-10 -62Z', 2.2, -48),
  PenStroke(
    'M-42 -60C-48 -62 -53 -61 -56 -58C-52 -54 -46 -52 -41 -53',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M8 -77C20 -74 30 -68 40 -70L43 -63C32 -58 18 -58 7 -64Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M12 -68L30 -64L42 -65L30 -60L12 -62Z', 2.2, -48),
  PenStroke(
    'M40 -70C46 -73 51 -73 55 -71C52 -66 48 -63 43 -63',
    width: 1,
    paper: true,
  ),
  PenStroke('M-49 -58L-48 -57M48 -69L49 -68', width: 1.6, accent: true),
];

const _lily = [
  PenStroke('M0 0C2 -12 0 -22 3 -32M1 -12C8 -18 12 -18 16 -24', width: 1.1),
  PenStroke(
    'M3 -32C-5 -36 -5 -44 -2 -48C0 -44 2 -44 4 -50C7 -44 9 -44 12 -46C13 -40 10'
    ' -34 3 -32ZM16 -24C10 -28 11 -34 13 -37C16 -34 18 -35 20 -38C24 -32 22 -26'
    ' 16 -24Z',
    width: 1,
    accent: true,
    paper: true,
    tint: .2,
  ),
  PenStroke('M0 -4C-8 -8 -12 -16 -12 -22C-4 -20 0 -12 0 -4Z', width: 1,
      paper: true),
];

/// He is risen.
const easterRisen = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 6200),
  lights: [
    PenLight(
      Offset(206, 156),
      200,
      .5,
      from: .3,
      motion: PenMotion(turns: 2, fade: .14),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M118 214C118 98 294 98 294 214Z',
          width: 1.2,
          accent: true,
          tint: .14,
        ),
        PenStroke(
          'M206 102L206 74M248 112L260 86M164 112L152 86M280 142L302 124M132 142L110'
          ' 124M296 180L322 172M116 180L90 172',
          width: 1.1,
          accent: true,
          alpha: .8,
        ),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M227 100L232 80M185 100L180 80M266 124L280 108M146 124L132 108M290 160'
          'L312 148M122 160L100 148',
          width: .9,
          accent: true,
          alpha: .5,
        ),
      ],
      motion: PenMotion(turns: 2, fade: .6),
    ),
    PenFigure(birds, x: 38, y: 60, motion: PenMotion(turns: 1, dx: 9, dy: 5)),
    PenFigure(
      [
        PenStroke(
          'M-6 224C40 200 84 202 124 216C170 210 230 210 280 216C310 206 340 206 366'
          ' 212L366 300L-6 300Z',
          width: 1,
          alpha: .6,
          paper: true,
        ),
        PenStroke.hatch('M4 224L50 206L112 216L70 232Z', 4, 24, alpha: .3),
      ],
    ),
    PenFigure(_olive, x: 326, y: 256, scale: 1.1),
    PenFigure(
      _oliveLeaves,
      x: 326,
      y: 256,
      scale: 1.1,
      motion: PenMotion(turns: 2, sway: 1.2, x: 326, y: 200),
    ),
    PenFigure(
      [
        PenStroke(
          'M-10 288C60 278 130 290 190 286C250 282 310 290 370 284L370 356L-10 356Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch(
          'M10 292L190 291L350 290L300 308L160 314L50 308Z',
          4.4,
          -18,
          alpha: .34,
        ),
        PenStroke(
          'M26 338C80 330 140 342 196 336M236 340C276 332 312 340 340 335',
          width: .9,
          alpha: .4,
        ),
      ],
    ),
    PenFigure(_risen, x: 210, y: 308, scale: 1.56),
    PenFigure(jesusHead, x: 208, y: 168, scale: 1.52, flip: true, turn: -8),
    PenFigure(kneeling, x: 84, y: 318, scale: 1.32),
    PenFigure(womanHead, x: 92, y: 225, scale: 1.32, turn: -20),
    PenFigure(
      _lily,
      x: 290,
      y: 322,
      scale: 1.1,
      motion: PenMotion(turns: 3, sway: 2.4, x: 290, y: 322),
    ),
    PenFigure(
      _lily,
      x: 326,
      y: 314,
      flip: true,
      motion: PenMotion(turns: 3, phase: .3, sway: 2.4, x: 326, y: 314),
    ),
    PenFigure(
      _lily,
      x: 24,
      y: 322,
      motion: PenMotion(turns: 3, phase: .6, sway: 2.4, x: 24, y: 322),
    ),
    PenFigure(grass, x: 158, y: 330),
    PenFigure(grass, x: 262, y: 330),
  ],
);
