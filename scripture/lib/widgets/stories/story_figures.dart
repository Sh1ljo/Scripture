import '../pen_drawing.dart';

// The people, animals and things in the story drawings. The scenes place them.

/// Animals and people face right and stand on their origin, unless noted.
const donkey = [
  PenStroke(
    'M-41 -52C-48 -46 -49 -36 -47 -28C-49 -24 -50 -20 -48 -16C-45 -19 -44'
    ' -24 -45 -28',
    width: 1,
  ),
  // The legs on the far side.
  PenStroke(
    'M-26 -36L-22 -20L-24 -4L-19 -1L-17 -3L-16 -20L-14 -36M22 -36L15 -20L10'
    ' -5L14 -1L18 -4L23 -19L30 -36',
    width: 1,
    alpha: .75,
    paper: true,
  ),
  PenStroke.hatch(
    'M-26 -36L-22 -20L-24 -4L-17 -3L-16 -20L-14 -36Z',
    2.4,
    -40,
    alpha: .6,
  ),
  PenStroke.hatch(
    'M22 -36L15 -20L10 -5L18 -4L23 -19L30 -36Z',
    2.4,
    -40,
    alpha: .6,
  ),
  PenStroke(
    'M-40 -44C-40 -34 -34 -28 -34 -20L-38 -4L-34 0L-29 -2L-26 -18C-24 -26'
    ' -20 -32 -18 -36M22 -38C24 -30 26 -24 27 -18L28 -3L31 0L36 -2L35'
    ' -20C36 -28 38 -36 37 -46',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-41 -48C-40 -58 -24 -59 -10 -55C4 -52 18 -55 26 -62C33 -69 36 -79 43'
    ' -86C49 -90 55 -86 57 -80L68 -65C70 -60 66 -56 61 -58L50 -65C46 -62'
    ' 42 -56 39 -48C37 -40 34 -36 30 -35C16 -29 -10 -29 -24 -34C-35 -35'
    ' -42 -38 -41 -48Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M44 -84C36 -92 35 -103 37 -107C43 -103 47 -94 48 -87M49 -87C47 -96 50'
    ' -105 54 -108C57 -101 56 -92 53 -85',
    width: 1.1,
    paper: true,
  ),
  PenStroke.hatch(
    'M42 -87L36 -80L28 -64L24 -59L30 -58L38 -72L46 -84Z',
    2.2,
    20,
    width: .8,
    alpha: .6,
  ),
  PenStroke('O54 -77 1', solid: true),
  PenStroke(
    'M65 -62L64 -61M60 -80C57 -74 54 -68 51 -65M55 -67C58 -70 62 -73 64 -72',
    width: .8,
    alpha: .7,
  ),
  PenStroke.hatch('M-38 -42L30 -42L28 -35L10 -31L-14 -31L-34 -36Z', 2.8, -50),
];

/// Sits on [donkey]; both have the same origin.
const womanRiding = [
  PenStroke(
    'M-4 -98C-15 -92 -21 -77 -21 -60C-22 -48 -18 -36 -14 -27C-4 -20 10 -20'
    ' 20 -25C25 -36 25 -50 18 -60C18 -74 14 -90 6 -97Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M20 -25C21 -21 26 -20 29 -22C28 -26 25 -30 23 -31',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M18 -60C8 -56 -6 -56 -16 -62M10 -57C16 -48 16 -36 13 -23M-2 -56C2 -46 1'
    ' -34 0 -22',
    width: .9,
    alpha: .65,
  ),
  PenStroke.hatch('M-20 -62L-8 -57L-6 -23L-14 -27L-20 -46Z', 2.6, -48),
  PenStroke(
    'M-6 -90C-3 -78 4 -70 12 -69C16 -70 18 -74 17 -77C12 -77 7 -82 5 -90',
    width: 1.1,
    paper: true,
  ),
  PenStroke.hatch('M-4 -84L3 -74L13 -72L10 -69L2 -72Z', 2.2, -48),
  PenStroke(
    'M1 -120C7 -121 11 -117 11 -112L13 -108L11 -107C11 -103 8 -100 4 -101C0'
    ' -102 -2 -106 -2 -112Z',
    width: 1,
    paper: true,
  ),
  PenStroke('M7 -110C8 -109 9 -109 10 -110M8 -104L10 -104', width: .8),
  PenStroke(
    'M11 -115C9 -125 -5 -127 -10 -117C-14 -108 -12 -98 -20 -86C-14 -81 -2'
    ' -82 4 -88C8 -92 6 -98 3 -101C-3 -106 -1 -116 11 -115Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-11 -112L-4 -110L0 -98L4 -90L-4 -85L-17 -86Z', 2.2, -42),
];

const maryRiding = [
  ...womanRiding,
  PenStroke('O4 -110 16', width: .9, accent: true, alpha: .8),
];

const sheep = [
  PenStroke('M-11 -9L-12 0M-7 -8L-7 0M5 -9L5 0M10 -10L10 0', width: 1.3),
  PenStroke(
    'M-17 -11C-23 -14 -22 -22 -16 -23C-17 -30 -8 -32 -5 -28C-1 -33 7 -32 8'
    ' -27C15 -28 18 -21 14 -18C18 -13 12 -8 8 -10C5 -5 -1 -5 -3 -8C-7 -5'
    ' -13 -6 -13 -9C-15 -9 -16 -10 -17 -11Z',
    paper: true,
  ),
  PenStroke(
    'M-13 -19C-12 -23 -7 -22 -8 -18M-3 -22C-2 -26 3 -25 2 -21M-5 -13C-4 -17'
    ' 1 -16 0 -12M6 -17C7 -20 11 -19 10 -15',
    width: .8,
    alpha: .55,
  ),
  PenStroke.hatch('M-16 -12L12 -12L8 -9L-4 -7L-13 -8Z', 2.4, -55, alpha: .5),
  PenStroke(
    'M11 -29C13 -33 19 -33 22 -29C25 -26 27 -21 24 -19C20 -17 13 -20 11 -24Z',
    paper: true,
  ),
  PenStroke(
    'M13 -29C9 -31 6 -28 7 -24C10 -23 13 -25 13 -29Z',
    width: .9,
    paper: true,
  ),
  PenStroke('O19.5 -26 0.8', solid: true),
];

