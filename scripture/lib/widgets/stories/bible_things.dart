import '../pen_drawing.dart';

// Places and things in the pictures of the whole Bible. What stands on the
// ground has its origin in the middle of its foot. Backgrounds fill a picture
// of 360 by 344 and need no place.

/// The ground, for feet at about y 306.
const ground = [
  PenStroke(
    'M-10 304C60 298 130 308 200 303C260 299 320 306 370 301L370 380L-10 380Z',
    width: 1.4,
    paper: true,
  ),
  PenStroke.hatch(
    'M10 309L130 305L220 309L346 304L300 319L180 326L60 321Z',
    4.4,
    -18,
    alpha: .36,
  ),
  PenStroke(
    'M34 336C90 330 150 340 206 334M246 338C286 332 320 336 342 332',
    width: .9,
    alpha: .35,
  ),
];

const hills = [
  PenStroke(
    'M-10 236C30 206 78 202 120 226C168 196 232 198 270 222C304 204 340 206 370'
    ' 218',
    width: 1.1,
    alpha: .6,
  ),
  PenStroke.hatch('M10 230L60 212L110 226L70 240Z', 4, -30, alpha: .28),
  PenStroke.hatch('M150 220L210 206L262 222L200 236Z', 4, -30, alpha: .28),
  PenStroke.hatch('M290 222L330 212L366 222L330 234Z', 4, -30, alpha: .24),
];

/// Bare mountains far away.
const mountains = [
  PenStroke(
    'M-10 244L40 176L66 202L120 130L166 192L196 168L246 226L290 178L370 248',
    width: 1.1,
    alpha: .65,
  ),
  PenStroke(
    'M120 130L126 168L114 200M40 176L46 206M196 168L200 196M290 178L296 208',
    width: .8,
    alpha: .5,
  ),
  PenStroke.hatch('M122 134L164 192L150 220L128 216L126 168Z', 3.8, -56,
      alpha: .36),
  PenStroke.hatch('M42 180L64 204L56 226L44 210Z', 3.8, -56, alpha: .32),
  PenStroke.hatch('M292 184L330 218L318 234L298 214Z', 3.8, -56, alpha: .32),
];

const thinClouds = [
  PenStroke(
    'M20 66C28 54 44 54 50 62C58 52 76 54 80 64C92 60 102 66 104 72L18 74'
    'M232 44C240 34 254 34 260 42C270 34 286 36 290 46C300 44 308 48 310 54'
    'L230 55',
    width: 1,
    alpha: .55,
  ),
];

/// A half sun on the horizon at y 0, around its origin.
const risingSun = [
  PenStroke(
    'M-52 0C-52 -32 -28 -52 0 -52C28 -52 52 -32 52 0Z',
    width: 1.2,
    accent: true,
    tint: .24,
  ),
];

const risingRays = [
  PenStroke(
    'M0 -66L0 -86M-26 -62L-34 -80M26 -62L34 -80M-48 -46L-63 -59M48 -46L63 -59'
    'M-62 -22L-80 -29M62 -22L80 -29',
    width: 1,
    accent: true,
    alpha: .7,
  ),
];

/// Rays that fall from above, from around the origin.
const heavenlyRays = [
  PenStroke(
    'M-6 14L-30 130M8 14L16 150M22 12L64 124M-22 10L-74 104M38 6L104 90',
    width: 1,
    accent: true,
    alpha: .6,
  ),
];

/// Short rays all around the origin, from 44 to 66 away.
const shine = [
  PenStroke(
    'M0 -44L0 -66M22 -38L33 -57M38 -22L57 -33M44 0L66 0M38 22L57 33M22 38L33 57'
    'M0 44L0 66M-22 38L-33 57M-38 22L-57 33M-44 0L-66 0M-38 -22L-57 -33M-22 -38'
    'L-33 -57',
    width: 1,
    accent: true,
    alpha: .6,
  ),
];

/// A plain room with a window that shows the sky.
const room = [
  PenStroke('M-6 20L366 20M-6 32L366 32', width: 1.1, alpha: .7),
  PenStroke(
    'M40 20L40 32M112 20L112 32M184 20L184 32M256 20L256 32M322 20L322 32',
    width: 1,
    alpha: .6,
  ),
  PenStroke.hatch('M0 34L24 34L20 296L0 300Z', 4.2, -50, alpha: .32),
  PenStroke.hatch('M360 34L336 34L340 296L360 300Z', 4.2, -50, alpha: .32),
  PenStroke('M20 34L18 298M340 34L342 298', width: 1, alpha: .6),
  PenStroke(
    'M44 98L52 98M290 74L300 74M60 236L68 236M300 240L310 240M120 60L128 60'
    'M226 66L234 66',
    width: .9,
    alpha: .35,
  ),
];

