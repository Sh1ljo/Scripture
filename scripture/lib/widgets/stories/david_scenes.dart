import 'dart:ui';
import '../pen_drawing.dart';
import 'story_figures.dart';
import 'story_scenery.dart';

const _davidHead = [
  PenStroke(
    'M-3 -10C3 -11 7 -7 7 -2L9 1L7 2C7 6 4 9 0 9C-4 8 -7 3 -7 -3Z',
    width: 1,
    paper: true,
  ),
  PenStroke('M2 -1C3 0 4 0 5 -1M3 5C4 6 5 6 6 5', width: .8),
  PenStroke(
    'M7 -5C10 -11 4 -16 -1 -14C-6 -18 -13 -14 -12 -8C-17 -4 -14 3 -11 4C-12 8'
    ' -8 11 -5 8C-6 4 -6 1 -4 -2C-2 -6 3 -4 7 -5Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke.hatch(
    'M6 -8L0 -13L-9 -12L-13 -2L-9 7L-6 4L-4 -4Z',
    1.6,
    -60,
    width: .8,
    alpha: .7,
  ),
  PenStroke(
    'M8 -8C2 -10 -6 -10 -13 -6',
    width: 1.4,
    accent: true,
  ),
];

/// A boy in a short tunic, without arms or head.
const _davidBody = [
  PenStroke(
    'M-9 -30L-13 -16L-16 -3L-19 1L-7 1L-6 -2L-5 -16L0 -28',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M4 -28L8 -15L9 -2L9 1L21 1L16 -3L15 -16L14 -30',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-16 -5L-6 -4M-15 -9L-6 -8M9 -4L16 -5M9 -8L15 -9',
    width: .9,
    alpha: .7,
  ),
  PenStroke(
    'M-5 -70C-13 -66 -14 -54 -13 -45C-15 -38 -18 -31 -20 -25C-8 -21 8 -21 21'
    ' -26C18 -33 14 -40 12 -47C13 -56 10 -67 5 -71Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-13 -46C-6 -42 6 -42 12 -46M-13 -43C-6 -39 6 -39 13 -43',
    width: .9,
  ),
  PenStroke(
    'M-7 -39C-9 -33 -11 -28 -12 -24M2 -40C3 -34 3 -28 3 -23M8 -40C10 -34 12'
    ' -29 14 -25',
    width: .8,
    alpha: .6,
  ),
  PenStroke.hatch('M-13 -41L-5 -39L-9 -24L-18 -26Z', 2.4, -48),
];

/// The shepherd's bag at his side.
const _bag = [
  PenStroke('M5 -70C-2 -60 -10 -50 -14 -42', width: 1.1),
  PenStroke(
    'M-22 -42L-8 -41C-6 -34 -8 -28 -13 -27C-20 -26 -25 -32 -22 -42Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .2,
  ),
  PenStroke('M-22 -40C-18 -34 -12 -34 -8 -39', width: .9, accent: true),
];

const _harp = [
  PenStroke(
    'M-8 24C-18 8 -18 -14 -8 -28C-6 -18 4 -14 16 -18L20 -12C14 4 6 16 -2 26Z',
    width: 1.3,
    accent: true,
    tint: .12,
  ),
  PenStroke(
    'M-8 -20L-8 20M-3 -15L-4 18M3 -12L1 14M9 -12L6 8M14 -13L11 0',
    width: .7,
    alpha: .7,
  ),
];

/// Notes in the air.
const _music = [
  PenStroke(
    'M0 0L4 -16L10 -13M22 -14L26 -30L33 -27M46 -6L50 -22',
    width: 1.1,
    accent: true,
  ),
  PenStroke('O-2 1 2.6O20 -13 2.6O44 -5 2.6', width: 1, accent: true, tint: .5),
];

