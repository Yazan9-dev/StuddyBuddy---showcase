# Authentication and security

## Positioning

This document describes verified implementation controls and current boundaries. It is not a penetration-test report, formal security certification, or claim that the system is completely secure.

## Authentication mechanisms

### Email and password

- Email addresses are normalized before lookup.
- Passwords are hashed with bcrypt before persistence.
- Successful verified login returns a signed JSON Web Token.
- Protected API requests send the token through the `Authorization: Bearer` header.
- The authentication middleware verifies the signature and expiration, reloads the user, and rejects missing users.

### Google Sign-In

The backend receives a Google ID token and verifies it through Google's token-information service. It checks:

- the token audience against configured client IDs
- the provider subject identifier
- the account email
- the provider's verified-email claim

The provider identity is stored separately and linked to a local user. Existing local accounts can be linked by verified email.

### Transactional email

Email delivery is abstracted behind one service with console, SMTP, Gmail API, and Resend adapters. The deployed project uses host-managed environment configuration; secrets are not required in frontend code.

Google Sign-In authenticates a user. Gmail API delivery sends application email. They are separate systems.

## Verification-code lifecycle

Both email verification and password recovery use an account-code record containing:

- normalized email
- purpose type
- HMAC-SHA-256 code hash
- expiration timestamp
- consumption timestamp
- failed-attempt count

Codes are generated as six random digits using a cryptographic random-number generator. The default lifetime is ten minutes and configuration is bounded to a minimum and maximum range.

When a fresh code is requested, older unused codes of the same type are consumed before the new record is created. Comparison uses a timing-safe equality function.

The controller limits failed attempts and prevents expired or consumed codes from completing the flow.

## Password recovery

The forgot-password endpoint returns a generic response so that a caller is not directly told whether an email is registered.

When the account exists:

1. a fresh password-reset code is created
2. the code is delivered through the configured email provider
3. the user submits the code and a new password
4. the backend validates the code lifecycle
5. the new password is hashed
6. `passwordChangedAt` is updated
7. the code is consumed

## Route and record protection

### Frontend

The central router redirects unauthenticated navigation away from protected screens. The API client also responds to an authenticated `401` by clearing local session state and returning the user to sign-in.

### Backend

Backend middleware independently verifies bearer tokens. Individual modules apply ownership, enrollment, visibility, participation, or role checks depending on the resource.

Examples verified in the private implementation include:

- enrolled-course requirements for course-scoped contributions
- author-only note and community-content mutations
- unique save and vote relationships
- meeting creator control and participant-limit checks
- resource visibility based on public state or course enrollment
- creator or administrative checks for resource mutation

Client-side guards are not treated as the authorization boundary.

## Validation and error handling

Shared validation helpers cover:

- required and optional strings with maximum lengths
- normalized email format
- integer ranges
- valid and future dates
- end-after-start ordering
- HTTP/HTTPS URLs
- allowed meeting-provider hosts
- allowed enum values

The API centralizes not-found responses, recognized Prisma conflicts, missing-record errors, and general failures into a consistent response format.

## Secret management

The private project's environment template uses placeholders and instructs that production values be stored in hosting environment configuration. This showcase intentionally excludes:

- database connection strings
- JWT secrets
- OAuth credentials
- Gmail refresh and access tokens
- provider API keys
- production account data
- test credentials
- private source locations

## Current boundaries and improvement priorities

The following limitations were observed and are stated explicitly:

### Browser-backed JWT storage

The Flutter web session is persisted through `shared_preferences`, which maps to browser-accessible storage rather than an HttpOnly cookie. A future security-hardening pass could move web authentication to secure, same-site cookies with a corresponding CSRF design.

### Permissive CORS

The Express application currently enables CORS without a repository-verified production allowlist. Production origins should be explicitly restricted.

### No verified rate limiter

A rate-limiting middleware was not found. Authentication, resend, recovery, and AI endpoints would benefit from IP- and account-aware throttling.

### Token revocation after password change

The user model stores `passwordChangedAt`, but the verified JWT middleware does not compare token issue time against that field. Existing tokens therefore are not shown to be revoked immediately after a password change.

### Google nonce verification

The browser flow uses state handling, and the backend verifies audience and verified email. A backend nonce comparison was not verified.

### Security headers and audit status

A dedicated security-header middleware and formal security audit were not verified. The project should not be described as formally audited or production-hardened without additional work.

## Publication safety

The code samples in this showcase are shortened and adapted. They demonstrate design patterns without publishing complete authentication modules, endpoints, production configuration, or sensitive operational detail.
