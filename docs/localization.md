# Localization

## Supported languages

StudyBuddy supports:

- English
- Arabic

English is the default when no saved preference exists.

## Translation structure

The frontend uses Flutter localization generation and `intl`, with English and Arabic resource files. A separate localized-text helper covers reusable literal UI strings and academic labels that need runtime mapping.

This hybrid structure supports both generated localization keys and existing product copy while the application continues to consolidate translations.

## Locale state

A root locale controller:

- limits supported language codes to English and Arabic
- loads the persisted language from browser-backed preferences
- updates the application locale
- stores the new preference
- exposes whether the active locale is Arabic

## Direction switching

The root application wraps all routes in `Directionality`:

- Arabic → RTL
- English → LTR

Shared layout components use direction-aware primitives where possible. This affects navigation borders, positioned elements, padding direction, text alignment, and page composition—not only translated strings.

## Persisted preference

The selected locale is stored through `shared_preferences`, allowing the web application to restore the user's language after reload.

## Localization-sensitive systems

### Academic labels

Course, major, department, and related academic values can be rendered through locale-aware helpers rather than displaying a single-language value everywhere.

### Numbers and calendar

Number-format and calendar-system preferences have separate application controllers. This keeps locale, digit presentation, and calendar selection conceptually independent.

### Responsive navigation

Mobile drawers, bottom navigation, tablet sidebars, and desktop sidebars all use the same localized labels while preserving the active route state.

### Authentication and account lifecycle

Registration, verification, login, recovery, profile completion, and settings must preserve both translated copy and correct direction through multiple asynchronous states.

## Current boundaries

- The showcase does not claim that every backend-generated error is fully localized.
- Some UI text is supported through a literal runtime map rather than generated keys.
- A complete translation-quality review by professional Arabic and English linguists was not verified.
- Localization support is described as implemented bilingual behavior, not as internationalization for arbitrary languages.
