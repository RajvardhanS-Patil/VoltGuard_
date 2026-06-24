---
name: Standardized Utility System
colors:
  surface: '#0e1417'
  surface-dim: '#0e1417'
  surface-bright: '#333a3d'
  surface-container-lowest: '#080f12'
  surface-container-low: '#161d1f'
  surface-container: '#1a2123'
  surface-container-high: '#242b2e'
  surface-container-highest: '#2f3639'
  on-surface: '#dde3e7'
  on-surface-variant: '#bbc9cf'
  inverse-surface: '#dde3e7'
  inverse-on-surface: '#2b3134'
  outline: '#859398'
  outline-variant: '#3c494e'
  surface-tint: '#3cd7ff'
  primary: '#a8e8ff'
  on-primary: '#003642'
  primary-container: '#00d4ff'
  on-primary-container: '#00586b'
  inverse-primary: '#00677e'
  secondary: '#b9c7e6'
  on-secondary: '#233049'
  secondary-container: '#3a4761'
  on-secondary-container: '#a8b5d4'
  tertiary: '#ffd9a1'
  on-tertiary: '#432c00'
  tertiary-container: '#feb528'
  on-tertiary-container: '#6c4900'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#b4ebff'
  primary-fixed-dim: '#3cd7ff'
  on-primary-fixed: '#001f27'
  on-primary-fixed-variant: '#004e5f'
  secondary-fixed: '#d7e2ff'
  secondary-fixed-dim: '#b9c7e6'
  on-secondary-fixed: '#0d1b33'
  on-secondary-fixed-variant: '#3a4761'
  tertiary-fixed: '#ffdeae'
  tertiary-fixed-dim: '#ffba3d'
  on-tertiary-fixed: '#281900'
  on-tertiary-fixed-variant: '#604100'
  background: '#0e1417'
  on-background: '#dde3e7'
  surface-variant: '#2f3639'
typography:
  headline-lg:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: -0.01em
  headline-md:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
    letterSpacing: -0.01em
  headline-sm:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '600'
    lineHeight: 24px
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  body-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 18px
  label-md:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.05em
  label-sm:
    fontFamily: Inter
    fontSize: 11px
    fontWeight: '500'
    lineHeight: 14px
    letterSpacing: 0.05em
  mono-sm:
    fontFamily: monospace
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 18px
rounded:
  sm: 0.125rem
  DEFAULT: 0.25rem
  md: 0.375rem
  lg: 0.5rem
  xl: 0.75rem
  full: 9999px
spacing:
  unit: 4px
  gutter: 12px
  margin: 16px
  container-padding: 12px
  stack-sm: 4px
  stack-md: 8px
  stack-lg: 16px
---

## Brand & Style
The design system is rooted in high-density utilitarianism and professional reliability. It prioritizes function over form, favoring a "standard software" aesthetic that minimizes cognitive load for technical operators. The brand personality is clinical, precise, and authoritative.

The style is **Minimalist-Functional**. It eschews all decorative elements, such as gradients, blurs, or glow effects, in favor of a strict flat-surface architecture. Visual interest is generated through precise alignment, consistent border treatments, and purposeful use of status colors against a muted, dark-mode foundation.

## Colors
The palette is engineered for prolonged monitoring in low-light environments. 

- **Primary Accent:** Used exclusively for active states, primary actions, and critical focus points. Use sparingly to maintain the system's "no-nonsense" tone.
- **Surface Tiers:** `#0f1416` serves as the base canvas, while `#1c2428` is used for elevated containers or sidebars.
- **Borders:** A universal `#27344d` provides a low-contrast but crisp definition between UI modules.
- **Status Colors:** These carry heavy semantic weight. They must be used for data points, status icons, and system logs to communicate system health immediately.

## Typography
This design system utilizes a strict Inter-based scale. The emphasis is on legibility and information density.

- **Scale:** Type sizes are kept small to maximize on-screen data. Headlines do not exceed 24px.
- **Monospacing:** Use system monospaced fonts for "System Logs," timestamps, and raw data values to ensure character alignment in tables.
- **Case:** Use uppercase for labels and headers of small data modules to provide structural distinction without increasing font size.

## Layout & Spacing
The layout follows a high-density **Fluid Grid** model optimized for dashboard environments.

- **Rhythm:** A 4px baseline grid governs all spacing.
- **Density:** Gutters are narrowed to 12px to allow more data columns in tables and lists.
- **Reflow:** On desktop, use a 12-column grid. On tablet, switch to 6 columns. On mobile, stack all containers vertically with a standard 16px side margin.
- **Modular Containers:** All content must reside within bordered containers to maintain clear structural separation in the absence of shadows.

## Elevation & Depth
Depth is communicated through **Tonal Layering** and **Crisp Outlines** rather than shadows.

- **Flat Surfaces:** Use `#0f1416` for the background and `#1c2428` for cards or content blocks. 
- **Borders:** Every interactive or distinct container must have a 1px solid border using `#27344d`.
- **Zero Elevation:** Do not use box-shadows or blurs. Hierarchy is established by contrast and border placement. For modals or overlays, use a slightly darker semi-transparent dimming of the background without any blur.

## Shapes
The shape language is conservative and architectural. 

- **Corner Radius:** A universal 4px (`0.25rem`) radius is applied to buttons, inputs, and cards. This provides a "softened" professional look without appearing overly friendly or consumer-focused.
- **Strictness:** Do not use pill-shapes or circular buttons (except for 1:1 ratio icons).

## Components

- **Buttons:** Use `#27344d` for secondary buttons with white text. Primary buttons use the `#00d4ff` accent with black text for maximum contrast. All buttons are 32px or 36px in height to maintain density.
- **Tables & Lists:** The core of the system. Use 1px bottom borders for rows. Alternate row colors are permitted for high-row-count tables. Timestamps and IDs must use the `mono-sm` type scale.
- **Status Indicators:** Represented by small 8px circles or subtle text color changes. Never use glowing pulses.
- **Input Fields:** Background should be the same as the parent container or one step darker. Use a 1px border that changes to `#00d4ff` on focus.
- **Chips:** Small, rectangular tags with 2px radius. Backgrounds should be low-opacity versions of status colors (e.g., a dark red background for "Critical" chips) with solid text.
- **System Logs:** A dedicated container style using a black background, monospaced font, and no internal padding between entries to maximize visible history.