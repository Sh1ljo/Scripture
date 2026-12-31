import 'dart:ui';
import '../pen_drawing.dart';
import 'david_scenes.dart' show davidBody;
import 'easter_scenes.dart' show blessing;
import 'moses_scenes.dart' show wanderer;
import 'scene_parts.dart';
import 'story_figures.dart';

// People in more poses, for the pictures of the whole Bible. They face right
// and stand on their origin.

/// With folded hands.
const stands = PenBody(standing, Offset(3.5, -87));

/// With a staff.
const leans = PenBody(manStanding, Offset(3.5, -87));
const walks = PenBody(walking, Offset(3, -87.5));

/// On their knees, with both hands stretched out.
const begs = PenBody(kneeling, Offset(5.7, -70.5));

/// On their knees, with folded hands.
const kneels = PenBody(maryKneeling, Offset(4.6, -72.3));

/// On the ground.
const sits = PenBody(shepherdSitting, Offset(4, -51));

/// Down to an edge that hides the rest.
const behindEdge = PenBody(seated, Offset(2.4, -42));

/// One arm raised high, with a cloak.
const commands = PenBody(commanding, Offset(3.5, -88));

/// Both arms open, with a cloak over the shoulder.
const opensArms = PenBody(blessing, Offset(1, -90));

/// Without arms, for someone who holds something.
const armless = PenBody(carrying, Offset(3.5, -87));
const boy = PenBody(davidBody, Offset(1.5, -81));