/// An arched window; its origin is in the middle of the sill.
const archWindow = [
  PenStroke(
    'M-24 0L-24 -48C-24 -76 24 -76 24 -48L24 0Z',
    width: 1.2,
    paper: true,
    tint: .1,
  ),
  PenStroke('M0 -68L0 0M-24 -34L24 -34', width: .9, alpha: .6),
  PenStroke('M-30 0L30 0L30 6L-30 6Z', width: 1.1, paper: true),
];

/// A hall with columns and a curtain.
const palace = [
  PenStroke('M-6 18L366 18M-6 30L366 30M-6 36L366 36', width: 1.1, alpha: .7),
  PenStroke(
    'M8 30L8 18M32 30L32 18M56 30L56 18M80 30L80 18M104 30L104 18M128 30L128 18'
    'M152 30L152 18M176 30L176 18M200 30L200 18M224 30L224 18M248 30L248 18M272'
    ' 30L272 18M296 30L296 18M320 30L320 18M344 30L344 18',
    width: .8,
    alpha: .5,
  ),
  PenStroke(
    'M30 300L32 56L58 56L60 300M24 56L22 46L68 46L66 56ZM300 300L302 56L328 56'
    'L330 300M294 56L292 46L338 46L336 56Z',
    width: 1.2,
  ),
  PenStroke(
    'M40 60L39 296M50 60L51 296M310 60L309 296M320 60L321 296',
    width: .8,
    alpha: .5,
  ),
  PenStroke.hatch('M50 58L58 58L60 298L52 298Z', 3, -50, alpha: .4),
  PenStroke.hatch('M320 58L328 58L330 298L322 298Z', 3, -50, alpha: .4),
  PenStroke(
    'M68 38C88 80 130 92 180 92C230 92 272 80 292 38',
    width: 1.1,
    accent: true,
    tint: .12,
  ),
  PenStroke(
    'M92 40C104 66 128 82 146 90M130 40C140 62 156 80 168 91M268 40C256 66 232'
    ' 82 214 90M230 40C220 62 204 80 192 91',
    width: .9,
    accent: true,
    alpha: .6,
  ),
];

/// A floor of flat stones, for feet at about y 304.
const floor = [
  PenStroke('M-10 298L370 298L370 380L-10 380Z', width: 1.3, paper: true),
  PenStroke(
    'M-6 314L366 314M-6 334L366 334M46 298L34 314M118 298L112 314M190 298L190'
    ' 314M262 298L268 314M330 298L342 314M70 314L54 334M152 314L146 334M232 314'
    'L238 334M306 314L322 334',
    width: .9,
    alpha: .45,
  ),
  PenStroke.hatch('M0 300L360 300L360 312L0 312Z', 5, -40, alpha: .24),
];

/// Behind [PenBody] sitsUpright, with the same origin and scale.
const throne = [
  PenStroke(
    'M-34 0L-32 -112C-28 -122 -12 -122 -8 -112L-10 -28L36 -28L36 0Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-28 -106L-29 -4M-32 -16L36 -16',
    width: .9,
    accent: true,
    alpha: .7,
  ),
  PenStroke.hatch('M-30 -104L-14 -108L-14 -30L-10 -4L-32 -4Z', 3, -50),
  PenStroke('O-20 -124 4', width: 1, accent: true, tint: .25),
];

/// A stone to sit on, for sitsUpright.
const seatStone = [
  PenStroke(
    'M-30 0C-32 -12 -26 -26 -12 -28L8 -28C18 -26 22 -12 20 0Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-28 -4L-22 -20L-4 -14L4 -2L-26 -1Z', 3, -50),
];

/// Stones with wood on them; the wood is 34 above the ground.
const altar = [
  PenStroke(
    'M-34 0L-36 -14L-32 -30L-10 -32L12 -31L32 -30L36 -15L34 0Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-36 -14L36 -15M-12 -32L-14 -15M12 -31L14 -15M-24 -14L-24 0M0 -15L1 0M22'
    ' -15L22 0',
    width: 1,
    alpha: .7,
  ),
  PenStroke.hatch('M-33 -12L-26 -28L-10 -28L-8 -2L-32 -2Z', 3, -50),
  PenStroke(
    'M-32 -34L30 -38M-30 -39L32 -33M-20 -42L22 -43',
    width: 2.2,
  ),
];

/// Tongues of fire from the origin upwards, 60 high.
const blaze = [
  PenStroke(
    'M-24 0C-34 -14 -28 -26 -22 -36C-20 -28 -16 -26 -14 -26C-16 -40 -8 -52 0'
    ' -62C0 -50 8 -46 10 -34C14 -36 16 -42 16 -46C26 -34 32 -14 22 0C10 6 -12'
    ' 6 -24 0Z',
    width: 1.2,
    accent: true,
    paper: true,
    tint: .24,
  ),
  PenStroke(
    'M-12 0C-18 -12 -8 -20 -4 -30C2 -22 6 -20 8 -14C12 -10 12 -4 8 0Z',
    width: 1,
    accent: true,
    tint: .18,
  ),
];

