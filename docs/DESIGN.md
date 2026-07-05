---
name: FitLink System
colors:
  surface: '#f3fcef'
  surface-dim: '#d4ddd0'
  surface-bright: '#f3fcef'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#edf6ea'
  surface-container: '#e8f0e4'
  surface-container-high: '#e2ebde'
  surface-container-highest: '#dce5d9'
  on-surface: '#161d16'
  on-surface-variant: '#3d4a3d'
  inverse-surface: '#2a322a'
  inverse-on-surface: '#ebf3e7'
  outline: '#6d7b6c'
  outline-variant: '#bccbb9'
  surface-tint: '#006e2f'
  primary: '#006e2f'
  on-primary: '#ffffff'
  primary-container: '#22c55e'
  on-primary-container: '#004b1e'
  inverse-primary: '#4ae176'
  secondary: '#555f6f'
  on-secondary: '#ffffff'
  secondary-container: '#d6e0f3'
  on-secondary-container: '#596373'
  tertiary: '#9d4300'
  on-tertiary: '#ffffff'
  tertiary-container: '#ff8e4d'
  on-tertiary-container: '#6d2d00'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#6bff8f'
  primary-fixed-dim: '#4ae176'
  on-primary-fixed: '#002109'
  on-primary-fixed-variant: '#005321'
  secondary-fixed: '#d9e3f6'
  secondary-fixed-dim: '#bdc7d9'
  on-secondary-fixed: '#121c2a'
  on-secondary-fixed-variant: '#3d4756'
  tertiary-fixed: '#ffdbca'
  tertiary-fixed-dim: '#ffb690'
  on-tertiary-fixed: '#341100'
  on-tertiary-fixed-variant: '#783200'
  background: '#f3fcef'
  on-background: '#161d16'
  surface-variant: '#dce5d9'
typography:
  display-lg:
    fontFamily: Inter
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 36px
    letterSpacing: -0.01em
  headline-md:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  title-lg:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-lg:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
    letterSpacing: 0.1px
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  container-margin-mobile: 16px
  container-margin-desktop: 48px
  gutter: 16px
---

## Brand & Style
The brand personality is professional, energizing, and premium, designed to bridge the gap between elite fitness coaching and accessible lifestyle improvement. It targets health-conscious individuals and professional coaches across the Arab world, demanding a UI that feels both internationally modern and locally relevant.

The design style follows a **Modern/Corporate** aesthetic rooted in Material Design 3 principles but refined with the high-end polish of **Apple Health** and the structured clarity of **Notion**. We utilize heavy whitespace, precise typography, and subtle tactile cues to create a trustworthy environment. The emotional response should be one of "attainable excellence"—clean, organized, and motivating.

## Colors
The palette is dominated by **Emerald Green**, symbolizing vitality, growth, and health. This is used for primary actions, progress indicators, and key brand moments. **Dark Gray** provides the grounding professional weight required for a premium marketplace, used for secondary actions and primary text.

We employ a "clean-first" approach where the background is pure white to maximize readability and contrast. A secondary surface color (Light Gray) is used for container backgrounds to create subtle grouping without adding visual noise. Tertiary Orange is reserved exclusively for high-urgency notifications or "new" badges to provide a warm accent that complements the green.

## Typography
**Inter** is selected for its exceptional legibility and modern, neutral character, which pairs seamlessly with Arabic system fonts (like IBM Plex Sans Arabic or traditional Naskh-style fonts). 

The hierarchy relies on strong weight contrasts. Headlines use Bold/700 weights to establish clear section anchors, while body text uses a generous 1.5x line height to ensure comfortable reading of coach bios and workout plans. For mobile devices, headline sizes scale down slightly to prevent awkward line breaks while maintaining their visual dominance.

## Layout & Spacing
This design system utilizes an **8pt Spacing System** to ensure mathematical harmony across all components. The layout follows a **Fluid Grid** model for mobile and tablet, transitioning to a **Max-Width Centered Fixed Grid (1280px)** for desktop to maintain a premium, editorial feel.

- **Mobile:** 4-column grid, 16px margins.
- **Tablet:** 8-column grid, 24px margins.
- **Desktop:** 12-column grid, 24px gutters.

Spacing between related elements (like an icon and its label) should use `4px` or `8px`, while spacing between distinct sections should use `32px` or more to lean into the "clean and minimal" philosophy.

## Elevation & Depth
Elevation is expressed through **Ambient Shadows** and **Tonal Layering**, avoiding heavy gradients. 

1.  **Level 0 (Base):** White background.
2.  **Level 1 (Cards):** Surface color with a subtle 1px border (#E5E7EB) or an ultra-soft, diffused shadow (0px 4px 12px rgba(0,0,0,0.05)).
3.  **Level 2 (Active/Floating):** Used for bottom navigation bars and floating action buttons. These use a more pronounced shadow (0px 8px 24px rgba(0,0,0,0.1)) to indicate they sit above the content scroll.

We avoid neomorphism in favor of high-contrast clarity. Surfaces are used to group information, such as coach cards or workout stats, creating a clear "containerized" hierarchy.

## Shapes
The shape language is defined by **Rounded (0.5rem / 8px)** base corners, scaling up to **1rem (16px)** and **1.25rem (20px)** for major containers and cards. This creates a friendly, "app-like" feel that is approachable and modern.

Buttons and input fields should maintain a consistent 8px-12px radius, while coach profile cards and featured marketplace items use the larger 20px radius to create a distinct, premium visual anchor.

## Components
- **Buttons:** Primary buttons are solid Emerald Green with white text, using a minimum height of 48px for accessibility. Secondary buttons use a Dark Gray outline or a ghost style.
- **Premium Cards:** These are the centerpiece. They use a white background, 20px corner radius, and a subtle light-gray border. Content is padded by 16px. Imagery should have a soft dimming overlay if text is placed on top.
- **Bottom Navigation:** Fixed at the bottom for mobile. Uses 24px icons with 12px labels. The active state is indicated by the Primary Green color and a subtle tonal shift in the icon.
- **Input Fields:** 48px-56px height, 12px corner radius, with a 1px light gray border that turns Emerald Green on focus. Labels always sit above the field for clarity.
- **Chips/Tags:** Used for "Specialties" (e.g., CrossFit, Yoga). These use a 100px (pill) radius, a light green background, and dark green text to signify status without being overwhelming.
- **Progress Indicators:** Linear bars for workout completion using Primary Green against a Light Gray track.