/// The youngest son looks after the sheep.
const davidFlock = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(296, 78),
      140,
      .3,
      from: .2,
      motion: PenMotion(turns: 2, fade: .2),
    ),
  ],
  figures: [
    PenFigure(sun, x: 296, y: 78),
    PenFigure(
      sunRays,
      x: 296,
      y: 78,
      motion: PenMotion(turns: 1, sway: 9, x: 296, y: 78),
    ),
    PenFigure(birds, x: 180, y: 54, motion: PenMotion(turns: 1, dx: 9, dy: 5)),
    PenFigure(
      [
        PenStroke(
          'M0 206C50 178 100 180 146 198C200 168 270 168 320 190C336 188 350 189'
          ' 360 191',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M8 208L66 186L134 198L86 214Z', 4, 24, alpha: .3),
        PenStroke.hatch('M162 200L230 176L312 190L256 212Z', 4, 24, alpha: .3),
        // Bethlehem on its hill.
        PenStroke(
          'M206 176L206 164L218 164L218 156L230 156L230 162L242 162C242 152 256'
          ' 152 256 162L268 162L268 174',
          width: 1,
          alpha: .7,
          paper: true,
        ),
        PenStroke(
          'M0 250C80 222 170 222 240 236C290 246 330 244 360 238',
          width: 1.2,
          alpha: .75,
        ),
      ],
    ),
    PenFigure(tree, x: 66, y: 252, scale: 1.55),
    PenFigure(
      leaves,
      x: 66,
      y: 252,
      scale: 1.55,
      motion: PenMotion(turns: 2, sway: 1.2, x: 66, y: 190),
    ),
    PenFigure(sheepGrazing, x: 222, y: 244, scale: .74),
    PenFigure(sheep, x: 316, y: 250, scale: .78, flip: true),
    PenFigure(
      [
        PenStroke(
          'M-10 310C60 284 150 278 220 286C280 292 320 300 370 294L370 356L-10'
          ' 356Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke.hatch(
          'M10 312L110 290L220 292L350 300L280 316L120 316L40 322Z',
          4.4,
          -18,
          alpha: .34,
        ),
        PenStroke(
          'M24 336C80 328 150 340 210 333M244 338C284 331 316 338 346 333',
          width: .9,
          alpha: .4,
        ),
        // The stone he sits on.
        PenStroke(
          'M112 306C104 286 114 264 134 260C154 256 178 260 186 274C194 288 192'
          ' 300 186 308Z',
          width: 1.3,
          paper: true,
        ),
        PenStroke.hatch('M112 300L132 266L158 262L150 306Z', 3.4, -56,
            alpha: .4),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M182 280L198 296L196 306L212 306L208 298L200 276M164 284L172 302L168'
          ' 311L186 311L182 302L180 282',
          width: 1.2,
          paper: true,
        ),
      ],
    ),
    PenFigure(shepherdSitting, x: 148, y: 290, scale: 1.5),
    PenFigure(_harp, x: 184, y: 236, scale: 1.3),
    PenFigure(
      [
        PenStroke(
          'M146 236C158 248 170 246 184 236L188 242C176 256 158 258 144 246',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M184 236C188 232 192 231 195 233C194 238 191 241 188 242',
          width: 1,
          paper: true,
        ),
      ],
    ),
    PenFigure(_davidHead, x: 150, y: 207, scale: 1.5, turn: 8),
    PenFigure(
      _music,
      x: 212,
      y: 188,
      motion: PenMotion(turns: 3, dx: 5, dy: 5, fade: .5),
    ),
    PenFigure(sheepLying, x: 260, y: 304, scale: 1.25, flip: true),
    PenFigure(sheep, x: 318, y: 324, scale: 1.2, flip: true),
    PenFigure(sheepLying, x: 54, y: 326, scale: 1.2),
    PenFigure(grass, x: 226, y: 326),
    PenFigure(grass, x: 20, y: 314),
  ],
);