const sheepGrazing = [
  PenStroke('M-11 -9L-12 0M-7 -8L-7 0M5 -9L5 0M9 -10L10 0', width: 1.3),
  PenStroke(
    'M-17 -11C-23 -14 -22 -22 -16 -23C-17 -30 -8 -32 -5 -28C-1 -33 7 -32 8'
    ' -27C15 -28 18 -21 14 -18C18 -13 12 -8 8 -10C5 -5 -1 -5 -3 -8C-7 -5'
    ' -13 -6 -13 -9C-15 -9 -16 -10 -17 -11Z',
    paper: true,
  ),
  PenStroke(
    'M-13 -19C-12 -23 -7 -22 -8 -18M-3 -22C-2 -26 3 -25 2 -21M-5 -13C-4 -17'
    ' 1 -16 0 -12',
    width: .8,
    alpha: .55,
  ),
  PenStroke.hatch('M-16 -12L12 -12L8 -9L-4 -7L-13 -8Z', 2.4, -55, alpha: .5),
  PenStroke(
    'M12 -21C16 -23 21 -19 22 -14C23 -9 24 -3 20 -2C16 -1 14 -6 13 -10C11'
    ' -13 10 -18 12 -21Z',
    paper: true,
  ),
  PenStroke(
    'M12 -20C8 -20 6 -16 8 -13C11 -13 13 -16 12 -20Z',
    width: .9,
    paper: true,
  ),
  PenStroke('O18.5 -13 0.8', solid: true),
];

const sheepLying = [
  PenStroke(
    'M-18 -3C-24 -5 -23 -13 -17 -14C-18 -21 -9 -23 -6 -19C-2 -24 6 -23 7 -18'
    'C14 -19 18 -12 15 -8C19 -4 14 1 9 -1C2 1 -8 1 -13 -1C-16 0 -18 -1'
    ' -18 -3Z',
    paper: true,
  ),
  PenStroke(
    'M-13 -10C-12 -14 -7 -13 -8 -9M-3 -13C-2 -17 3 -16 2 -12M-5 -5C-4 -9 1'
    ' -8 0 -4',
    width: .8,
    alpha: .55,
  ),
  PenStroke.hatch('M-17 -4L14 -4L10 -1L-12 -1Z', 2.4, -55, alpha: .5),
  PenStroke(
    'M10 -20C12 -24 18 -24 21 -20C24 -17 26 -12 23 -10C19 -8 12 -11 10 -15Z',
    paper: true,
  ),
  PenStroke(
    'M12 -20C8 -22 5 -19 6 -15C9 -14 12 -16 12 -20Z',
    width: .9,
    paper: true,
  ),
  PenStroke('M17 -17C18 -16 19 -16 20 -17', width: .9),
];

/// Its feet are at y 24.
const camel = [
  PenStroke('M-34 -52C-40 -46 -40 -38 -38 -32', width: 1),
  PenStroke(
    'M-21 -40L-17 -12L-22 20L-15 23L-11 -10L-10 -40M16 -40L13 -12L5 19L12 23'
    'L19 -10L24 -40',
    width: 1,
    alpha: .7,
    paper: true,
  ),
  PenStroke.hatch(
    'M-21 -40L-17 -12L-22 20L-15 23L-11 -10L-10 -40Z',
    2.4,
    -40,
    alpha: .6,
  ),
  PenStroke.hatch(
    'M16 -40L13 -12L5 19L12 23L19 -10L24 -40Z',
    2.4,
    -40,
    alpha: .6,
  ),
  PenStroke(
    'M-34 -48C-36 -34 -30 -24 -31 -10L-36 20L-27 23L-24 -8C-20 -20 -16 -30'
    ' -14 -40M17 -42C21 -28 23 -18 23 -8L25 21L34 23L30 -9C31 -22 33 -34'
    ' 31 -46',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-35 -48C-34 -58 -24 -61 -16 -62C-12 -76 2 -78 8 -64C14 -60 22 -58 28'
    ' -56C36 -56 38 -66 38 -76C38 -86 40 -93 47 -95C52 -97 56 -94 59 -92'
    'L66 -88C68 -84 64 -82 60 -83L51 -84C48 -82 48 -76 47 -68C46 -54 40'
    ' -44 31 -40C14 -36 -12 -34 -24 -38C-32 -39 -36 -42 -35 -48Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M47 -95C44 -99 43 -101 44 -103C48 -102 50 -99 50 -96',
    width: 1,
    paper: true,
  ),
  PenStroke('O54.5 -91 0.9', solid: true),
  PenStroke.hatch('M-32 -46L26 -46L30 -41L10 -37L-14 -36L-28 -40Z', 2.8, -50),
  PenStroke.hatch(
    'M39 -78L43 -76L42 -56L34 -46L30 -50L37 -62Z',
    2.4,
    -40,
    alpha: .4,
  ),
  PenStroke(
    'M-20 -63C-10 -58 6 -58 14 -62L18 -42C6 -38 -12 -38 -22 -42Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .14,
  ),
  PenStroke(
    'M-20 -46L-21 -42M-14 -44L-15 -39M-7 -43L-7 -38M0 -42L0 -37M7 -43L8 -38'
    'M13 -44L15 -40M-20 -48C-10 -44 6 -44 16 -48',
    width: .8,
    accent: true,
    alpha: .8,
  ),
  PenStroke('M60 -84C54 -74 34 -72 16 -76', width: .8, alpha: .7),
];