/// One arm stretched out in front.
const reaches = PenBody([
  ...carrying,
  PenStroke(
    'M-4 -76C2 -66 12 -64 24 -66L42 -71L44 -64C30 -56 14 -51 2 -54C-7 -57 -12'
    ' -66 -10 -75',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-7 -68L3 -60L22 -62L20 -56L4 -54L-4 -57Z', 2.4, -48),
  PenStroke(
    'M42 -71C46 -75 53 -76 57 -74C55 -69 49 -65 44 -64M48 -70L54 -71',
    width: 1,
    paper: true,
  ),
], Offset(3.5, -87));

/// Both arms raised to heaven.
const raisesArms = PenBody([
  ...carrying,
  PenStroke(
    'M-6 -76C-15 -78 -21 -88 -24 -101L-31 -99C-31 -84 -25 -70 -14 -63C-8 -63'
    ' -4 -69 -6 -76Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke(
    'M7 -76C16 -78 22 -88 25 -101L32 -99C32 -84 26 -70 15 -63C9 -63 5 -69 7'
    ' -76Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-10 -72L-24 -88L-30 -92L-24 -74L-13 -64Z', 2.2, -48),
  PenStroke(
    'M-31 -99C-33 -106 -31 -112 -28 -113C-24 -110 -23 -105 -24 -101M25 -101C24'
    ' -107 27 -113 30 -114C33 -110 33 -104 32 -99',
    width: 1,
    paper: true,
  ),
], Offset(1, -88));

/// On a seat, which has to be drawn behind.
const sitsUpright = PenBody([
  PenStroke('M15 -2L13 2L37 2L31 -4', width: 1.1, paper: true),
  PenStroke(
    'M-7 -77C-17 -71 -19 -50 -18 -34C-18 -26 -14 -22 -8 -22L13 -22C15 -14 15'
    ' -7 13 0L33 -1C35 -13 35 -26 31 -34C27 -41 18 -43 12 -43C12 -57 10 -70 3'
    ' -78Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M12 -43C4 -42 -4 -38 -9 -32M31 -34C25 -32 23 -20 24 -3M18 -38C16 -30 17'
    ' -14 18 -2',
    width: .9,
    alpha: .7,
  ),
  PenStroke.hatch('M-16 -50L-8 -46L-4 -28L-8 -24L-17 -30Z', 2.6, -48),
  PenStroke.hatch('M14 -30L22 -34L21 -2L14 -2L16 -14Z', 2.8, -48),
  PenStroke(
    'M-5 -73C-2 -60 6 -54 14 -54L27 -61L30 -55C22 -46 11 -43 2 -46C-6 -50 -11'
    ' -61 -10 -72',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-7 -64L2 -54L14 -52L12 -47L2 -48Z', 2.4, -48),
  PenStroke(
    'M27 -61C29 -65 34 -68 37 -67C37 -62 34 -57 30 -55',
    width: 1,
    paper: true,
  ),
], Offset(2, -85));

/// With the face to the ground.
const bows = PenBody([
  PenStroke('M-34 -5L-45 -3L-43 2L-30 1', width: 1.1, paper: true),
  PenStroke(
    'M20 -20C30 -18 40 -10 52 -7C54 -4 52 -1 48 -1L26 -3',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-38 0C-42 -16 -34 -32 -18 -36C0 -40 18 -34 28 -22C32 -14 28 -6 20 -3C4'
    ' 2 -18 3 -38 0Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-20 -36C-14 -26 -14 -12 -18 1M-2 -37C4 -26 4 -12 -2 0',
    width: .8,
    alpha: .65,
  ),
  PenStroke.hatch('M-36 -14L-22 -20L-2 -14L16 -8L10 -2L-34 -1Z', 2.6, -48),
], Offset(36, -20), nod: 62);

/// On the back, the face up and the feet to the right.
const lies = PenBody([
  PenStroke(
    'M-32 -4C-30 -14 -20 -17 -8 -17C12 -18 32 -15 46 -13C50 -17 55 -16 55 -10'
    'L54 -1L-30 -1Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-8 -17C-2 -12 0 -6 -1 -1M14 -17C19 -12 20 -6 19 -1M34 -14C38 -10 39 -5'
    ' 38 -1',
    width: .8,
    alpha: .65,
  ),
  PenStroke.hatch('M-28 -7L52 -7L52 -2L-28 -2Z', 2.8, -48),
  PenStroke(
    'M-22 -15C-12 -10 0 -10 10 -14L16 -12C8 -5 -8 -4 -20 -8',
    width: 1.1,
    paper: true,
  ),
], Offset(-40, -9), nod: -84);

/// Two people in each other's arms. The one on the left holds the other.
const embrace = [
  PenStroke(
    'M26 -5L38 0L50 -1L42 -8M-20 -5L-26 0L-14 1L-8 -4',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M20 -66C30 -64 36 -52 37 -38C39 -24 42 -12 46 -5C32 1 16 0 6 -3C8 -24 8'
    ' -46 14 -62Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke.hatch('M26 -40L36 -36L43 -7L28 -3L28 -22Z', 2.6, -48),
  PenStroke('M20 -36C20 -24 20 -12 18 -2', width: .8, alpha: .65),
  PenStroke(
    'M-8 -79C-17 -74 -19 -56 -19 -40C-20 -26 -24 -14 -29 -5C-14 1 4 1 14 -3C14'
    ' -22 14 -44 10 -60C8 -70 6 -78 0 -80Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-17 -42C-8 -38 2 -38 11 -42M-9 -38C-11 -24 -14 -14 -18 -4M0 -38C1 -24 0'
    ' -14 -2 -2',
    width: .8,
    alpha: .65,
  ),
  PenStroke.hatch('M-18 -40L-10 -37L-16 -4L-27 -6Z', 2.6, -48),
  PenStroke(
    'M-6 -74C0 -62 14 -58 34 -56L36 -48C18 -46 2 -48 -6 -56C-12 -62 -12 -70'
    ' -11 -74',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-9 -66L4 -57L32 -54L30 -49L6 -49L-5 -57Z', 2.4, -48),
  PenStroke(
    'M34 -56C39 -58 43 -56 44 -53C43 -49 40 -48 36 -48',
    width: 1,
    paper: true,
  ),
];

/// Seen from behind, for crowds. It has a head of its own.
const fromBehind = wanderer;

// Heads.

/// Smooth, with a halo, for angels who look like people.
const angelHead = [
  ...womanHead,
  PenStroke('O0 0 16', width: .9, accent: true, alpha: .8),
];

const _crownOnHead = PenStroke(
  'M-11 -9L-14 -22L-7 -16L-2 -25L3 -16L10 -20L8 -8C2 -12 -5 -12 -11 -9Z',
  width: 1,
  accent: true,
  paper: true,
  tint: .22,
);

const kingHead = [...manHead, _crownOnHead];
const queenHead = [...womanHead, _crownOnHead];

/// With the turban of a priest.
const priestHead = [
  ...elderHead,
  PenStroke(
    'M-12 -5C-17 -17 -6 -23 1 -21C9 -20 12 -12 8 -7C2 -11 -6 -10 -12 -5Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke('M-13 -12C-6 -16 4 -15 10 -12', width: .9, alpha: .7),
  PenStroke('M3 -13L8 -12L8 -8L3 -9Z', width: .8, accent: true, tint: .25),
];

/// The striped headcloth of a pharaoh.
const pharaohHead = [
  PenStroke(
    'M-4 -10C3 -11 7 -7 6 -2L8 1L6 2C6 6 3 9 -1 8C-5 7 -7 2 -7 -3Z',
    width: 1,
    paper: true,
  ),
  PenStroke('M1 8L3 16L-1 16L-1 8', width: 1, solid: true, alpha: .8),
  PenStroke('M2 -2C3 -1 4 -1 5 -2', width: .8),
  PenStroke(
    'M8 -7C5 -17 -10 -18 -14 -7C-17 2 -18 12 -20 20C-14 24 -6 22 -3 18C-5 10'
    ' -6 2 -5 -4C0 -6 4 -7 8 -7Z',
    width: 1.2,
    accent: true,
    paper: true,
    tint: .14,
  ),
  PenStroke(
    'M-13 -8L-4 -5M-15 -1L-6 0M-16 6L-6 6M-18 13L-5 12M7 -8C10 -10 10 -14 8'
    ' -15',
    width: .9,
    accent: true,
    alpha: .85,
  ),
];

const soldierHead = [
  PenStroke(
    'M-4 -10C3 -11 7 -7 6 -2L8 1L6 2C6 6 3 9 -1 8C-5 7 -7 2 -7 -3Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M-3 -13C-8 -24 -18 -20 -19 -8C-15 -11 -11 -12 -9 -11M-3 -13C4 -23 -6 -26'
    ' -14 -20',
    width: 1,
    accent: true,
    paper: true,
    tint: .2,
  ),
  PenStroke(
    'M8 -5C7 -15 -7 -17 -11 -8C-12 -2 -12 4 -14 8C-10 10 -7 8 -5 5L-3 5L-2 -4Z',
    width: 1.2,
    paper: true,
  ),
  PenStroke.hatch('M-9 -11L-3 -6L-5 4L-12 7L-11 -5Z', 1.8, -45, alpha: .6),
];

const crownOfThorns = PenStroke(
  'M-11 -7C-6 -13 2 -13 7 -8M-11 -10C-5 -9 2 -8 7 -11M-9 -12L-11 -16M-3 -13L-2'
  ' -17M3 -12L6 -16M7 -9L11 -10M-6 -8L-7 -5M1 -8L2 -5',
  width: 1.1,
  alpha: 1,
);

const jesusWithThorns = [...jesusHead, crownOfThorns];

/// A child's head, smooth and round.
const childHead = [
  PenStroke(
    'M-3 -9C4 -10 7 -6 6 -1L8 2L6 3C6 6 3 8 -1 8C-5 7 -7 2 -7 -3Z',
    width: 1,
    paper: true,
  ),
  PenStroke('M2 0C3 1 4 1 5 0M3 5C4 6 5 6 6 5', width: .8),
  PenStroke(
    'M6 -5C5 -13 -6 -14 -9 -7C-11 -2 -10 4 -7 7C-5 5 -6 1 -5 -2C-2 -5 2 -6 6'
    ' -5Z',
    width: 1.1,
    paper: true,
  ),
  PenStroke.hatch('M4 -8L-4 -11L-9 -4L-8 5L-5 -2Z', 1.8, -60, alpha: .6),
];

/// A Roman or Babylonian guard with a spear.
const guard = PenBody([
  PenStroke('M25 2C25 -40 26 -80 25 -124', width: 1.4),
  PenStroke(
    'M25 -124L21 -132L25 -146L29 -132Z',
    width: 1,
    paper: true,
  ),
  PenStroke(
    'M-12 -24L-11 -5L-16 0L-4 0L-3 -24M4 -24L6 -5L4 0L17 0L13 -6L12 -24',
    width: 1.1,
    paper: true,
  ),
  PenStroke(
    'M-9 -77C-18 -62 -22 -42 -25 -18L-12 -14L-2 -40Z',
    width: 1.1,
    accent: true,
    paper: true,
    tint: .16,
  ),
  PenStroke(
    'M-6 -79C-14 -74 -15 -58 -14 -46L-18 -22L17 -22L12 -46C12 -60 10 -76 4 -80Z',
    width: 1.3,
    paper: true,
  ),
  PenStroke(
    'M-14 -46L12 -46M-13 -42L12 -42M-10 -42L-13 -22M-3 -42L-4 -22M4 -42L5 -22M9'
    ' -42L12 -23M-13 -64C-6 -60 4 -60 11 -64M-14 -56C-6 -52 4 -52 12 -56',
    width: .9,
    alpha: .75,
  ),
  PenStroke.hatch('M-13 -68L-6 -64L-6 -48L-14 -47Z', 2.4, -48),
  PenStroke(
    'M-4 -75C0 -63 8 -57 16 -57L24 -62L23 -55C16 -50 6 -49 0 -53C-8 -58 -11'
    ' -67 -9 -75',
    width: 1.2,
    paper: true,
  ),
  PenStroke('O25 -58.5 2.4', width: 1, paper: true),
], Offset(3.5, -87));

/// An angel with moving wings, placed by the middle of the chest.
List<PenFigure> flyingAngel(double x, double y, {double scale = 1}) => [
      PenFigure(
        wing,
        x: x + 4 * scale,
        y: y - 6 * scale,
        scale: scale,
        motion: PenMotion(turns: 4, sway: 3, x: x, y: y),
      ),
      PenFigure(
        wing,
        x: x - 4 * scale,
        y: y - 6 * scale,
        scale: scale,
        flip: true,
        motion: PenMotion(turns: 4, sway: -3, x: x, y: y),
      ),
      PenFigure(angel, x: x, y: y, scale: scale),
    ];