/// Faces right; its helmet is part of it.
const _goliath = [
  PenStroke(
    'M-16 -126C-34 -104 -36 -60 -46 -16C-34 -12 -20 -12 -8 -16L10 -120Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .22,
  ),
  PenStroke(
    'M-22 -108C-28 -80 -30 -50 -36 -18M-14 -100C-20 -70 -20 -44 -24 -16',
    width: .8,
    accent: true,
    alpha: .7,
  ),
  // His legs.
  PenStroke(
    'M-18 -60L-20 -34L-18 -8L-24 0L-2 0L-4 -8L-2 -34L0 -58ZM4 -58L6 -34L8 -8'
    'L6 0L30 0L22 -9L22 -34L22 -60Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-20 -36C-14 -40 -8 -40 -2 -36M6 -36C12 -40 18 -40 22 -36M-19 -10L-4 -10'
    'M8 -10L22 -11M-12 -36L-12 -12M14 -36L15 -12',
    width: .9,
    alpha: .8,
  ),
  PenStroke.hatch('M-19 -36L-12 -37L-12 -11L-18 -10Z', 2, -48, alpha: .6),
  PenStroke.hatch('M7 -36L13 -37L14 -11L9 -10Z', 2, -48, alpha: .6),
  PenStroke(
    'M-22 -82L-29 -53L-20 -56L-12 -51L-3 -55L6 -51L14 -55L22 -51L29 -54L22 -82Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke('M-14 -80L-19 -56M-5 -80L-7 -54M4 -80L6 -53M13 -80L18 -54',
      width: .9, alpha: .7),
  PenStroke(
    'M-18 -128C-28 -116 -26 -96 -23 -79C-10 -75 10 -75 23 -79C27 -96 28 -116 17'
    ' -128Z',
    width: 1.3,
    paper: true,
  ),
  // The scales of his armour.
  PenStroke(
    'M-23 -114C-20 -109 -16 -109 -13 -114C-10 -109 -6 -109 -3 -114C0 -109 4 -109'
    ' 7 -114C10 -109 14 -109 17 -114C20 -110 22 -110 24 -114M-24 -104C-20 -99'
    ' -15 -99 -12 -104C-9 -99 -5 -99 -2 -104C1 -99 5 -99 8 -104C11 -99 15 -99'
    ' 18 -104C20 -100 23 -100 25 -104M-24 -94C-21 -89 -16 -89 -13 -94C-10 -89'
    ' -6 -89 -3 -94C0 -89 4 -89 7 -94C10 -89 14 -89 17 -94C20 -90 22 -90 25'
    ' -94',
    width: .8,
    alpha: .65,
  ),
  PenStroke('M-23 -84C-10 -80 10 -80 23 -84', width: 1, accent: true),
  // The arm with the spear.
  PenStroke('M53 6L47 -196', width: 1.8),
  PenStroke(
    'M47 -196L39 -204L46 -228L54 -204Z',
    width: 1.2,
    paper: true,
    tint: .1,
  ),
  PenStroke.hatch('M47 -198L46 -226L53 -205Z', 1.8, -48, alpha: .7),
  PenStroke(
    'M10 -126C24 -128 32 -118 35 -108L48 -98L46 -88C36 -88 24 -94 18 -104Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke.hatch('M14 -108L30 -98L46 -91L38 -89L24 -95Z', 2.2, -48),
  PenStroke(
    'M45 -99C48 -103 54 -103 57 -99C59 -94 56 -89 51 -88C46 -88 44 -93 45 -99Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M6 -128C14 -134 28 -130 30 -118C24 -114 14 -114 8 -118Z',
    width: 1.2,
    paper: true,
  ),
  // His head.
  PenStroke(
    'M-6 -132L-7 -150C-4 -158 8 -158 10 -150L13 -145L10 -143C10 -136 8 -130 2'
    ' -128Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M10 -142C12 -132 8 -122 2 -122C-6 -124 -8 -134 -7 -144C-3 -138 5 -138 10'
    ' -142Z',
    width: 1,
    paper: true,
  ),
  PenStroke.hatch('M10 -141L4 -123L-3 -125L-7 -142Z', 1.6, 70, alpha: .75),
  PenStroke('M4 -149L9 -147M5 -146L8 -146', width: 1),
  PenStroke(
    'M12 -151C13 -166 -14 -168 -14 -150L-13 -132L-6 -132L-6 -149Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-13 -150L-6 -150L-6 -133L-12 -133Z', 1.8, -48),
  PenStroke('M12 -151C4 -154 -6 -154 -14 -150', width: 1, accent: true),
  PenStroke(
    'M-14 -152C-24 -170 -4 -184 14 -172C18 -169 18 -164 14 -160C8 -168 -6 -168'
    ' -10 -156Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .26,
  ),
  // His shield.
  PenStroke('O-22 -92 27', width: 1.4, paper: true),
  PenStroke('O-22 -92 21', width: .9, accent: true, tint: .1),
  PenStroke('O-22 -92 6', width: 1.1, paper: true),
  PenStroke(
    'M-22 -99L-22 -112M-22 -85L-22 -72M-15 -92L-2 -92M-29 -92L-42 -92',
    width: .9,
    accent: true,
    alpha: .8,
  ),
  PenStroke.hatch('M-46 -84L-22 -78L0 -84L-10 -70L-32 -70Z', 2.6, -48),
];

const _tents = [
  PenStroke(
    'M0 0L24 -36L52 0ZM42 0L68 -42L98 0Z',
    width: 1.1,
    alpha: .8,
    paper: true,
  ),
  PenStroke(
    'M24 -36L20 0M24 -36L30 0M68 -42L64 0M68 -42L75 0M24 -36L24 -46M68 -42L68'
    ' -52',
    width: .9,
    alpha: .6,
  ),
  PenStroke('M24 -46L34 -43L24 -40ZM68 -52L78 -49L68 -46Z', width: .9,
      accent: true, tint: .25),
  PenStroke.hatch('M24 -36L30 0L50 0Z', 3, -50, alpha: .4),
  PenStroke.hatch('M68 -42L75 0L96 0Z', 3, -50, alpha: .4),
];

const _field = [
  PenStroke(
    'M-10 300C60 290 130 298 190 294C250 290 310 298 370 292L370 420L-10 420Z',
    width: 1.4,
    paper: true,
  ),
  PenStroke.hatch(
    'M10 304L190 299L350 298L300 316L160 322L50 316Z',
    4.4,
    -18,
    alpha: .36,
  ),
  PenStroke(
    'M26 334C80 326 140 338 196 332M236 338C276 330 312 338 340 333',
    width: .9,
    alpha: .4,
  ),
];

/// Goliath.
const davidGiant = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [PenLight(Offset(250, 120), 150, .3, from: .4)],
  figures: [
    PenFigure(
      clouds,
      y: -40,
      motion: PenMotion(turns: 1, dx: 6),
    ),
    PenFigure(
      [
        PenStroke(
          'M0 222C40 176 84 164 128 190C180 220 206 226 240 206C284 178 326 176'
          ' 360 192',
          width: 1.1,
          alpha: .6,
        ),
        PenStroke.hatch('M8 220L50 182L104 184L134 204L80 226Z', 4, 24,
            alpha: .3),
        PenStroke.hatch('M230 214L290 188L356 194L350 214L280 226Z', 4, 24,
            alpha: .3),
      ],
    ),
    PenFigure(_tents, x: 14, y: 214, scale: .74),
    PenFigure(_field, y: -26),
    PenFigure(_goliath, x: 250, y: 300, scale: 1.2, flip: true),
    // The frightened soldiers.
    PenFigure(standing, x: 32, y: 292, scale: .82),
    PenFigure(manHead, x: 35, y: 221, scale: .82, turn: -14),
    PenFigure(standing, x: 62, y: 302, scale: .84),
    PenFigure(hoodedHead, x: 65, y: 229, scale: .84, turn: -14),
    PenFigure(
      [
        PenStroke('M18 296L22 190M94 306L90 196', width: 1.3),
        PenStroke(
          'M22 190L18 184L23 172L27 184ZM90 196L86 190L90 178L95 190Z',
          width: 1,
          paper: true,
        ),
      ],
    ),
    PenFigure(kneeling, x: 118, y: 316, scale: .86, flip: true),
    PenFigure(manHead, x: 113, y: 255, scale: .86, flip: true, turn: 20),
    PenFigure(grass, x: 172, y: 304),
    PenFigure(grass, x: 338, y: 300),
  ],
);