/// Heads face right and are placed by their middle.
const womanHead = [
  PenStroke(
    'M-3 -10C3 -11 7 -7 7 -2L9 2L7 3C7 7 4 10 0 9C-4 8 -6 4 -6 -2Z',
    width: 1,
    paper: true,
  ),
  PenStroke('M2 0C3 1 4 1 5 0M4 6L6 6', width: .8),
  PenStroke(
    'M7 -5C5 -15 -9 -17 -14 -7C-18 2 -16 12 -24 24C-18 29 -6 28 0 22C4 18 2'
    ' 12 -1 9C-7 4 -5 -6 7 -5Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-15 -2L-8 0L-4 12L0 20L-8 25L-21 24Z', 2.2, -42),
];

const maryHead = [
  ...womanHead,
  PenStroke('O0 0 16', width: .9, accent: true, alpha: .8),
];

const manHead = [
  PenStroke(
    'M-4 -10C3 -11 7 -7 6 -2L8 1L6 2C6 6 3 9 -1 8C-5 7 -7 2 -7 -3Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M6 3C7 10 4 15 0 15C-4 15 -6 9 -5 2C-2 7 2 6 6 3Z',
    width: .9,
    paper: true,
  ),
  PenStroke.hatch('M6 4L3 15L-3 14L-5 3Z', 1.4, 70, alpha: .7),
  PenStroke(
    'M6 -7C4 -14 -7 -15 -10 -8C-13 -2 -12 5 -8 9C-6 7 -6 3 -5 -1C-3 -5 1 -7'
    ' 6 -7Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke.hatch(
    'M5 -8L-5 -13L-11 -5L-10 6L-7 8L-5 -1Z',
    1.6,
    -60,
    width: .8,
    alpha: .7,
  ),
];

const jesusHead = [
  PenStroke(
    'M-4 -10C3 -11 7 -7 6 -2L8 1L6 2C6 6 3 9 -1 8C-5 7 -7 2 -7 -3Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M6 3C7 9 4 13 1 13C-3 13 -5 8 -5 2C-2 6 2 6 6 3Z',
    width: .9,
    paper: true,
  ),
  PenStroke.hatch('M6 4L3 13L-3 12L-5 3Z', 1.5, 70, alpha: .6),
  PenStroke(
    'M6 -7C4 -15 -8 -16 -12 -8C-15 0 -12 8 -16 18C-12 22 -7 21 -4 16C-3 9 -7'
    ' 4 -5 -1C-3 -5 1 -7 6 -7Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-3 -12C-9 -8 -8 4 -11 16M0 -12C-5 -8 -7 -2 -6 4',
    width: .8,
    alpha: .6,
  ),
  PenStroke.hatch(
    'M-6 -13L-11 -7L-12 6L-15 17L-9 19L-7 4L-6 -4Z',
    2,
    -60,
    alpha: .5,
  ),
  PenStroke('O-2 -1 18', width: .9, accent: true, alpha: .8),
];

const hoodedHead = [
  PenStroke(
    'M-4 -10C3 -11 7 -7 6 -2L8 1L6 2C6 6 3 9 -1 8C-5 7 -7 2 -7 -3Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M5 4C6 10 3 14 0 13C-3 12 -4 8 -3 5C0 7 3 6 5 4Z',
    width: .9,
    paper: true,
  ),
  PenStroke.hatch('M5 4L2 13L-2 11L-3 5Z', 1.4, 70, alpha: .7),
  PenStroke(
    'M6 -7C4 -15 -7 -16 -11 -9C-15 -2 -13 8 -18 16C-13 18 -7 16 -5 10C-6 2'
    ' -4 -4 6 -7Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-9 -10C-3 -12 2 -10 6 -7M-10 -7C-4 -9 1 -7 5 -5',
    width: .8,
    alpha: .7,
  ),
  PenStroke.hatch('M-12 -4L-6 -2L-7 12L-16 15Z', 2, -40, alpha: .5),
];

const bethlehemStar = [
  PenStroke(
    'M0 -17L3 -4L14 0L3 4L0 24L-3 4L-14 0L-3 -4Z',
    width: 1,
    accent: true,
    tint: .22,
  ),
  PenStroke(
    'M8 -8L13 -13M-8 -8L-13 -13M8 8L12 12M-8 8L-12 12M0 -22L0 -28M20 0L26 0'
    'M-20 0L-26 0',
    width: .9,
    accent: true,
    alpha: .7,
  ),
];

const maryKneeling = [
  PenStroke(
    'M-4 -62C-14 -56 -18 -42 -20 -28C-24 -16 -34 -8 -42 -2C-20 3 6 3 22 -1'
    'C22 -10 18 -20 16 -30C16 -44 12 -56 5 -62Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-10 -34C-12 -20 -18 -10 -26 -3M4 -28C4 -18 4 -8 2 1M12 -28C14 -18 14'
    ' -8 14 0',
    width: .8,
    alpha: .6,
  ),
  PenStroke.hatch('M-17 -38L-10 -34L-14 -16L-26 -3L-39 -3L-24 -14Z', 2.6, -48),
  PenStroke(
    'M-6 -56C-2 -44 6 -38 13 -39L22 -52L26 -51C25 -40 20 -31 13 -30C4 -30 -5'
    ' -36 -9 -50',
    width: 1.1,
    paper: true,
  ),
  PenStroke.hatch('M-6 -48L4 -39L14 -38L11 -31L0 -34Z', 2.2, -48),
];