/// Two curls of smoke rising from the origin.
const smoke = [
  PenStroke(
    'M-6 0C-18 -18 6 -30 -6 -50C-14 -64 4 -72 0 -88M8 -4C20 -20 0 -34 12 -52'
    'C20 -66 6 -76 14 -90',
    width: 1,
    alpha: .5,
  ),
];

/// An open tent of dark cloth, 92 high.
const tent = [
  PenStroke(
    'M-84 0L-58 -70C-30 -78 -10 -84 2 -92C20 -82 40 -76 62 -68L88 0Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-26 0C-18 -28 -8 -54 2 -72C12 -52 22 -28 30 0Z',
    width: 1.2,
    paper: true,
    tint: .12,
  ),
  PenStroke(
    'M-58 -70L-66 0M-40 -74L-44 -2M62 -68L70 0M42 -76L50 -2M2 -92L2 -72',
    width: .9,
    alpha: .6,
  ),
  PenStroke(
    'M-58 -70L-96 -2M62 -68L100 -2M-98 2L-94 -6M98 -6L102 2',
    width: .9,
    alpha: .7,
  ),
  PenStroke.hatch('M-56 -66L-20 -76L-10 -60L-32 -2L-78 -2Z', 3.6, -50),
  PenStroke.hatch('M60 -64L36 -72L20 -54L36 -2L82 -2Z', 4.4, -50, alpha: .3),
];

/// A house with a flat roof, 84 high.
const house = [
  PenStroke('M-46 0L-46 -78L46 -78L46 0Z', width: 1.3, paper: true),
  PenStroke('M-50 -78L-50 -86L50 -86L50 -78Z', width: 1.2, paper: true),
  PenStroke(
    'M-10 0L-10 -34C-10 -46 12 -46 12 -34L12 0Z',
    width: 1.2,
    paper: true,
    tint: .12,
  ),
  PenStroke('M-32 -44L-20 -44L-20 -58L-32 -58ZM26 -44L38 -44L38 -58L26 -58Z',
      width: 1, tint: .1),
  PenStroke(
    'M-40 -68L-32 -68M20 -66L28 -66M-38 -20L-30 -20M24 -24L32 -24M30 -10L38 -10',
    width: .8,
    alpha: .4,
  ),
  PenStroke.hatch('M-45 -76L-34 -76L-36 -2L-45 -2Z', 3, -50),
];

/// A walled city far away, 60 high.
const farCity = [
  PenStroke(
    'M-90 0L-90 -26L-84 -26L-84 -30L-76 -30L-76 -26L-66 -26L-66 -44L-60 -44'
    'L-60 -48L-50 -48L-50 -44L-44 -44L-44 -26L-20 -26L-20 -52C-20 -66 12 -66 12'
    ' -52L12 -26L36 -26L36 -40L42 -40L42 -44L54 -44L54 -40L60 -40L60 -26L82 -26'
    'L82 0Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-90 -14L-10 -14M8 -14L82 -14M-58 -34L-52 -34M46 -32L51 -32M-8 -42L-2 -42'
    'M-9 0L-9 -10C-9 -18 7 -18 7 -10L7 0',
    width: .9,
    alpha: .6,
  ),
  PenStroke.hatch('M-88 -12L-10 -12L-12 -1L-88 -1Z', 3.4, -50, alpha: .32),
  PenStroke.hatch('M10 -12L80 -12L80 -1L10 -1Z', 3.4, -50, alpha: .32),
];

/// A high wall with a gate between two towers, 170 high and 240 wide.
const cityGate = [
  PenStroke(
    'M-122 0L-122 -100L-112 -100L-112 -108L-100 -108L-100 -100L-88 -100L-88'
    ' -108L-76 -108L-76 -100L-62 -100L-62 0ZM122 0L122 -100L112 -100L112 -108'
    'L100 -108L100 -100L88 -100L88 -108L76 -108L76 -100L62 -100L62 0Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-64 0L-66 -146L-70 -146L-70 -160L-60 -160L-60 -152L-52 -152L-52 -160L-42'
    ' -160L-42 -152L-34 -152L-34 -160L-26 -160L-26 -146L-30 -146L-28 0ZM64 0L66'
    ' -146L70 -146L70 -160L60 -160L60 -152L52 -152L52 -160L42 -160L42 -152L34'
    ' -152L34 -160L26 -160L26 -146L30 -146L28 0Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-29 0L-30 -118L-18 -118L-18 -126L-6 -126L-6 -118L6 -118L6 -126L18 -126'
    'L18 -118L30 -118L29 0Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-20 0L-20 -56C-20 -84 20 -84 20 -56L20 0Z',
    width: 1.3,
    paper: true,
    tint: .12,
  ),
  PenStroke(
    'M-50 -128L-50 -112L-44 -112L-44 -128ZM44 -128L44 -112L50 -112L50 -128Z',
    width: 1,
    tint: .12,
  ),
  PenStroke(
    'M-112 -80L-102 -80M-92 -56L-80 -56M-114 -30L-104 -30M-56 -90L-48 -90M-44'
    ' -60L-36 -60M-56 -28L-46 -28M112 -80L102 -80M92 -56L80 -56M114 -30L104 -30'
    'M56 -90L48 -90M44 -60L36 -60M56 -28L46 -28M-8 -98L2 -98',
    width: .9,
    alpha: .45,
  ),
  PenStroke.hatch('M-120 -96L-104 -96L-106 -2L-120 -2Z', 3.6, -50),
  PenStroke.hatch('M-64 -144L-52 -144L-52 -2L-62 -2Z', 3.4, -50),
  PenStroke.hatch('M52 -106L64 -144L63 -2L52 -2Z', 3.4, -50),
  PenStroke.hatch('M108 -96L120 -96L120 -2L106 -2Z', 3.6, -50),
];

