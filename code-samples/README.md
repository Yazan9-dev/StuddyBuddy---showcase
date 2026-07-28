# Selected code samples

These samples are small, sanitized, and adapted from verified implementation patterns in the private StudyBuddy application.

They are not a runnable copy of the project.

## 1. Responsive application shell

**Path:** [`frontend/responsive-shell.dart`](frontend/responsive-shell.dart)

Demonstrates:

- centralized mobile, tablet, and desktop breakpoints
- distinct navigation structures by device class
- direction-aware Flutter layout
- bounded content width and shared spacing

Intentionally omitted:

- product styling
- full navigation components
- authentication and user data
- proprietary feature screens

## 2. Verification-code lifecycle

**Path:** [`backend/auth-code-lifecycle.js`](backend/auth-code-lifecycle.js)

Demonstrates:

- cryptographic numeric-code generation
- HMAC storage instead of plaintext
- bounded expiration
- consumption and failed-attempt state
- transactional replacement of older codes
- timing-safe comparison

Intentionally omitted:

- complete routes and controllers
- response wording
- environment names and values
- email templates
- production endpoints
- account identifiers

## 3. Relational domain excerpt

**Path:** [`data/domain-model.prisma`](data/domain-model.prisma)

Demonstrates:

- account and academic relationships
- enrollment and note ownership
- verification-code persistence
- uniqueness constraints
- cascade behavior

Intentionally omitted:

- the complete schema
- AI, collaboration, analytics, and gamification internals
- indexes not needed for the example
- seed data
- production migration history

## Publication note

The samples are provided for professional evaluation only. See the repository [LICENSE](../LICENSE).