const manger = [
  PenStroke('M-27 0L-12 -20M-13 0L-27 -20M27 0L12 -20M13 0L27 -20', width: 1.6),
  PenStroke(
    'M-22 -40C-24 -48 -14 -52 -4 -51C8 -51 20 -46 22 -40Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-8 -50C-5 -46 -5 -42 -8 -38M2 -51C6 -47 6 -42 3 -38M12 -49C15 -45 15'
    ' -42 13 -38',
    width: .8,
    alpha: .7,
  ),
  PenStroke(
    'M-24 -44C-28 -48 -25 -56 -18 -55C-12 -54 -10 -47 -14 -43C-17 -40 -21'
    ' -41 -24 -44Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M-22 -49C-21 -48 -20 -48 -19 -49M-17 -47C-16 -46 -15 -46 -15 -47',
    width: .7,
  ),
  PenStroke('O-18 -49 12', width: .9, accent: true, alpha: .85),
  PenStroke('M-36 -39L36 -39L28 -16L-28 -16Z', width: 1.3, paper: true),
  PenStroke('M-34 -32L34 -32M-31 -24L31 -24', width: .9, alpha: .7),
  PenStroke.hatch('M0 -38L35 -38L28 -17L4 -17Z', 2.8, -50, alpha: .5),
  PenStroke(
    'M-34 -39L-40 -44M-30 -39L-33 -47M-26 -39L-30 -34M-10 -39L-14 -33M4 -39'
    'L6 -33M16 -39L20 -34M26 -40L31 -47M31 -39L39 -45M34 -39L40 -36',
    width: .9,
    accent: true,
    alpha: .8,
  ),
];

const ox = [
  PenStroke(
    'M-60 -3C-68 -18 -60 -40 -40 -45C-22 -49 -4 -46 6 -40L16 -20L10 0C-14 3'
    ' -42 2 -60 -3Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-60 -14L-30 -18L6 -12L8 -2L-40 0L-58 -4Z', 3, -50),
  PenStroke('M-40 0C-38 -8 -26 -10 -18 -6L-12 0', width: 1, alpha: .8),
  PenStroke(
    'M6 -46C10 -52 22 -52 28 -47L30 -36C30 -30 34 -24 30 -20C26 -16 18 -17'
    ' 15 -21C12 -28 6 -34 6 -46Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M7 -47C0 -50 -2 -58 2 -63C4 -57 8 -53 12 -51M26 -49C32 -52 34 -58 31'
    ' -63C28 -58 25 -54 21 -51',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M6 -44C-1 -46 -5 -43 -6 -39C0 -36 4 -38 7 -41',
    width: 1,
    paper: true,
  ),
  PenStroke('O20 -39 0.9', solid: true),
  PenStroke(
    'M16 -24C20 -27 26 -27 30 -24M22 -21L23 -21M28 -22L28 -21',
    width: .8,
    alpha: .8,
  ),
];

/// The right wing of [angel], from the shoulder.
const wing = [
  PenStroke(
    'M6 -10C16 -36 40 -56 74 -62C70 -52 66 -47 60 -43C67 -44 70 -43 73 -42'
    'C66 -33 60 -29 53 -27C59 -26 62 -25 65 -23C56 -14 48 -11 40 -10C45'
    ' -8 47 -6 49 -3C36 4 18 4 7 2Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M14 -10C26 -26 42 -38 60 -43M16 -6C28 -17 40 -24 53 -27M16 -2C24 -7 32'
    ' -10 40 -10',
    width: .8,
    alpha: .6,
  ),
  PenStroke.hatch('M8 -8L18 -24L30 -34L24 -14L14 0Z', 2.4, -40),
];

