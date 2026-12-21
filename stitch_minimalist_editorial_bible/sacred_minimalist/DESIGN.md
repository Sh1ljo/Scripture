---
name: Sacred Minimalist
colors:
  surface: '#131313'
  surface-dim: '#131313'
  surface-bright: '#393939'
  surface-container-lowest: '#0e0e0e'
  surface-container-low: '#1b1b1b'
  surface-container: '#1f1f1f'
  surface-container-high: '#2a2a2a'
  surface-container-highest: '#353535'
  on-surface: '#e2e2e2'
  on-surface-variant: '#c4c7c8'
  inverse-surface: '#e2e2e2'
  inverse-on-surface: '#303030'
  outline: '#8e9192'
  outline-variant: '#444748'
  surface-tint: '#c6c6c7'
  primary: '#ffffff'
  on-primary: '#2f3131'
  primary-container: '#e2e2e2'
  on-primary-container: '#636565'
  inverse-primary: '#5d5f5f'
  secondary: '#c6c6cb'
  on-secondary: '#2f3034'
  secondary-container: '#46464b'
  on-secondary-container: '#b5b4ba'
  tertiary: '#ffffff'
  on-tertiary: '#303032'
  tertiary-container: '#e4e2e4'
  on-tertiary-container: '#656466'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#e2e2e2'
  primary-fixed-dim: '#c6c6c7'
  on-primary-fixed: '#1a1c1c'
  on-primary-fixed-variant: '#454747'
  secondary-fixed: '#e3e2e7'
  secondary-fixed-dim: '#c6c6cb'
  on-secondary-fixed: '#1a1b1f'
  on-secondary-fixed-variant: '#46464b'
  tertiary-fixed: '#e4e2e4'
  tertiary-fixed-dim: '#c8c6c8'
  on-tertiary-fixed: '#1b1b1d'
  on-tertiary-fixed-variant: '#474649'
  background: '#131313'
  on-background: '#e2e2e2'
  surface-variant: '#353535'
typography:
  display-lg:
    fontFamily: Playfair Display
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Playfair Display
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
  headline-lg-mobile:
    fontFamily: Playfair Display
    fontSize: 28px
    fontWeight: '600'
    lineHeight: 36px
  scripture-text:
    fontFamily: Playfair Display
    fontSize: 22px
    fontWeight: '400'
    lineHeight: 40px
  scripture-text-mobile:
    fontFamily: Playfair Display
    fontSize: 20px
    fontWeight: '400'
    lineHeight: 36px
  label-md:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '300'
    lineHeight: 16px
    letterSpacing: 0.1em
  label-sm:
    fontFamily: Inter
    fontSize: 10px
    fontWeight: '400'
    lineHeight: 12px
    letterSpacing: 0.05em
  ui-button:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '500'
    lineHeight: 20px
spacing:
  margin-page: 4rem
  margin-mobile: 1.5rem
  gutter-text: 2rem
  stack-xl: 5rem
  stack-md: 2rem
  stack-sm: 1rem
---

## Brand & Style

The brand identity of the design system is rooted in reverence, silence, and clarity. It aims to transform the digital reading experience into a sanctuary, removing every vestige of interface friction to allow the text to breathe. The target audience seeks a premium, contemplative environment that feels more like a limited-edition art book than a mobile application.

The design style is **Editorial Minimalism**. It rejects the typical "app-like" conventions of shadows and containers in favor of a high-contrast, typographic-led layout. The emotional response should be one of immediate calm and focus—a "luxury digital magazine" aesthetic where white space (or in this case, pure black space) is treated as a functional element of the composition.

## Colors

The palette is strictly monochrome, optimized for OLED displays to provide infinite depth and zero light bleed in low-light environments. 

- **Pure Black (#000000):** Used for the primary canvas to ensure perfect blacks and high contrast.
- **Pure White (#FFFFFF):** Reserved for primary scripture text and high-priority actions.
- **Cool Grey (#8E8E93):** Used for verse numbers, secondary labels, and inactive states to reduce visual noise.
- **Deep Zinc (#1C1C1E):** Used sparingly for hairline dividers or subtle background shifts where absolute separation is required.

## Typography

Typography is the primary architecture of the design system. We utilize **Playfair Display** for all editorial and scripture content to evoke the feeling of a printed Bible. A generous `line-height` (1.8x - 2.0x) is mandatory for scripture text to prevent visual crowding.

**Inter** is used as a functional secondary typeface for UI controls, navigation, and metadata. It should be used in lighter weights (300-500) to maintain the sophisticated, airy feel. Verse numbers should be set in Inter, positioned as small superscripts or in the margin, colored in the secondary grey to remain discoverable but non-distractive.

## Layout & Spacing

The layout follows a **Fixed-Width Column** philosophy. Regardless of screen size, the scripture text is constrained to a narrow, readable measure (60-70 characters per line) centered on the screen. This creates wide, empty margins that symbolize silence.

- **Desktop:** 12-column grid, but content is restricted to the central 6 columns. Margin-page is set to a minimum of 4rem to emphasize the editorial look.
- **Mobile:** A single column with 1.5rem side margins.
- **Rhythm:** Vertical spacing is extreme. Between chapters or major sections, use `stack-xl` to force a mental "pause." 

Dividers, when used, must be 0.5px or 1px hairlines in the secondary grey color, never spanning the full width of the screen unless separating distinct navigation zones.

## Elevation & Depth

This design system deliberately avoids depth. There are no shadows, no z-axis stacking, and no physical metaphors. 

Hierarchy is achieved exclusively through:
1. **Scale:** Larger type for chapter headers.
2. **Contrast:** White text for active reading, grey for metadata.
3. **Presence:** Items that need focus are surrounded by significant whitespace (empty black pixels).

If an overlay is necessary (e.g., a settings menu), it should be a solid black fill that completely replaces the view or a sharp-edged modal with a 1px white border. No backdrop blurs are permitted, as they introduce "visual noise" and complexity.

## Shapes

The shape language is **Strictly Square**. In alignment with the editorial magazine aesthetic, all buttons, inputs, and selection states feature 0px border-radii. Sharp corners convey precision, authority, and a modern architectural feel. 

Selection states (such as highlighting a verse) should be indicated by a subtle grey underline or a faint grey background block, maintaining the sharp-edged motif.

## Components

### Buttons
Primary actions are text-only (White, Inter, Uppercase) or contained within a 1px white outline with sharp corners. Ghost buttons are the default for secondary actions.

### Scripture Display
The core component. Verse numbers are rendered in `label-sm` (Inter) in the left margin or inline in the secondary grey color. The text uses `scripture-text` (Playfair Display) with no justification—left-aligned only to maintain natural word spacing.

### Input Fields
Inputs consist of a single 1px bottom-border in white. Labels sit above in `label-md`. There is no background fill for the input area.

### Navigation
Top and bottom navigation bars are transparent with minimal icons. Icons must be thin-stroke (1px) to match the weight of the Inter typeface. Labels are rarely used alongside icons; the icons should be universally understood symbols.

### Lists
Lists (such as a table of contents) are simple typographic stacks with generous vertical padding. No chevrons or arrows are used; the transition is implied by the interaction.