# StudyBuddy

## Solo-Built Full-Stack Graduation Project

[![Portfolio Showcase](https://img.shields.io/badge/Portfolio-Technical%20Showcase-50478E)](https://github.com/Yazan9-dev/StuddyBuddy---showcase)
![Frontend](https://img.shields.io/badge/Frontend-Flutter%20Web-02569B)
![Backend](https://img.shields.io/badge/Backend-Express%20%2B%20Prisma-2F855A)
![License](https://img.shields.io/badge/License-All%20Rights%20Reserved-8B1E2D)

StudyBuddy is a bilingual academic workspace that brings courses, notes, study resources, planning, collaboration, progress tracking, and course-aware AI assistance into one connected product.

**StudyBuddy was independently designed, engineered, and deployed by Alyazan Talal Aljohani as an end-to-end university graduation project.**

[Open the live application](https://studybuddy-web-2zb3.onrender.com/)

> This repository is a curated technical showcase. It contains verified product documentation, architecture diagrams, and limited sanitized code samples. The complete production source is maintained privately and is not included here.

> **ملخص عربي:** ستدي بادي مشروع تخرج فردي متكامل للواجهة الأمامية والخلفية، صُمم وطُوّر ونُشر بصورة مستقلة ليجمع أدوات الطالب الأكاديمية والتعاونية في مساحة واحدة ثنائية اللغة.

## Project overview

University study work is often fragmented across course pages, personal notes, shared materials, calendars, messaging tools, and generic AI assistants. That fragmentation makes it difficult to preserve course context, move from planning to execution, and understand progress across a semester.

StudyBuddy organizes the experience around a **course-centered workspace**:

1. Create and verify an account, sign in with Google, or recover account access.
2. Complete the academic profile and enter the personalized dashboard.
3. Enroll in courses and open a course hub that connects materials, notes, community posts, meetings, calendar events, and progress.
4. Use the AI assistant with selected-course context to explain, summarize, or generate structured study artifacts.
5. Review activity, progress, achievements, notifications, and personal settings across desktop, tablet, and mobile layouts.

## Independent ownership

**Role:** Sole Product Designer & Full-Stack Developer

The project demonstrates end-to-end ownership across:

- product concept, scope, UX, and information architecture
- Flutter web interface engineering and responsive behavior
- Express API design, validation, and error handling
- Prisma data modeling and PostgreSQL persistence
- registration, verification, login, Google authentication, and password recovery
- Gmail API-backed transactional email delivery
- Arabic/English localization and RTL/LTR direction handling
- theme, text-size, and high-contrast preferences
- AI integration, deployment, debugging, and final delivery

## Key product systems

### Academic workspace

- Personalized dashboard with academic and activity summaries
- Course catalog, enrollment, curriculum views, and course hubs
- Notes with ownership, visibility, saving, and voting behaviors
- Study resources, past-exam categorization, and course-scoped access
- Calendar events, meetings, notifications, and community discussions
- Study sessions, course progress, points, streaks, and achievements

### Course-aware AI

The AI assistant can work with an actively selected course and accessible course material. It supports explanation, summarization, quizzes, practice exams, and study-oriented conversations. Generated notes, quizzes, and exams are treated as structured artifacts that remain separate until the user explicitly attaches or saves them.

### Account lifecycle

- Email/password registration with server-side validation
- Password hashing with bcrypt
- Six-digit verification and recovery codes generated with cryptographic randomness
- HMAC-hashed code storage, expiration, consumption state, and attempt limits
- Google ID-token verification with audience and verified-email checks
- Forgot-password, reset-password, and authenticated password-change flows
- Bearer-token protection across frontend navigation and backend endpoints

## Architecture overview

```mermaid
flowchart LR
    USER[Student]
    UI[Flutter Web UI]
    STATE[ChangeNotifier and InheritedNotifier scopes]
    CLIENT[Central HTTP client]
    API[Express API]
    AUTH[Authentication and validation]
    DOMAIN[Academic and collaboration modules]
    AI[Anthropic API]
    EMAIL[Gmail API or configured email provider]
    ORM[Prisma ORM]
    DB[(PostgreSQL)]

    USER --> UI
    UI --> STATE
    STATE --> CLIENT
    CLIENT --> API
    API --> AUTH
    AUTH --> DOMAIN
    DOMAIN --> ORM
    ORM --> DB
    DOMAIN --> AI
    AUTH --> EMAIL
```

The frontend owns presentation, navigation, preference state, and API orchestration. The backend independently validates requests, verifies bearer tokens, applies record ownership and enrollment rules, coordinates external services, and persists authoritative data through Prisma.

See [Architecture](docs/architecture.md) for system boundaries and data flow.

## Technology stack

### Frontend

- Flutter and Dart
- Material 3
- Flutter localization generation and `intl`
- `http` for API communication
- `shared_preferences` for persisted client preferences and session state
- Custom `ChangeNotifier` and `InheritedNotifier` scopes

### Backend and data

- Node.js and Express 4
- Prisma ORM
- PostgreSQL
- JSON Web Tokens
- bcrypt
- Anthropic SDK
- Gmail API, SMTP, Resend, and console-preview email adapters

### Delivery

- Flutter web frontend
- Express API service
- Hosted PostgreSQL
- Environment-variable-based production configuration
- Render-hosted deployment, based on the deployed project and repository configuration guidance

## Authentication and account lifecycle

```mermaid
flowchart TD
    START[Account entry] --> CHOICE{Method}
    CHOICE -->|Email and password| REGISTER[Register]
    REGISTER --> HASH[Hash password]
    HASH --> CODE[Create expiring verification code]
    CODE --> SEND[Deliver verification email]
    SEND --> VERIFY[Validate code and attempts]
    VERIFY --> LOGIN[Issue JWT after verified login]

    CHOICE -->|Google| GOOGLE[Receive Google ID token]
    GOOGLE --> TOKENINFO[Verify provider claims and audience]
    TOKENINFO --> LINK[Link or create local account]
    LINK --> LOGIN

    LOGIN --> PROTECTED[Protected application and API routes]
    PROTECTED --> FORGOT[Recovery or password change]
    FORGOT --> RESETCODE[Create expiring recovery code]
    RESETCODE --> NEWPASS[Validate code and replace password hash]
```

Google authentication and Gmail email delivery are separate integrations: Google Sign-In verifies an identity token, while the Gmail API is one supported provider for sending account emails.

See [Authentication and security](docs/authentication-and-security.md) for verified controls and current boundaries.

## Data and persistence

The relational model connects users and academic profiles to courses, enrollments, notes, resources, quizzes, AI conversations, community posts, meetings, calendar events, notifications, progress records, study sessions, points, streaks, and achievements.

Important persistence rules include:

- unique email addresses and course codes
- one enrollment per user and course
- one saved-note or vote relationship per user and note
- one meeting participation record per user and meeting
- one progress record per user and course
- cascading cleanup for tightly owned records
- nullable course links where historical records may outlive a course association

See [Data model](docs/data-model.md).

## Accessibility and responsive design

The interface uses explicit layout modes rather than simply shrinking a desktop screen:

- **Mobile:** up to 699 px, with a drawer and bottom navigation
- **Tablet:** 700–1099 px, with a compact sidebar
- **Desktop:** 1100 px and above, with a full navigation sidebar

Verified user preferences include system/light/dark appearance, three text-size levels, and high-contrast variants. Arabic switches the root interface to RTL while English uses LTR. These are concrete accessibility-related measures, not a claim of formal WCAG conformance.

See [Accessibility and responsive design](docs/accessibility-and-responsive-design.md).

## Localization

StudyBuddy supports Arabic and English through Flutter localization resources, locale-aware UI copy, persisted language preferences, root-level direction switching, and localized academic labels. Number-format and calendar-system preferences are also separated into application-level controllers.

See [Localization](docs/localization.md).

## Engineering decisions

### 1. Course-centered information architecture

Courses are not a disconnected list. A course becomes the shared context for notes, resources, community activity, meetings, events, progress, quizzes, and AI assistance. This reduces navigation fragmentation and gives backend authorization a consistent boundary.

### 2. Explicit account lifecycle

Registration, verification, sign-in, Google linking, recovery, and password change are modeled as separate flows rather than one oversized authentication screen. The backend stores code lifecycle state and returns structured success and failure responses.

### 3. Responsive shell variants

Mobile, tablet, and desktop use different navigation structures. Centralized breakpoints and spacing utilities keep feature screens consistent while preserving device-appropriate navigation.

### 4. User-confirmed AI artifacts

The AI layer may return a structured note, quiz, or exam, but it does not claim that content was saved. Persistence happens only through an explicit product action, which keeps model output separate from authoritative course content.

### 5. Honest security boundaries

The implementation includes practical authentication controls, but this showcase does not describe the system as completely secure, formally audited, or enterprise-grade. Current improvement priorities are documented rather than hidden.

## Selected code samples

The public samples are deliberately small and adapted for review:

1. [Responsive application shell](code-samples/frontend/responsive-shell.dart)
2. [Verification-code lifecycle](code-samples/backend/auth-code-lifecycle.js)
3. [Relational domain excerpt](code-samples/data/domain-model.prisma)

Each sample explains what it demonstrates and what was intentionally omitted. See [Code samples](code-samples/README.md).

## Screenshots

No private or account-bearing screenshots were published automatically. A safe six-screen capture plan is documented in [assets/screenshots/README.md](assets/screenshots/README.md). This avoids publishing real account data, private URLs, or unverifiable substitute interfaces.

## Testing and quality

Verified quality mechanisms include:

- Flutter lint configuration
- centralized frontend API error handling and unauthorized-session cleanup
- backend request validation and normalized error responses
- database uniqueness constraints and transactional account-code operations
- an email-service verification script
- explicit loading, error, retry, and empty-state patterns in the product interface

A comprehensive automated test suite, CI pipeline, and coverage percentage were not verified in the private repository, so none are claimed here. See [Testing and quality](docs/testing-and-quality.md).

## Deployment

The product is delivered as a Flutter web client, an Express API, and a PostgreSQL database. Production values are supplied through hosting environment variables rather than committed credentials. The frontend receives its API base URL at build time.

See [Deployment](docs/deployment.md).

## Repository scope

This repository is **not** a runnable copy of the production application. It intentionally excludes:

- complete frontend and backend source trees
- full authentication modules and production configuration
- environment files, credentials, OAuth secrets, and email tokens
- the complete database schema and seed data
- real user data, test accounts, logs, and deployment administration details
- private repository links and proprietary visual assets

The public materials are provided for portfolio evaluation and technical discussion. The live application remains the authoritative product demonstration.

## Documentation

- [Product overview](docs/product-overview.md)
- [Architecture](docs/architecture.md)
- [User flows](docs/user-flows.md)
- [Authentication and security](docs/authentication-and-security.md)
- [Data model](docs/data-model.md)
- [Accessibility and responsive design](docs/accessibility-and-responsive-design.md)
- [Localization](docs/localization.md)
- [Testing and quality](docs/testing-and-quality.md)
- [Deployment](docs/deployment.md)
- [Code samples](code-samples/README.md)

## Rights

Copyright © 2026 Alyazan Talal Aljohani. All rights reserved.

See [LICENSE](LICENSE).