/// Placed by the middle of the chest.
const angel = [
  PenStroke(
    'M-8 -15C-13 0 -14 18 -20 40C-24 56 -34 70 -48 80C-32 82 -20 76 -8 84C2'
    ' 76 14 82 28 74C19 60 16 42 14 24C13 8 12 -6 9 -15Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke('M-13 12C-4 16 6 16 14 11M-13 15C-4 19 6 19 14 14', width: .9),
  PenStroke(
    'M-8 20C-11 42 -18 62 -30 77M0 20C0 42 -4 62 -10 79M8 19C10 42 12 60 18 74',
    width: .8,
    alpha: .6,
  ),
  PenStroke.hatch('M-12 20L-7 20L-16 56L-32 77L-44 79L-24 54Z', 2.6, -48),
  PenStroke(
    'M7 -14C16 -14 24 -22 29 -34L34 -32C32 -16 24 -3 11 0',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M29 -34C28 -39 31 -43 33 -44C35 -41 35 -36 34 -32',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M-8 -14C-18 -10 -26 -4 -36 0L-34 6C-22 6 -14 4 -9 0',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-36 0C-41 0 -44 3 -45 6C-41 8 -37 7 -34 6',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M-6 -28C-7 -36 7 -36 7 -28C7 -21 4 -17 0 -17C-4 -17 -6 -22 -6 -28Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M-3.5 -27C-3 -26 -2 -26 -1.5 -27M2 -27C2.5 -26 3.5 -26 4 -27M-1 -22C0'
    ' -21 1 -21 2 -22',
    width: .8,
  ),
  PenStroke(
    'M-7 -24C-13 -36 -6 -41 1 -40C9 -41 13 -34 8 -23C10 -17 12 -16 14 -14C9'
    ' -13 6 -15 6 -20C8 -27 6 -32 0 -33C-5 -32 -8 -27 -5 -20C-6 -15 -9'
    ' -13 -13 -14C-10 -17 -8 -19 -7 -24Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke.hatch(
    'M-8 -28L-3 -39L6 -39L10 -30L5 -32L-5 -31Z',
    1.7,
    -60,
    alpha: .55,
  ),
  PenStroke('O0 -29 17', width: .9, accent: true, alpha: .85),
];

const shepherdSitting = [
  PenStroke(
    'M-6 -44C-14 -38 -16 -26 -18 -14C-20 -8 -22 -4 -20 -1C-8 2 14 2 30 -1C32'
    ' -6 28 -10 24 -12C22 -20 18 -24 12 -24C12 -34 8 -42 4 -45Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M12 -24C4 -22 -2 -14 -4 -3M24 -12C16 -12 12 -8 10 -1',
    width: .9,
    alpha: .7,
  ),
  PenStroke.hatch('M-14 -30L-6 -26L-6 -4L-18 -3Z', 2.4, -48),
  PenStroke(
    'M-5 -40C-2 -30 6 -24 14 -26L26 -40L23 -43L13 -33C7 -34 4 -38 3 -43',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M23 -43C23 -47 25 -50 27 -50C28 -46 28 -42 26 -40',
    width: .9,
    paper: true,
  ),
];

const fire = [
  PenStroke('M-13 1L11 -6M-11 -6L13 1M-4 2L6 -7', width: 2),
  PenStroke(
    'M-1 -4C-11 -8 -8 -18 -2 -27C-2 -20 2 -20 3 -25C8 -17 10 -8 1 -4Z',
    width: 1.1,
    accent: true,
    tint: .22,
  ),
  PenStroke(
    'M0 -5C-4 -9 -1 -14 1 -17C3 -12 5 -8 0 -5Z',
    width: .9,
    accent: true,
    alpha: .8,
  ),
];

const palm = [
  PenStroke(
    'M-5 0C-3 -30 -2 -60 8 -92L13 -90C5 -60 4 -30 6 0',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-4 -12C0 -10 3 -10 6 -12M-3 -26C0 -24 3 -24 5 -26M-2 -40C1 -38 4 -38 6'
    ' -40M0 -54C3 -52 5 -52 7 -53M3 -68C5 -66 8 -66 10 -67M6 -80C8 -78'
    ' 10 -78 12 -79',
    width: .9,
    alpha: .7,
  ),
  PenStroke.hatch('M1 -4L5 -4L5 -40L12 -88L9 -88L2 -50Z', 2.6, -40),
];

/// Apart from the trunk, so they can sway.
const palmLeaves = [
  PenStroke(
    'M10 -92C-4 -108 -26 -106 -38 -90C-24 -96 -8 -94 10 -92Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M10 -92C0 -116 -16 -126 -32 -122C-18 -114 -4 -106 10 -92Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M10 -92C10 -114 22 -128 38 -130C30 -118 20 -108 10 -92Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M10 -92C22 -110 42 -110 54 -96C40 -100 26 -98 10 -92Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M10 -92C-6 -94 -20 -84 -24 -68C-14 -78 -2 -86 10 -92ZM10 -92C24 -94 38'
    ' -86 42 -70C32 -80 22 -88 10 -92Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke.hatch('M6 -94L-6 -102L-26 -100L-14 -95Z', 2, 70),
  PenStroke.hatch('M14 -94L28 -104L46 -101L30 -98Z', 2, 110),
  PenStroke.hatch('M10 -96L18 -114L32 -126L22 -110Z', 2, 20),
  PenStroke.hatch('M8 -96L-6 -112L-24 -121L-10 -108Z', 2, -20),
];

/// Bodies come without a head, so it can be turned.
const manStanding = [
  PenStroke('M25 0C25 -30 26 -60 25 -98', width: 1.4),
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
    'M-13 -66C-16 -54 -18 -46 -22 -36C-16 -34 -10 -36 -8 -44',
    width: 1,
    alpha: .8,
  ),
  PenStroke(
    'M-4 -75C0 -63 8 -57 16 -57L24 -62L23 -55C16 -50 6 -49 0 -53C-8 -58 -11'
    ' -67 -9 -75',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-7 -68L2 -59L15 -56L12 -51L1 -53Z', 2.4, -48),
  PenStroke('O25 -58.5 2.4', width: 1, paper: true),
];

/// Sits on [camel]; both have the same origin.
const kingRiding = [
  PenStroke(
    'M-6 -98C-16 -93 -19 -80 -18 -66C-18 -60 -16 -56 -12 -54C-2 -51 8 -52 16'
    ' -56C18 -62 17 -68 14 -72C14 -82 12 -92 6 -98Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke('M14 -57C18 -52 20 -46 20 -40L26 -39', width: 1.1),
  PenStroke.hatch('M-18 -72L-8 -70L-6 -54L-14 -55Z', 2.4, -48),
  PenStroke(
    'M-6 -92C-4 -82 4 -76 12 -76L18 -78L17 -73C10 -69 0 -70 -6 -76',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-1 -114C5 -115 9 -112 8 -107L10 -104L8 -103C8 -99 6 -96 2 -97C-2 -98'
    ' -4 -103 -4 -107Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M8 -102C9 -95 7 -90 3 -90C-1 -90 -3 -96 -2 -103C1 -98 5 -99 8 -102Z',
    width: .9,
    paper: true,
  ),
  PenStroke.hatch('M8 -101L5 -90L0 -91L-2 -102Z', 1.4, 70, alpha: .7),
  PenStroke(
    'M-5 -110C-9 -104 -9 -97 -14 -92C-9 -90 -5 -92 -3 -97L-3 -106Z',
    width: 1,
    paper: true,
  ),
  PenStroke.hatch('M-6 -108L-3 -106L-4 -95L-12 -92Z', 1.8, -45),
  PenStroke(
    'M-7 -111L-9 -122L-4 -117L0 -125L4 -118L9 -122L9 -112C4 -109 -2 -109 -7'
    ' -111Z',
    width: 1,
    accent: true,
    paper: true,
    tint: .2,
  ),
];

/// A whole shepherd with his staff.
const shepherd = [
  PenStroke(
    'M23 0C23 -30 24 -60 24 -86C24 -98 38 -98 37 -87C37 -83 33 -82 32 -85',
    width: 1.4,
  ),
  PenStroke(
    'M-5 -4L-8 0L0 0L2 -4M8 -4L8 0L16 0L13 -4',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-6 -78C-15 -72 -17 -52 -17 -34C-17 -22 -19 -12 -21 -4C-10 0 8 0 18 -4'
    'C16 -20 15 -40 12 -58C11 -68 9 -76 4 -79Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-14 -40C-6 -37 6 -37 13 -41M-14 -37C-6 -34 6 -34 14 -38',
    width: .9,
  ),
  PenStroke(
    'M-6 -34C-7 -22 -10 -12 -12 -5M2 -34C2 -22 1 -12 0 -4M9 -36C10 -24 11'
    ' -14 11 -6',
    width: .8,
    alpha: .6,
  ),
  PenStroke.hatch('M-16 -36L-8 -34L-12 -4L-20 -4Z', 2.6, -48),
  PenStroke(
    'M-4 -74C-1 -62 6 -54 14 -53L23 -57L22 -51C16 -46 6 -45 0 -50C-8 -56 -11'
    ' -66 -9 -74',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-7 -66L2 -56L14 -52L10 -47L0 -50Z', 2.4, -48),
  PenStroke('O23.5 -54 2.4', width: 1, paper: true),
  PenStroke(
    'M-1 -96C6 -97 10 -93 9 -88L11 -85L9 -84C9 -80 6 -77 2 -78C-2 -79 -4 -84'
    ' -4 -89Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M8 -82C9 -76 6 -72 3 -73C0 -74 -1 -78 0 -81C3 -79 6 -80 8 -82Z',
    width: .9,
    paper: true,
  ),
  PenStroke.hatch('M8 -82L5 -73L1 -75L0 -81Z', 1.4, 70, alpha: .7),
  PenStroke(
    'M9 -93C7 -101 -4 -102 -8 -95C-12 -88 -10 -78 -15 -70C-10 -68 -4 -70 -2'
    ' -76C-3 -84 -1 -90 9 -93Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-6 -96C0 -98 5 -96 9 -93M-7 -93C-1 -95 4 -93 8 -91',
    width: .8,
    alpha: .7,
  ),
  PenStroke.hatch('M-9 -90L-3 -88L-4 -74L-13 -71Z', 2, -40, alpha: .5),
];

const walking = [
  PenStroke(
    'M-24 -10L-33 -7L-27 -1L-18 -6M18 -6L22 0L31 -1L25 -7',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-5 -79C-14 -74 -14 -56 -14 -42C-17 -28 -26 -17 -35 -9C-22 -3 -10 -10 0'
    ' -7C10 -4 20 -3 30 -7C23 -22 15 -42 12 -58C11 -68 9 -77 4 -80Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-14 -44C-6 -40 6 -40 13 -44M-14 -41C-6 -37 6 -37 13 -41',
    width: .9,
  ),
  PenStroke(
    'M-6 -37C-9 -26 -16 -16 -24 -8M2 -38C2 -26 -1 -16 -4 -8M8 -39C12 -26 16'
    ' -16 21 -7',
    width: .8,
    alpha: .6,
  ),
  PenStroke.hatch('M-14 -39L-6 -37L-18 -10L-32 -9Z', 2.6, -48),
  PenStroke(
    'M-13 -66C-18 -54 -24 -48 -32 -42C-25 -36 -16 -38 -10 -46',
    width: 1,
    alpha: .8,
  ),
  PenStroke(
    'M-4 -75C0 -64 7 -60 14 -61L25 -68L25 -61C17 -54 6 -52 0 -55C-8 -60 -11'
    ' -67 -9 -75',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-7 -68L2 -61L15 -59L12 -55L1 -56Z', 2.4, -48),
  PenStroke('O27 -65 2.6', width: 1, paper: true),
];

const kneeling = [
  PenStroke('M-34 -6L-44 -4L-42 2L-30 1', width: 1.1, paper: true),
  PenStroke(
    'M-6 -62C-15 -56 -17 -42 -18 -30C-22 -18 -32 -10 -38 -3C-20 3 0 3 22 0'
    'C24 -10 22 -20 14 -28C14 -42 11 -56 3 -63Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-16 -32C-8 -28 6 -26 14 -29M-10 -28C-12 -16 -20 -8 -28 -2M4 -27C6 -16'
    ' 4 -8 2 1',
    width: .8,
    alpha: .65,
  ),
  PenStroke.hatch('M-16 -34L-8 -30L-14 -14L-26 -2L-36 -3L-22 -16Z', 2.6, -48),
  PenStroke(
    'M3 -56C12 -46 22 -42 34 -42L35 -36C20 -34 6 -38 -2 -46',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M-6 -57C0 -44 12 -34 28 -31L42 -34L43 -28C28 -22 8 -24 -4 -36C-10 -42'
    ' -12 -50 -10 -57',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-8 -50L6 -36L28 -30L26 -25L6 -28L-6 -38Z', 2.4, -48),
  PenStroke(
    'M42 -34C46 -36 50 -36 52 -34C50 -31 46 -29 43 -28M34 -42C38 -44 42 -44'
    ' 44 -42C42 -39 38 -37 35 -36',
    width: .9,
    paper: true,
  ),
];

/// The shepherd on the way home, with [sheepOnShoulders] behind him and
/// [armHolding] in front.
const carrying = [
  PenStroke(
    'M-14 -5L-20 -1L-11 1L-6 -4M10 -5L12 0L21 0L16 -5',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-6 -79C-15 -74 -15 -56 -15 -40C-16 -26 -20 -14 -25 -5C-12 1 6 1 20 -4'
    'C17 -20 14 -40 13 -58C13 -68 11 -77 6 -80Z',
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
];

const sheepOnShoulders = [
  PenStroke(
    'M-30 -80C-36 -82 -36 -92 -29 -93C-28 -101 -17 -102 -14 -97C-8 -103 2'
    ' -102 4 -97C12 -100 22 -96 20 -88C24 -82 18 -76 12 -78C4 -74 -8 -74'
    ' -14 -78C-20 -74 -29 -75 -30 -80Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-26 -86C-25 -90 -20 -89 -21 -85M-20 -94C-19 -97 -14 -96 -15 -92',
    width: .8,
    alpha: .55,
  ),
  PenStroke(
    'M20 -92C24 -98 32 -98 34 -92C37 -88 38 -83 35 -81C31 -79 24 -82 21 -86Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M22 -92C18 -94 15 -91 16 -87C19 -86 22 -88 22 -92Z',
    width: .9,
    paper: true,
  ),
  PenStroke('M28 -89C29 -88 30 -88 31 -89', width: .9),
];

/// One arm and two legs of the sheep. The other arm is its mirror image.
const armHolding = [
  PenStroke(
    'M-24 -80L-13 -69L-9 -61M-18 -80L-9 -70L-5 -63',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-13 -76C-20 -68 -26 -56 -25 -50C-24 -45 -18 -45 -15 -50C-12 -56 -9 -60'
    ' -6 -64L-12 -70C-14 -66 -16 -62 -18 -58',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-22 -62L-18 -58L-14 -52L-19 -46L-24 -49Z', 2, -48),
  PenStroke(
    'M-12 -70C-13 -74 -9 -76 -6 -73C-3 -71 -3 -67 -6 -64Z',
    width: 1,
    paper: true,
  ),
];

/// Jesus with his arm stretched out over the lake.
const commanding = [
  PenStroke(
    'M-6 -79C-15 -74 -16 -56 -16 -40C-17 -26 -22 -14 -28 -5C-12 1 6 1 20 -4'
    'C17 -20 14 -40 12 -58C11 -68 9 -77 4 -80Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-14 -44C-6 -40 6 -40 13 -44M2 -40C3 -24 2 -14 1 -3M8 -41C11 -26 13 -16'
    ' 14 -6',
    width: .8,
    alpha: .65,
  ),
  PenStroke(
    'M4 -79C-2 -60 -8 -34 -10 -4L-28 -5C-22 -14 -17 -26 -16 -40C-24 -30 -34'
    ' -26 -44 -24C-32 -36 -24 -50 -18 -66C-15 -74 -8 -80 4 -79Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .16,
  ),
  PenStroke(
    'M-6 -72C-12 -54 -16 -34 -18 -8M-12 -66C-16 -50 -22 -40 -32 -31',
    width: .8,
    accent: true,
    alpha: .7,
  ),
  PenStroke(
    'M-4 -74C4 -68 14 -70 24 -78L40 -90L44 -84C36 -72 24 -60 10 -58C0 -58 -8'
    ' -64 -9 -72',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-4 -68L10 -66L26 -74L22 -66L10 -60L0 -61Z', 2.2, -48),
  PenStroke(
    'M40 -90C43 -97 46 -102 49 -103C52 -99 50 -90 44 -84M46 -95L49 -97',
    width: 1,
    paper: true,
  ),
];

/// Someone in a boat, down to the edge that hides the rest.
const seated = [
  PenStroke(
    'M-5 -32C-14 -28 -16 -12 -17 6L16 6C16 -10 13 -26 6 -32Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke('M-6 -26C-4 -12 4 -4 14 -4L18 -8', width: 1, alpha: .85),
  PenStroke.hatch('M-14 -18L-6 -18L0 -4L-2 5L-16 5Z', 2.4, -48),
];

const mast = [
  PenStroke('M-3 -26L0 -156L5 -156L6 -26', width: 1.2, paper: true),
  PenStroke('M3 -154L-84 -34M4 -154L88 -40', width: .8, alpha: .55),
];

const sail = [
  PenStroke('M-60 -138L64 -148', width: 1.8),
  PenStroke(
    'M-56 -138C-20 -134 30 -138 60 -147C76 -116 74 -84 58 -54C24 -62 -14 -60'
    ' -44 -50C-34 -80 -38 -110 -56 -138Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-20 -137C-10 -110 -8 -84 -14 -58M22 -140C34 -112 34 -86 26 -60',
    width: .8,
    alpha: .55,
  ),
  PenStroke(
    'M-42 -112C-8 -106 38 -110 70 -118M-39 -103C-6 -97 38 -100 71 -108',
    width: .9,
    accent: true,
    alpha: .8,
  ),
  PenStroke.hatch(
    'M30 -138L60 -146L72 -110L58 -56L36 -60L42 -100Z',
    3,
    -50,
    alpha: .4,
  ),
];

/// The boat's origin is in the middle of the waterline.
const hull = [
  PenStroke(
    'M-94 -34C-70 -24 58 -22 98 -42C92 -16 76 8 56 15L-60 15C-78 8 -90 -12'
    ' -94 -34Z',
    width: 1.4,
    paper: true,
  ),
  PenStroke(
    'M-91 -26C-64 -15 58 -14 95 -33M-86 -14C-60 -4 58 -3 88 -20M-78 -2C-56 6'
    ' 54 6 76 -7',
    width: .9,
    alpha: .7,
  ),
  PenStroke.hatch('M-88 -16L86 -20L72 4L54 14L-60 14L-78 4Z', 3, -50),
  PenStroke(
    'M-94 -34C-98 -40 -97 -46 -92 -48M98 -42C104 -48 104 -56 98 -60',
    width: 1.3,
  ),
];

/// A breaking wave.
const crest = [
  PenStroke(
    'M-94 14C-62 4 -46 -48 -6 -66C20 -77 46 -64 45 -44C35 -56 16 -52 14 -35'
    'C14 -15 46 2 94 12',
    width: 1.4,
    paper: true,
  ),
  PenStroke(
    'M-72 12C-46 -2 -34 -38 2 -53M-50 13C-28 0 -18 -26 6 -36M-22 13C-8 6 0'
    ' -6 10 -14',
    width: .9,
    alpha: .65,
  ),
  PenStroke.hatch(
    'M-70 10L-40 -26L-8 -52L8 -42L10 -20L40 6L30 12Z',
    3.4,
    -36,
    alpha: .42,
  ),
  PenStroke(
    'M45 -44C48 -40 46 -36 43 -36M38 -50C36 -44 31 -44 30 -48M24 -52C22 -46'
    ' 17 -46 17 -50',
    width: 1,
  ),
  PenStroke('O54 -52 1.8O60 -40 1.2O50 -30 1.4O38 -30 1', width: .8, alpha: .8),
];

/// Hangs from its origin.
const lantern = [
  PenStroke('M-1 0C-4 4 -5 6 -5 8L5 8C5 6 4 4 1 0', width: 1),
  PenStroke('M-6 8L6 8L5 22L-5 22Z', width: 1.1, paper: true, tint: .12),
  PenStroke('M-6 24L6 24', width: 1.4),
  PenStroke(
    'M0 20C-4 17 -1 13 0 10C2 13 4 17 0 20Z',
    width: .9,
    accent: true,
    tint: .3,
  ),
];

/// With a long beard, for Noah and Moses.
const elderHead = [
  PenStroke(
    'M-4 -10C3 -11 7 -7 6 -2L8 1L6 2C6 6 3 9 -1 8C-5 7 -7 2 -7 -3Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M6 -7C4 -15 -8 -16 -12 -8C-15 0 -13 8 -17 16C-13 19 -8 17 -5 11C-7 4 -5'
    ' -4 6 -7Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-2 -12C-8 -8 -8 4 -12 15M1 -11C-4 -8 -6 -3 -6 4',
    width: .8,
    alpha: .55,
  ),
  PenStroke(
    'M6 2C10 9 10 20 5 29C-1 25 -6 17 -6 8C-6 5 -5 3 -5 0C-3 6 2 6 6 2Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M3 7C5 13 6 19 5 25M-1 8C0 14 1 19 3 23M-4 7C-4 12 -2 16 0 19',
    width: .8,
    alpha: .6,
  ),
  PenStroke('M1 -3C2 -2 3 -2 4 -3', width: .8),
];

/// Like [manStanding], but with folded hands and no staff.
const standing = [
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
    'M-4 -75C-3 -63 3 -55 11 -55L18 -66L22 -64C22 -54 17 -46 11 -46C1 -46 -8'
    ' -54 -10 -72',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-8 -66L-1 -57L10 -52L10 -47L0 -50Z', 2.4, -48),
  PenStroke(
    'M18 -66C18 -70 20 -73 23 -74C25 -71 24 -67 22 -64',
    width: 1,
    paper: true,
  ),
];

/// Lying down, its face towards the reader.
const lion = [
  PenStroke(
    'M-50 -8C-62 -8 -70 -16 -66 -25C-64 -29 -60 -27 -61 -23C-62 -17 -56 -14'
    ' -48 -15',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-66 -25C-71 -28 -70 -35 -64 -36C-60 -33 -59 -28 -61 -24Z',
    width: 1,
    accent: true,
    paper: true,
    tint: .16,
  ),
  PenStroke(
    'M-50 -2C-58 -12 -54 -30 -40 -34C-24 -38 -4 -36 10 -32L26 -10L26 1L-44 1'
    'C-47 1 -49 0 -50 -2Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-46 0C-46 -14 -34 -20 -24 -14C-18 -10 -18 -4 -22 0M-24 1L-8 1C-4 0 -5'
    ' -5 -10 -5L-20 -5',
    width: 1.1,
  ),
  PenStroke.hatch('M-52 -12L-36 -16L-22 -14L4 -10L10 0L-44 0Z', 2.8, -48),
  PenStroke(
    'M8 -12L10 -4L34 -5C42 -5 44 1 38 2L6 2C0 2 -2 -8 2 -14Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke('M35 -4L34 -1M39 -3L38 0', width: .8, alpha: .8),
  PenStroke(
    'M18 -66C24 -72 33 -69 35 -63C43 -63 48 -55 45 -48C51 -42 48 -33 41 -31'
    'C40 -23 32 -19 26 -22C20 -16 10 -18 8 -25C0 -25 -5 -33 -1 -40C-6 -46'
    ' -3 -55 4 -57C5 -65 12 -69 18 -66Z',
    width: 1.2,
    accent: true,
    paper: true,
    tint: .16,
  ),
  PenStroke(
    'M8 -58L12 -53M2 -46L8 -44M3 -34L9 -36M12 -25L15 -31M26 -24L26 -28M38'
    ' -33L34 -36M44 -47L37 -46M36 -60L32 -55M22 -66L22 -60',
    width: .9,
    accent: true,
    alpha: .8,
  ),
  PenStroke(
    'M12 -55C9 -60 14 -63 17 -58M29 -58C32 -63 37 -60 34 -55',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M12 -48C13 -60 33 -60 34 -48C35 -42 31 -38 30 -34C28 -28 18 -28 16 -34'
    'C15 -38 11 -42 12 -48Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M15 -47C16 -45.5 18.5 -45.5 20 -47M26 -47C27.5 -45.5 30 -45.5 31 -47'
    'M23 -37L23 -34C21 -32 19 -32 18 -33.5M23 -34C25 -32 27 -32 28 -33.5',
    width: .9,
  ),
  PenStroke('M20 -40L26 -40L23 -36.5Z', solid: true),
];

/// In flight, facing right, placed by its middle.
const dove = [
  PenStroke(
    'M-4 -3C-10 -14 -20 -22 -32 -24C-28 -18 -26 -16 -22 -14C-26 -14 -28 -14'
    ' -30 -13C-24 -6 -16 -1 -7 1Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M-36 8C-28 3 -20 1 -12 0C-6 -5 4 -8 12 -7C14 -12 21 -13 24 -8L29 -6L24'
    ' -4C22 4 12 9 2 9C-6 9 -12 7 -18 6L-34 14L-31 9Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-4 -2C-6 -16 -2 -30 10 -40C12 -33 12 -30 11 -26C14 -29 16 -30 18 -31C20'
    ' -20 16 -8 8 0Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M0 -6C0 -16 4 -24 11 -29M5 -4C7 -12 11 -18 17 -23M-10 -3C-14 -8 -19 -12'
    ' -24 -15',
    width: .8,
    alpha: .6,
  ),
  PenStroke('O20 -8 0.8', solid: true),
];