/// Five smooth stones.
const davidStones = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5400),
  lights: [
    PenLight(
      Offset(176, 236),
      130,
      .32,
      from: .5,
      motion: PenMotion(turns: 2, fade: .2),
    ),
  ],
  figures: [
    PenFigure(birds, x: 236, y: 66, motion: PenMotion(turns: 1, dx: 9, dy: 5)),
    PenFigure(
      [
        PenStroke(
          'M0 196C44 162 96 158 146 184C196 150 268 148 318 176C334 174 348 175'
          ' 360 178',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M8 198L62 168L132 182L84 206Z', 4, 24, alpha: .3),
        PenStroke.hatch('M162 186L230 158L308 176L254 202Z', 4, 24, alpha: .3),
        PenStroke(
          'M0 236C80 210 180 214 250 224C296 230 330 228 360 224',
          width: 1.2,
          alpha: .7,
        ),
      ],
    ),
    PenFigure(tree, x: 320, y: 232, scale: 1.2),
    PenFigure(
      leaves,
      x: 320,
      y: 232,
      scale: 1.2,
      motion: PenMotion(turns: 2, sway: 1.2, x: 320, y: 184),
    ),
    // The king's armour stays behind.
    PenFigure(
      [
        PenStroke(
          'M20 262C14 244 24 230 40 230C56 230 66 244 60 262L58 274L24 274Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke(
          'M22 244C28 249 32 249 36 244C40 249 46 249 50 244C54 248 57 248 60 246'
          'M19 254C24 259 29 259 33 254C38 259 44 259 48 254C52 259 57 258 61'
          ' 255M24 264C28 269 33 269 37 264C42 269 48 269 52 264',
          width: .8,
          alpha: .65,
        ),
        PenStroke(
          'M64 274C60 254 92 250 94 270L94 278L66 279Z',
          width: 1.2,
          paper: true,
        ),
        PenStroke('M64 270C74 264 86 264 94 269', width: 1, accent: true),
        PenStroke(
          'M70 256C72 244 90 244 92 258C86 252 76 252 70 256Z',
          width: 1,
          accent: true,
          tint: .24,
        ),
        PenStroke.hatch('M82 272L93 270L93 277L82 278Z', 2, -48),
        PenStroke('M4 284L74 288M16 279L15 290', width: 2),
        PenStroke('M18 282L74 286L82 289L18 288Z', width: 1, paper: true),
      ],
    ),
    // The stream.
    PenFigure(
      [
        PenStroke(
          'M370 246C310 246 270 256 244 272C214 292 190 312 176 356L370 356Z',
          width: 1.3,
          paper: true,
        ),
        PenStroke.hatch('M250 274L300 256L360 252L340 268L280 282L236 304Z', 4,
            -14,
            alpha: .34),
      ],
    ),
    PenFigure(
      [
        PenStroke(
          'M268 286C290 280 310 288 340 282M244 306C270 300 300 310 334 303M226'
          ' 326C254 320 290 332 326 324M290 268C306 264 326 269 344 265',
          width: 1,
          alpha: .55,
        ),
      ],
      motion: PenMotion(turns: 4, dx: 8),
    ),
    PenFigure(
      [
        PenStroke(
          'M-10 296C40 290 100 298 150 294C180 292 200 294 214 292M190 322C160'
          ' 330 90 326 20 332',
          width: 1.3,
          alpha: .85,
        ),
        PenStroke.hatch('M10 300L190 298L176 314L60 320Z', 4.4, -18,
            alpha: .36),
        PenStroke(
          'M214 292C212 284 228 282 232 290C232 296 218 298 214 292ZM232 280C232'
          ' 273 246 273 247 280C246 286 234 286 232 280ZM204 308C202 300 218 298'
          ' 221 306C220 312 208 314 204 308ZM256 268C256 262 268 262 270 268C268'
          ' 273 258 273 256 268ZM194 326C194 318 208 317 211 325C209 331 197 332'
          ' 194 326Z',
          width: 1.1,
          accent: true,
          paper: true,
          tint: .16,
        ),
      ],
    ),
    PenFigure(kneeling, x: 138, y: 306, scale: 1.4),
    PenFigure(_davidHead, x: 146, y: 208, scale: 1.45, turn: 16),
    PenFigure(
      [
        PenStroke('M142 222C134 240 126 254 118 262', width: 1.2),
        PenStroke(
          'M104 260L126 263C128 276 124 284 116 285C104 284 99 274 104 260Z',
          width: 1.2,
          accent: true,
          paper: true,
          tint: .2,
        ),
        PenStroke('M104 264C110 272 120 273 126 266', width: 1, accent: true),
        PenStroke('O202 250 4', width: 1.1, accent: true, tint: .3),
        PenStroke('M24 322L122 314C129 308 137 311 134 317', width: 1.6),
      ],
    ),
    PenFigure(grass, x: 170, y: 336),
    PenFigure(grass, x: 344, y: 246),
  ],
);

