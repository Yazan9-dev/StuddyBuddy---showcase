# Architecture

## System overview

StudyBuddy uses a client–API–database architecture with external integrations for AI, identity verification, and transactional email.

```mermaid
flowchart TB
    subgraph Client
        UI[Flutter Material UI]
        ROUTER[Route generation and guards]
        SCOPES[Auth, locale, theme, calendar, and number scopes]
        HTTP[Central API client]
        PREFS[(Browser-backed preferences)]
    end

    subgraph Server
        EXPRESS[Express application]
        AUTH[JWT authentication middleware]
        VALIDATION[Validation utilities]
        MODULES[Academic and collaboration modules]
        ERRORS[Normalized error middleware]
        EMAIL[Email adapter layer]
        AI[AI orchestration]
    end

    subgraph Data
        PRISMA[Prisma ORM]
        POSTGRES[(PostgreSQL)]
    end

    subgraph External
        GOOGLE[Google token verification]
        GMAIL[Gmail API]
        ANTHROPIC[Anthropic API]
    end

    UI --> ROUTER
    UI --> SCOPES
    SCOPES --> PREFS
    SCOPES --> HTTP
    HTTP --> EXPRESS
    EXPRESS --> AUTH
    EXPRESS --> VALIDATION
    AUTH --> MODULES
    VALIDATION --> MODULES
    MODULES --> PRISMA
    PRISMA --> POSTGRES
    MODULES --> AI
    AI --> ANTHROPIC
    AUTH --> EMAIL
    EMAIL --> GMAIL
    AUTH --> GOOGLE
    EXPRESS --> ERRORS
```

## Frontend architecture

### Application state

The frontend uses lightweight application-owned state rather than a third-party global state package. `ChangeNotifier` controllers are exposed through `InheritedNotifier` scopes for:

- authenticated user and session state
- locale
- theme, text size, and contrast
- calendar system
- number format

This makes cross-cutting preferences available at the application root while feature screens remain responsible for their own view-specific state.

### Routing

A central route generator classifies public, account-setup, and protected routes. Protected navigation redirects unauthenticated users to sign-in. Authenticated users are redirected away from login and registration routes toward account completion or the dashboard.

Client guards improve the experience but are not treated as authorization. Backend middleware independently verifies bearer tokens for protected endpoints.

### Network boundary

A central HTTP client:

- builds requests from a configurable API base URL
- attaches JSON headers
- includes the bearer token when present
- decodes normalized responses
- turns non-success responses into typed API exceptions
- clears the local session after an authenticated `401` response

### Responsive shell

The main shell uses three layout modes:

- mobile drawer and bottom navigation
- tablet compact sidebar
- desktop full sidebar

Centralized breakpoint, spacing, radius, and dialog helpers reduce one-off layout decisions across feature screens.

## Backend architecture

The Express application wires independent route groups for:

- authentication and profiles
- courses and enrollment
- notes and quizzes
- dashboard aggregation
- AI conversations and artifacts
- community posts and comments
- meetings and participants
- calendar events
- notifications
- gamification and analytics
- study resources

The API uses a shared response envelope, asynchronous route wrappers, request validation helpers, authentication middleware, and centralized not-found/error handling.

## Authentication layer

Email/password users are stored with bcrypt password hashes. Successful authentication produces a signed JWT containing the user identifier and an expiration period.

Protected endpoints require a bearer token. The middleware verifies the token, reloads the user from PostgreSQL, and attaches the reduced user record to the request.

Email verification and password recovery use a separate `AuthCode` persistence model with:

- purpose type
- HMAC-hashed code
- expiration timestamp
- consumption timestamp
- failed-attempt count

Google Sign-In uses a provider ID token. The backend verifies the token through Google's token-information endpoint, checks the configured audience, requires a provider subject, and requires a verified email before linking or creating the local account.

## Email delivery layer

One adapter supports multiple environments:

- console preview for local development
- Gmail SMTP
- Gmail API
- Resend

The production guidance in the private project uses host-managed environment variables and recommends the Gmail API where hosted SMTP connectivity is unreliable. Google Sign-In and Gmail delivery remain separate integrations.

## AI layer

The AI service builds a system prompt from:

- selected course metadata
- topic-matched accessible notes
- topic-matched resources
- accessible quizzes
- bounded recent conversation history
- the current interaction mode

Structured artifacts are accepted only when they parse into supported note, quiz, or exam shapes. The service does not claim persistence; saving is performed by the application after user confirmation.

## Data layer

Prisma maps the relational domain to PostgreSQL. Controllers and modules query through the shared Prisma client. Transactions are used where several account-lifecycle records must change together, such as invalidating old codes and creating a fresh one.

The project currently uses `prisma db push` as its schema synchronization command. A versioned migration history was not verified, so the showcase does not claim migration-driven release management.

## State flow example

```mermaid
sequenceDiagram
    actor Student
    participant UI as Flutter form
    participant Client as API client
    participant API as Express route
    participant Guard as JWT middleware
    participant Module as Domain controller
    participant DB as Prisma/PostgreSQL

    Student->>UI: Submit action
    UI->>Client: Validated request body
    Client->>API: JSON + bearer token
    API->>Guard: Verify session
    Guard->>DB: Reload user
    DB-->>Guard: User or missing record
    Guard->>Module: Authenticated request
    Module->>DB: Validate access and persist
    DB-->>Module: Result
    Module-->>Client: Normalized response
    Client-->>UI: Success or typed error state
```

## Deployment topology

```mermaid
flowchart LR
    BROWSER[Browser]
    FRONTEND[Flutter web static deployment]
    API[Node and Express service]
    DATABASE[(Hosted PostgreSQL)]
    PROVIDERS[Google, Gmail, and Anthropic services]

    BROWSER --> FRONTEND
    FRONTEND --> API
    API --> DATABASE
    API --> PROVIDERS
```

The API base URL is supplied during the Flutter web build. Backend credentials and provider configuration are supplied as hosting environment variables and are not committed to the showcase.

## Architectural boundaries

- The browser is not the authority for ownership or enrollment decisions.
- The API is the boundary for validation, authentication, and persistence.
- PostgreSQL is the authoritative store for account and academic records.
- Local preferences are not presented as server-synchronized unless verified.
- External AI output is not persisted as course content without an explicit user action.
- This repository documents the architecture without publishing the complete implementation.
