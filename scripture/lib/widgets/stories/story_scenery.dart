import '../pen_drawing.dart';

// What stands around the people in the story drawings.

const starsA = [
  PenStroke(
    'M40 52L46 52M43 48L43 56M128 30L134 30M131 26L131 34M318 118L324 118'
    'M321 114L321 122',
    width: .9,
    alpha: .7,
  ),
  PenStroke('O84 84 1O176 62 1.2O236 34 0.9O340 60 1', solid: true, alpha: .6),
];

const starsB = [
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

/// Around its origin.
const sun = [
  PenStroke('O0 0 21', width: 1.2, accent: true, tint: .16),
];

/// Apart from the [sun], so they can turn.
const sunRays = [
  PenStroke(
    'M0 -32L0 -42M24 -23L31 -30M32 0L42 0M24 24L31 31M0 32L0 42M-24 24L-31 31'
    'M-32 0L-42 0M-24 -23L-31 -30',
    width: 1,
    accent: true,
    alpha: .7,
  ),
];

const moon = [
  PenStroke(
    'M-5 -17C5 -17 13 -25 11 -37C27 -29 27 -3 5 1C-5 3 -11 -3 -13 -9C-10 -9'
    ' -8 -16 -5 -17Z',
    width: 1.1,
    accent: true,
    tint: .14,
  ),
];

const birds = [
  PenStroke(
    'M0 0C4 -6 10 -6 13 -1C16 -6 22 -6 26 -1M38 20C41 15 46 15 48 19C51 15 56'
    ' 15 59 19',
    width: 1.1,
    alpha: .75,
  ),
];

const fewStars = [
  PenStroke(
    'M46 48L52 48M49 44L49 52M216 40L222 40M219 36L219 44M150 92L155 92'
    'M152.5 88.5L152.5 95.5',
    width: .9,
    alpha: .7,
  ),
  PenStroke(
    'O98 30 1O176 58 1.1O20 98 .9O250 92 1O112 112 .9',
    solid: true,
    alpha: .6,
  ),
];

const grass = [
  PenStroke('M0 0L-4 -10M3 0L3 -12M6 -1L11 -9', width: 1, alpha: .8),
];

const tree = [
  PenStroke(
    'M-7 0C-4 -16 -8 -28 -6 -42L-18 -58M8 0C5 -16 7 -28 8 -40L20 -56M0 -44L1'
    ' -62',
    width: 1.3,
  ),
  PenStroke.hatch('M-1 -2L6 -2L6 -40L0 -44Z', 2.6, -48),
];

/// Apart from the [tree], so they can sway.
const leaves = [
  PenStroke(
    'M-36 -54C-54 -56 -54 -78 -38 -80C-40 -98 -18 -106 -8 -96C2 -110 28 -106'
    ' 30 -90C46 -94 58 -76 46 -66C54 -54 38 -44 28 -52C18 -42 4 -46 -2'
    ' -54C-12 -44 -28 -44 -36 -54Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M-28 -74C-22 -82 -12 -82 -8 -76M8 -84C14 -92 24 -88 28 -80M4 -66C10 -72'
    ' 20 -72 24 -64',
    width: .9,
    alpha: .6,
  ),
  PenStroke.hatch(
    'M-42 -60L-10 -62L40 -64L36 -52L20 -50L0 -56L-20 -50L-34 -56Z',
    2.8,
    -40,
  ),
];

const thorns = [
  PenStroke(
    'M-46 2C-44 -18 -30 -36 -8 -44C10 -50 26 -44 34 -32M-34 2C-34 -20 -14'
    ' -34 6 -32C26 -30 38 -16 42 0M-18 2C-22 -22 2 -52 24 -56M10 2C6 -20'
    ' 20 -40 46 -44M-46 -14C-30 -10 -8 -14 6 -26C18 -36 20 -46 18 -56',
    width: 1.2,
    alpha: .9,
  ),
  PenStroke(
    'M-42 -10L-49 -14M-36 -22L-42 -29M-24 -34L-26 -42M-8 -44L-10 -52M10 -47'
    'L12 -54M-30 -12L-36 -16M-20 -25L-21 -33M4 -32L4 -40M22 -28L27 -35'
    'M36 -14L43 -17M-17 -14L-24 -12M-8 -32L-15 -31M8 -47L3 -52M12 -18L6'
    ' -20M20 -33L15 -38M34 -42L34 -49M-30 -10L-29 -3M-8 -14L-6 -7M10 -31'
    'L16 -27',
    width: 1,
  ),
];

const rocks = [
  PenStroke(
    'M0 0L4 -46L22 -74L30 -118L52 -132L74 -120L84 -84L104 -64L112 0Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M22 -74L42 -66L48 -34L40 0M30 -118L50 -100L56 -70L84 -84M48 -34L78 -40'
    'L92 -10M50 -100L74 -120',
    width: .9,
    alpha: .7,
  ),
  PenStroke.hatch(
    'M50 -100L74 -120L84 -84L104 -64L112 0L92 -8L78 -40L56 -70Z',
    3.4,
    -56,
    alpha: .45,
  ),
  PenStroke.hatch('M4 -44L22 -72L40 -66L46 -34L38 -2L2 -2Z', 5, -56, alpha: .3),
];

const clouds = [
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

/// Three of these, falling one after another, make a downpour.
const rain = [
  PenStroke(
    'M20 90L12 118M58 104L50 132M96 84L88 112M134 100L126 128M170 88L162 116'
    'M212 104L204 132M250 86L242 114M288 100L280 128M326 88L318 116M352'
    ' 108L344 136M36 150L28 178M80 164L72 192M322 156L314 184M276 146'
    'L268 174',
    width: .8,
    alpha: .5,
  ),
];