/// David lets the stone fly.
const davidSling = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5600),
  lights: [
    PenLight(
      Offset(96, 160),
      130,
      .4,
      from: .45,
      motion: PenMotion(turns: 4, fade: .2),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M0 214C44 184 96 180 146 204C196 172 268 170 318 196C334 194 348 195'
          ' 360 198',
          width: 1,
          alpha: .5,
        ),
        PenStroke.hatch('M8 216L62 190L132 202L84 222Z', 4, 24, alpha: .3),
        PenStroke.hatch('M162 206L230 180L308 196L254 220Z', 4, 24, alpha: .3),
      ],
    ),
    PenFigure(_field),
    PenFigure(_goliath, x: 276, y: 318, scale: 1.32, flip: true),
    PenFigure(_davidBody, x: 96, y: 324, scale: 1.3),
    PenFigure(_bag, x: 96, y: 324, scale: 1.3),
    PenFigure(
      [
        // The arm that points at the giant.
        PenStroke(
          'M98 238C110 244 126 242 140 234L144 242C130 254 110 256 94 250',
          width: 1.3,
          paper: true,
        ),
        PenStroke(
          'M140 234C146 230 153 229 157 231C155 237 150 241 144 242',
          width: 1.1,
          paper: true,
        ),
        // The arm that swings.
        PenStroke(
          'M90 236C82 224 76 210 74 194L83 191C88 206 96 218 104 230',
          width: 1.3,
          paper: true,
        ),
        PenStroke.hatch('M82 214L78 196L83 194L92 212Z', 2, -48),
        PenStroke('O78 189 4', width: 1.1, paper: true),
      ],
    ),
    PenFigure(_davidHead, x: 98, y: 216, scale: 1.36, turn: -6),
    PenFigure(
      [
        PenStroke('M78 187C62 172 50 158 40 148', width: 1.1),
        PenStroke('O36 145 5', width: 1.2, accent: true, tint: .4),
      ],
      motion: PenMotion(turns: 12, sway: 32, x: 78, y: 188),
    ),
    PenFigure(
      [
        PenStroke(
          'M34 176C24 140 52 112 86 114C116 116 134 138 130 162',
          width: 1.1,
          accent: true,
          alpha: .6,
        ),
        PenStroke(
          'M44 180C38 150 60 126 86 127C108 128 120 144 118 160',
          width: .9,
          accent: true,
          alpha: .4,
        ),
      ],
      motion: PenMotion(turns: 6, fade: .6),
    ),
    PenFigure(
      [
        PenStroke('M18 330L56 334C62 328 70 331 67 337', width: 1.5),
      ],
    ),
    PenFigure(grass, x: 172, y: 326),
    PenFigure(grass, x: 336, y: 334),
  ],
);