/// The temple in Jerusalem from the front, 190 high.
const temple = [
  PenStroke('M-112 0L-112 -10L112 -10L112 0Z', width: 1.2, paper: true),
  PenStroke('M-100 -10L-100 -20L100 -20L100 -10Z', width: 1.2, paper: true),
  PenStroke('M-88 -20L-88 -110L88 -110L88 -20Z', width: 1.3, paper: true),
  PenStroke('M-94 -110L-94 -118L94 -118L94 -110Z', width: 1.2, paper: true),
  PenStroke('M-54 -20L-54 -168L54 -168L54 -20Z', width: 1.3, paper: true),
  PenStroke(
    'M-60 -168L-60 -178L-50 -178L-50 -186L-40 -186L-40 -178L-20 -178L-20 -186'
    'L-10 -186L-10 -178L10 -178L10 -186L20 -186L20 -178L40 -178L40 -186L50 -186'
    'L50 -178L60 -178L60 -168Z',
    width: 1.2,
    accent: true,
    paper: true,
    tint: .18,
  ),
  PenStroke(
    'M-20 -20L-20 -112L20 -112L20 -20Z',
    width: 1.3,
    accent: true,
    paper: true,
    tint: .16,
  ),
  PenStroke('M0 -112L0 -20M-20 -66L20 -66', width: .9, accent: true, alpha: .7),
  PenStroke(
    'M-44 -20L-43 -140L-31 -140L-30 -20ZM44 -20L43 -140L31 -140L30 -20Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-47 -140L-47 -150L-27 -150L-27 -140ZM47 -140L47 -150L27 -150L27 -140Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .18,
  ),
  PenStroke(
    'M-37 -138L-37 -22M37 -138L37 -22M-78 -90L-68 -90M-74 -60L-64 -60M68 -84'
    'L78 -84M64 -50L74 -50M-6 -156L6 -156',
    width: .8,
    alpha: .5,
  ),
  PenStroke.hatch('M-87 -108L-72 -108L-74 -22L-87 -22Z', 3.4, -50),
  PenStroke.hatch('M72 -108L87 -108L87 -22L74 -22Z', 3.4, -50),
  PenStroke.hatch('M-98 -18L98 -18L98 -11L-98 -11Z', 3.6, -50, alpha: .34),
];

/// The ark of the covenant with its cherubim and poles, 56 high.
const covenantArk = [
  PenStroke('M-58 -12L58 -12', width: 2),
  PenStroke(
    'M-34 0L-34 -30L34 -30L34 0Z',
    width: 1.3,
    accent: true,
    paper: true,
    tint: .2,
  ),
  PenStroke('M-37 -30L-37 -36L37 -36L37 -30Z', width: 1.1, accent: true,
      paper: true, tint: .26),
  PenStroke(
    'M-28 -24L28 -24L28 -6L-28 -6ZM-10 -24L-10 -6M10 -24L10 -6',
    width: .9,
    accent: true,
    alpha: .75,
  ),
  PenStroke(
    'M-26 -36C-30 -44 -26 -50 -22 -52C-14 -58 -6 -58 0 -56C-6 -52 -12 -46 -14'
    ' -36ZM26 -36C30 -44 26 -50 22 -52C14 -58 6 -58 0 -56C6 -52 12 -46 14 -36Z',
    width: 1,
    accent: true,
    paper: true,
    tint: .2,
  ),
  PenStroke('O-26 -52 3.4O26 -52 3.4', width: 1, accent: true, tint: .2),
];

const table = [
  PenStroke('M-50 -36L-46 0M50 -36L46 0M-38 -34L-36 -2M38 -34L36 -2',
      width: 1.5),
  PenStroke('M-60 -36L-60 -43L60 -43L60 -36Z', width: 1.3, paper: true),
  PenStroke.hatch('M-58 -36L58 -36L52 -28L-52 -28Z', 3, -50),
];

