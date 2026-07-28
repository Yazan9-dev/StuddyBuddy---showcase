# Accessibility and responsive design

## Scope

StudyBuddy includes concrete accessibility-related and responsive measures. No formal WCAG conformance level or independent accessibility audit is claimed.

## Responsive strategy

The frontend defines shared breakpoints:

| Mode | Width | Navigation |
|---|---:|---|
| Mobile | Up to 699 px | Drawer and bottom navigation |
| Tablet | 700–1099 px | Compact sidebar |
| Desktop | 1100 px and above | Full sidebar |

The shared responsive utility also centralizes:

- page and card padding
- section spacing
- card and dialog radius
- top-bar height
- mobile and desktop typography sizes
- dialog width and maximum height
- empty-state spacing
- control and icon sizing
- shell content width

This makes responsive behavior a cross-product system rather than a collection of isolated media-query fixes.

## Mobile behavior

The mobile shell uses:

- a navigation drawer for secondary destinations
- persistent bottom navigation for primary destinations
- compact top-bar behavior
- reduced content padding
- mobile-safe bottom spacing
- full-width dialogs where appropriate

The primary mobile destinations are dashboard, courses, AI, calendar, and settings. Meetings, community, and progress remain available through the drawer.

## Tablet behavior

Tablet layouts use a compact icon-led sidebar. The content area retains desktop-like structure while reducing navigation width and adjusting spacing, title sizes, and dialog dimensions.

## Desktop behavior

Desktop layouts use a full sidebar with labeled navigation and account context. Content is centered within a maximum width to avoid excessively long lines and uncontrolled card expansion.

## Theme and contrast

The application supports:

- system theme
- light theme
- dark theme
- high-contrast variants

High-contrast state is available to the root theme builder and also removes some decorative effects where appropriate.

## Text scaling

The interface provides three application text-size levels:

- default: `1.0`
- comfortable: `1.08`
- large: `1.24`

The app combines the platform text scale with the selected product scale and applies a viewport-aware cap to reduce destructive overflow while still supporting enlargement.

## Directionality

Arabic applies RTL direction at the application root. English applies LTR. Direction-aware Flutter widgets and `PositionedDirectional`, `BorderDirectional`, and similar APIs are used in shared layout components.

## Interaction and state communication

Verified interface patterns include:

- labeled form fields
- loading states and skeletons
- empty states
- error and retry states
- tooltips on compact navigation controls
- disabled states during asynchronous actions
- route-level handling of invalid identifiers
- session-expiry redirection

## Current limitations

The following were not comprehensively verified:

- a complete keyboard-only audit across every screen
- consistent focus restoration after all dialogs and route changes
- screen-reader announcements for every asynchronous error
- a user-facing reduced-motion setting
- automated accessibility testing
- formal WCAG conformance

These are appropriate targets for a future accessibility-hardening pass.