/// The giant has fallen.
const davidVictory = PenDrawingData(
  size: Size(360, 344),
  duration: Duration(milliseconds: 5800),
  lights: [
    PenLight(
      Offset(180, 146),
      180,
      .42,
      from: .3,
      motion: PenMotion(turns: 2, fade: .15),
    ),
  ],
  figures: [
    PenFigure(
      [
        PenStroke(
          'M108 208C108 112 252 112 252 208Z',
          width: 1.2,
          accent: true,
          tint: .15,
        ),
        PenStroke(
          'M180 118L180 92M220 128L232 104M140 128L128 104M248 154L268 138M112'
          ' 154L92 138M260 186L284 180M100 186L76 180',
          width: 1.1,
          accent: true,
          alpha: .75,
        ),
      ],
    ),
    PenFigure(birds, x: 48, y: 74, motion: PenMotion(turns: 1, dx: 9, dy: 5)),
    PenFigure(
      [
        PenStroke(
          'M-6 214C40 190 88 192 126 208C170 204 210 204 240 208C284 190 330 192'
          ' 366 210L366 330L-6 330Z',
          width: 1,
          alpha: .6,
          paper: true,
        ),
        PenStroke.hatch('M4 214L50 198L112 208L70 224Z', 4, 24, alpha: .3),
        PenStroke.hatch('M250 210L300 198L352 210L310 224Z', 4, 24, alpha: .3),
      ],
    ),
    // The people rejoice.
    PenFigure(commanding, x: 52, y: 266, scale: .66),
    PenFigure(manHead, x: 54, y: 209, scale: .66, turn: -14),
    PenFigure(commanding, x: 22, y: 274, scale: .7),
    PenFigure(womanHead, x: 24, y: 213, scale: .7, turn: -14),
    PenFigure(commanding, x: 312, y: 266, scale: .66, flip: true),
    PenFigure(hoodedHead, x: 310, y: 209, scale: .66, flip: true, turn: 14),
    PenFigure(commanding, x: 342, y: 274, scale: .7, flip: true),
    PenFigure(manHead, x: 340, y: 213, scale: .7, flip: true, turn: 14),
    PenFigure(_field, y: -16),
    PenFigure(_davidBody, x: 180, y: 292, scale: 1.44),
    PenFigure(_bag, x: 180, y: 292, scale: 1.44),
    PenFigure(
      [
        PenStroke(
          'M182 196C194 192 206 178 214 162L223 166C218 188 204 208 186 214',
          width: 1.3,
          paper: true,
        ),
        PenStroke.hatch('M190 204L206 186L216 170L218 174L206 198L192 209Z', 2.2,
            -48),
        PenStroke(
          'M214 162C214 154 218 148 223 147C227 151 227 160 223 166',
          width: 1.1,
          paper: true,
        ),
        PenStroke(
          'M172 198C162 206 154 222 154 238L163 240C166 228 172 218 180 212',
          width: 1.3,
          paper: true,
        ),
        PenStroke('O158 242 4', width: 1.1, paper: true),
      ],
    ),
    PenFigure(
      [
        PenStroke('M157 245C152 258 154 270 150 280M159 245C160 258 158 270 154'
            ' 280', width: 1),
        PenStroke('M148 279C148 287 156 288 157 280Z', width: 1.1,
            accent: true, tint: .3),
      ],
      motion: PenMotion(turns: 4, sway: 5, x: 158, y: 244),
    ),
    PenFigure(_davidHead, x: 182, y: 172, scale: 1.5, turn: -8),
    // What is left of all his strength.
    PenFigure(
      [
        PenStroke('M206 334L352 300M214 306L246 318', width: 2),
        PenStroke('M206 334L190 344L178 336L200 324Z', width: 1.2, paper: true),
        PenStroke(
          'M262 330C240 326 236 304 252 294C270 284 298 286 308 298C316 312 300'
          ' 332 262 330Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke(
          'M264 324C248 321 246 306 257 299C271 291 292 293 300 301C305 311 293'
          ' 326 264 324Z',
          width: .9,
          accent: true,
          tint: .1,
        ),
        PenStroke('O277 309 6', width: 1.1, paper: true),
        PenStroke.hatch('M250 314L278 318L304 308L296 322L266 328Z', 2.6, -48),
        PenStroke(
          'M52 326C46 292 104 286 110 314L112 332L92 336L90 320C78 316 66 318 54'
          ' 328Z',
          width: 1.4,
          paper: true,
        ),
        PenStroke('M50 318C68 306 92 304 110 312', width: 1.1, accent: true),
        PenStroke(
          'M50 304C46 276 92 266 108 290C112 296 110 302 106 304C96 292 70 290 58'
          ' 306Z',
          width: 1.2,
          accent: true,
          paper: true,
          tint: .24,
        ),
        PenStroke.hatch('M92 316L109 312L111 331L93 335Z', 2.2, -48),
      ],
    ),
    PenFigure(grass, x: 134, y: 322),
    PenFigure(grass, x: 338, y: 326),
    PenFigure(grass, x: 22, y: 320),
  ],
);