const bread = [
  PenStroke(
    'M-11 0C-14 -8 -6 -11 0 -11C7 -11 14 -8 11 0Z',
    width: 1.1,
    paper: true,
    tint: .14,
  ),
  PenStroke('M-5 -9L-3 -4M1 -10L2 -5M6 -9L7 -4', width: .8, alpha: .7),
];

const cup = [
  PenStroke(
    'M-7 -20L7 -20C7 -12 4 -9 1 -8L1 -2L6 0L-6 0L-1 -2L-1 -8C-4 -9 -7 -12 -7'
    ' -20Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .2,
  ),
];

const jar = [
  PenStroke(
    'M-6 -34L6 -34L5 -28C16 -24 16 -8 7 0L-7 0C-16 -8 -16 -24 -5 -28Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke('M-8 -34L8 -34M-13 -17C-6 -14 6 -14 13 -17', width: 1),
  PenStroke.hatch('M-12 -18L-4 -24L-3 -2L-8 -2Z', 2.4, -48),
];

/// With a cross-beam, a rope and a bucket.
const well = [
  PenStroke('M-30 -20L-28 -74M30 -20L28 -74M-36 -72L36 -72', width: 1.8),
  PenStroke('M0 -72L0 -44', width: .9),
  PenStroke('M-6 -44L6 -44L4 -33L-4 -33Z', width: 1.1, paper: true),
  PenStroke(
    'M-36 -24C-30 -32 30 -32 36 -24C30 -16 -30 -16 -36 -24Z',
    width: 1.2,
    paper: true,
    tint: .12,
  ),
  PenStroke(
    'M-36 -24L-34 0C-20 6 20 6 34 0L36 -24C30 -16 -30 -16 -36 -24Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-35 -11C-20 -4 20 -4 35 -11M-20 -18L-19 -7M4 -17L4 -5M22 -19L22 -8M-8 -6'
    'L-8 4M14 -6L14 4',
    width: .9,
    alpha: .65,
  ),
  PenStroke.hatch('M-34 -18L-18 -14L-16 1L-32 -2Z', 2.8, -48),
];

/// Open, with a stick at each end, placed by its middle.
const scroll = [
  PenStroke('M-24 -14L24 -14L24 14L-24 14Z', width: 1.1, paper: true),
  PenStroke(
    'M-17 -8L16 -8M-17 -3L14 -3M-17 2L17 2M-17 7L8 7',
    width: .8,
    alpha: .6,
  ),
  PenStroke(
    'M-28 -18L-22 -18L-22 18L-28 18ZM28 -18L22 -18L22 18L28 18Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .18,
  ),
];

/// The two stone tablets, 44 high.
const tablets = [
  PenStroke(
    'M-24 0L-24 -32C-24 -46 -1 -46 -1 -32L-1 0ZM1 0L1 -32C1 -46 24 -46 24 -32'
    'L24 0Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-19 -30L-6 -30M-19 -23L-6 -23M-19 -16L-6 -16M-19 -9L-8 -9M6 -30L19 -30M6'
    ' -23L19 -23M6 -16L19 -16M6 -9L17 -9',
    width: .9,
    alpha: .7,
  ),
  PenStroke.hatch('M14 -40L23 -32L23 -2L16 -2Z', 2.4, -48, alpha: .36),
];

/// A low bed, for someone who lies on it. The top is 14 above the ground.
const bed = [
  PenStroke('M-58 0L-58 -14M62 0L62 -14', width: 2),
  PenStroke('M-62 -8L66 -8L66 -14L-62 -14Z', width: 1.2, paper: true),
  PenStroke(
    'M-58 -14C-60 -24 -42 -26 -32 -22C-28 -20 -28 -16 -30 -14Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .14,
  ),
];

/// Held by its lower end, at the origin.
const torch = [
  PenStroke('M-1.5 0L-3 -26L3 -26L1.5 0Z', width: 1.1, paper: true),
  PenStroke(
    'M-5 -26C-12 -36 -4 -44 0 -54C4 -44 12 -36 5 -26Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .26,
  ),
];

/// A ram's horn, blown to the right; its mouthpiece is the origin.
const hornBlown = [
  PenStroke(
    'M0 -1C14 2 24 0 32 -12L44 -18C44 -4 34 10 18 9C10 9 4 6 0 3Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .18,
  ),
  PenStroke('M12 2L13 8M22 0L25 7M30 -8L36 -2', width: .8, alpha: .6),
];

/// The branched lampstand, 74 high.
const menorah = [
  PenStroke(
    'M-14 0L14 0L4 -8L-4 -8ZM0 -8L0 -58M-10 -58C-10 -40 10 -40 10 -58M-20 -58'
    'C-20 -28 20 -28 20 -58M-30 -58C-30 -16 30 -16 30 -58',
    width: 1.5,
    accent: true,
    alpha: 1,
  ),
  PenStroke(
    'M-30 -59C-34 -64 -30 -68 -30 -72C-28 -68 -26 -64 -30 -59ZM-20 -59C-24 -64'
    ' -20 -68 -20 -72C-18 -68 -16 -64 -20 -59ZM-10 -59C-14 -64 -10 -68 -10 -72'
    'C-8 -68 -6 -64 -10 -59ZM0 -59C-4 -64 0 -68 0 -72C2 -68 4 -64 0 -59ZM10 -59'
    'C6 -64 10 -68 10 -72C12 -68 14 -64 10 -59ZM20 -59C16 -64 20 -68 20 -72C22'
    ' -68 24 -64 20 -59ZM30 -59C26 -64 30 -68 30 -72C32 -68 34 -64 30 -59Z',
    width: .9,
    accent: true,
    tint: .3,
  ),
];

/// Rests on the ground; the head is up on the right.
const serpent = [
  PenStroke(
    'M-34 -2C-26 -12 -18 4 -8 -4C2 -12 8 4 16 -8C22 -18 12 -26 18 -36C20 -40 28'
    ' -40 30 -35C30 -31 25 -30 22 -31C20 -24 28 -16 22 -5C14 8 4 0 -4 3C-14 6'
    ' -24 0 -34 -2Z',
    width: 1.2,
    accent: true,
    paper: true,
    tint: .2,
  ),
  PenStroke('M30 -35L36 -36M36 -36L39 -39M36 -36L40 -34', width: .8,
      accent: true),
  PenStroke('O25 -36 0.9', solid: true),
  PenStroke('M-20 -4L-17 1M-6 -5L-3 1M8 -4L12 1M17 -18L23 -20', width: .8,
      alpha: .6),
];

/// Ears of wheat, 44 high.
const wheat = [
  PenStroke('M-8 0C-8 -14 -10 -22 -13 -30M0 0C0 -16 0 -26 2 -36M8 0C8 -12 11'
      ' -20 15 -27', width: 1),
  PenStroke(
    'M-13 -28C-18 -32 -16 -40 -15 -44C-11 -40 -10 -33 -13 -28ZM2 -33C-3 -38 0'
    ' -46 2 -50C6 -46 6 -38 2 -33ZM15 -25C11 -30 15 -38 18 -40C21 -36 20 -29 15'
    ' -25Z',
    width: 1,
    accent: true,
    tint: .2,
  ),
  PenStroke('M-16 -44L-18 -51M-14 -44L-13 -52M2 -50L1 -57M3 -50L6 -57M18 -40'
      'L19 -48M19 -40L24 -46', width: .8, accent: true, alpha: .8),
];

const cow = [
  PenStroke(
    'M-30 -34L-28 -2L-22 -2L-20 -30M18 -32L20 -2L26 -2L28 -36M-20 -32L-17 -4L-12'
    ' -4L-10 -30M8 -30L10 -4L15 -4L18 -32',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-34 -40C-36 -54 -24 -58 -8 -56C8 -56 20 -58 28 -62L44 -58C50 -54 50 -46 45'
    ' -44L36 -44C34 -36 30 -30 20 -29C2 -26 -20 -26 -30 -31C-33 -33 -34 -36 -34'
    ' -40Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M28 -62C24 -68 26 -74 30 -76C30 -70 33 -66 36 -64M34 -61C36 -66 42 -68 46'
    ' -67C44 -62 40 -60 37 -60M-34 -46C-40 -40 -40 -28 -38 -22',
    width: 1,
  ),
  PenStroke.hatch('M-30 -40L20 -40L24 -32L-6 -28L-28 -31Z', 2.8, -50),
  PenStroke('O38 -55 0.9', solid: true),
];

const pig = [
  PenStroke('M-18 -12L-18 0M-12 -11L-11 0M8 -11L8 0M14 -13L15 0', width: 1.6),
  PenStroke(
    'M-24 -18C-26 -30 -8 -33 4 -30C14 -32 24 -28 26 -20L32 -19L32 -13L26 -12C20'
    ' -6 -2 -5 -14 -7C-22 -9 -24 -13 -24 -18Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke('M12 -29C10 -36 16 -36 20 -28M-24 -20C-30 -20 -30 -27 -26 -27',
      width: 1),
  PenStroke.hatch('M-22 -16L10 -16L16 -10L-4 -7L-16 -8Z', 2.4, -50),
  PenStroke('O22 -22 0.9', solid: true),
];

/// Drinking, with its head down on the right.
const deer = [
  PenStroke(
    'M-30 -36L-33 -18L-30 0L-26 0L-26 -18L-20 -32M8 -34L10 -16L8 0L12 0L16 -18'
    'L18 -36M-22 -34L-22 -16L-18 0L-14 0L-15 -18L-10 -34M0 -34L1 -14L-2 0L2 0L7'
    ' -18L10 -34',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-36 -44C-34 -56 -18 -56 -4 -54C10 -54 20 -52 26 -42C32 -34 36 -26 40 -20'
    'C46 -14 52 -8 50 -4C46 -2 40 -6 34 -12C26 -18 20 -28 14 -32C0 -28 -20 -28'
    ' -30 -32C-36 -36 -38 -40 -36 -44Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M34 -24C28 -34 34 -44 32 -56M32 -40L24 -50M33 -48L42 -58M38 -22C42 -32 48'
    ' -36 50 -48M47 -36L56 -42',
    width: 1.1,
  ),
  PenStroke('M-36 -44L-42 -46L-38 -38', width: 1, paper: true),
  PenStroke.hatch('M-34 -42L10 -42L14 -34L-6 -30L-28 -32Z', 2.8, -50),
  PenStroke('O41 -14 0.9', solid: true),
];

const rooster = [
  PenStroke('M-3 -8L-4 0L-8 1M3 -8L3 0L7 1', width: 1),
  PenStroke(
    'M-10 -20C-16 -24 -22 -32 -20 -40C-26 -36 -28 -26 -24 -18C-28 -20 -30 -16'
    ' -26 -12C-18 -4 -4 -4 4 -8C10 -12 12 -22 11 -32C11 -38 5 -40 2 -36C-1 -30'
    ' -4 -22 -10 -20Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M2 -37C0 -42 4 -45 5 -41C6 -46 10 -45 10 -40C13 -42 14 -38 11 -35M12 -31C14'
    ' -27 12 -25 10 -27',
    width: 1,
    accent: true,
    tint: .3,
  ),
  PenStroke('M11 -34L18 -36L12 -31Z', width: 1, accent: true, tint: .2),
  PenStroke('O7 -34 0.8', solid: true),
  PenStroke('M-6 -16C-2 -12 4 -14 4 -20M-22 -30C-22 -24 -18 -18 -14 -16',
      width: .8, alpha: .6),
];

/// Calm water across the picture, from y 230 down.
const lake = [
  PenStroke('M-10 232C80 228 200 234 370 230', width: 1.1, alpha: .7),
  PenStroke(
    'M20 250C44 246 70 254 98 250M150 246C180 242 204 250 236 246M280 252C304'
    ' 248 324 256 350 252M50 274C84 270 112 278 146 274M210 270C240 266 270 274'
    ' 300 270M10 300C44 296 80 304 118 300M170 298C206 294 244 302 280 298M60'
    ' 324C100 320 140 328 178 324M240 326C276 322 310 330 346 326',
    width: .9,
    alpha: .4,
  ),
];

/// A fishing net, hanging full.
const net = [
  PenStroke(
    'M-34 -30C-40 -8 -26 14 0 16C26 14 40 -8 34 -30C16 -22 -16 -22 -34 -30Z',
    width: 1.1,
    paper: true,
    tint: .08,
  ),
  PenStroke(
    'M-26 -26L-2 16M-14 -24L16 12M-2 -23L28 4M10 -24L34 -10M26 -26L2 16M14 -24'
    'L-16 12M2 -23L-28 4M-10 -24L-34 -10',
    width: .8,
    alpha: .7,
  ),
];

/// The dove of the Spirit, coming down with open wings; placed by its middle.
const spiritDove = [
  PenStroke(
    'M-4 -4C-14 -20 -34 -26 -50 -22C-46 -16 -42 -14 -38 -13C-42 -11 -44 -9 -45'
    ' -7C-34 -4 -18 0 -6 6ZM4 -4C14 -20 34 -26 50 -22C46 -16 42 -14 38 -13C42'
    ' -11 44 -9 45 -7C34 -4 18 0 6 6Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M0 24C-5 22 -6 18 -5 14C-9 4 -8 -8 -4 -16L-10 -30C-4 -27 4 -27 10 -30L4 -16'
    'C8 -8 9 4 5 14C6 18 5 22 0 24Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-14 -8L-38 -13M-16 -2L-36 -8M14 -8L38 -13M16 -2L36 -8M-4 -20L-5 -27M4 -20'
    'L5 -27M0 -19L0 -27',
    width: .8,
    alpha: .6,
  ),
  PenStroke('O-2 17 0.7O2 17 0.7', solid: true),
];

/// With its head up, for the Lamb of the prophets.
const lamb = [
  PenStroke('M-14 -12L-15 0M-9 -11L-9 0M6 -11L6 0M12 -13L13 0', width: 1.5),
  PenStroke(
    'M-20 -16C-26 -20 -22 -30 -15 -30C-12 -36 -4 -36 0 -33C6 -36 14 -34 16 -29'
    'C22 -26 20 -16 14 -15C8 -9 0 -9 -4 -11C-12 -8 -18 -11 -20 -16Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M13 -28C10 -38 16 -46 24 -45C32 -44 37 -38 36 -34C32 -30 26 -31 23 -30C22'
    ' -24 17 -20 13 -22Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke('M17 -43C10 -46 8 -40 9 -36C13 -34 17 -38 17 -43Z', width: 1,
      paper: true),
  PenStroke('M-14 -24C-13 -28 -8 -27 -9 -23M-3 -27C-2 -31 4 -30 3 -26M-5 -17C-4'
      ' -21 1 -20 0 -16', width: .8, alpha: .55),
  PenStroke.hatch('M-18 -17L14 -17L8 -12L-6 -11L-16 -13Z', 2.4, -55),
  PenStroke('O26 -39 0.9', solid: true),
];

/// Hanging bunches and leaves along a branch, from the origin to the right.
const vine = [
  PenStroke(
    'M0 0C20 -10 40 6 62 -4C84 -12 104 4 128 -4',
    width: 1.8,
  ),
  PenStroke(
    'M22 -3C14 -14 20 -26 30 -26C34 -32 44 -28 42 -20C48 -14 40 -4 32 -6C28 -2'
    ' 24 -2 22 -3ZM84 -8C78 -18 84 -30 94 -29C100 -34 108 -28 106 -20C110 -14'
    ' 102 -6 96 -8C92 -4 86 -6 84 -8Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke('M24 -6L36 -22M86 -10L100 -24', width: .8, alpha: .6),
  PenStroke(
    'O50 6 4O58 6 4O54 13 4O46 13 4O62 13 4O50 20 4O58 20 4O54 27 4O112 4 4O120'
    ' 4 4O116 11 4O108 11 4O124 11 4O112 18 4O120 18 4O116 25 4',
    width: 1,
    accent: true,
    paper: true,
    tint: .22,
  ),
];

/// Stones lying about, near the origin.
const stones = [
  PenStroke(
    'M-18 0C-18 -8 -6 -9 -3 0ZM4 2C5 -4 14 -5 16 2ZM22 -1C23 -9 36 -9 37 -1Z',
    width: 1.1,
    paper: true,
  ),
];

/// Galloping.
const horse = [
  PenStroke(
    'M-34 -50L-42 -32L-34 -16L-44 -4L-50 -8L-43 -17L-51 -33L-40 -54M22 -44L34'
    ' -24L46 -19L44 -13L28 -18L12 -40',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-40 -60C-54 -68 -62 -58 -76 -62C-68 -50 -56 -46 -42 -51Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-26 -46L-52 -34L-58 -18L-70 -16L-72 -22L-64 -25L-58 -41L-38 -56M34 -50L54'
    ' -40L68 -46L71 -40L54 -32L26 -40',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-42 -54C-42 -66 -28 -69 -10 -66C4 -64 14 -68 22 -78C28 -88 36 -97 46 -99'
    'L49 -107L54 -98C62 -94 70 -84 74 -76C72 -70 66 -70 62 -72L52 -78C46 -72 44'
    ' -60 38 -50C32 -41 20 -40 8 -40C-8 -37 -22 -37 -32 -41C-39 -44 -42 -48 -42'
    ' -54Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M46 -99C34 -104 24 -96 22 -86C16 -86 12 -80 10 -74C6 -74 2 -70 0 -66C10 -64'
    ' 18 -70 24 -80C30 -90 38 -96 46 -99Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke.hatch('M-38 -52L30 -54L34 -48L10 -42L-24 -40Z', 2.8, -50),
  PenStroke('O56 -88 1', solid: true),
];

/// A bird flying right, dark, with bread in its beak.
const raven = [
  PenStroke(
    'M-26 6C-18 -2 -8 -4 2 -4C6 -10 14 -12 18 -6L26 -4L18 -1C14 6 4 8 -6 6L-22 12Z',
    solid: true,
    alpha: .8,
  ),
  PenStroke(
    'M-8 -2C-14 -16 -8 -26 2 -34C4 -26 8 -24 12 -22C10 -12 6 -6 0 -2Z',
    solid: true,
    alpha: .7,
  ),
  PenStroke('O30 -2 4.4', width: 1, accent: true, paper: true, tint: .24),
];

/// A leaf of a palm, held by its lower end at the origin.
const palmBranch = [
  PenStroke('M0 0C2 -20 6 -40 16 -60', width: 1.4),
  PenStroke(
    'M2 -12C-8 -16 -14 -24 -16 -32C-8 -30 0 -24 4 -18ZM4 -24C-4 -30 -8 -38 -8 -46'
    'C0 -42 6 -36 8 -30ZM9 -38C4 -46 2 -52 4 -60C10 -56 13 -50 13 -44ZM3 -14C12 -16'
    ' 20 -22 24 -30C14 -30 7 -26 4 -20ZM7 -28C16 -32 22 -38 26 -46C16 -44 10 -40 8'
    ' -34ZM12 -42C20 -46 26 -52 28 -60C20 -58 14 -52 13 -46Z',
    width: 1,
    accent: true,
    paper: true,
    tint: .16,
  ),
];
