# Testing and quality

## Verified repository mechanisms

### Static analysis and linting

The Flutter project includes `flutter_lints`. The frontend package also includes Flutter's test SDK dependency, although the presence of that dependency alone is not treated as evidence of a comprehensive test suite.

### Email-service verification

The backend package exposes an `auth:test-email` script. This provides a focused way to validate the selected email provider configuration without completing the entire registration flow.

### Request validation

Backend validation helpers cover required values, length limits, email normalization, numeric ranges, dates, future-time rules, URL parsing, allowed meeting providers, and enums.

### Database constraints

Prisma defines unique constraints for important invariants such as:

- user email
- course code
- user-course enrollment
- saved-note relationship
- note vote
- meeting participation
- user-course progress
- user-badge award

### Transactional operations

Account-code refresh and related account-lifecycle mutations use Prisma transactions where multiple records must remain consistent.

### Error handling

The API centralizes:

- unknown routes
- unique-constraint conflicts
- missing records
- controller and service failures

The frontend centralizes HTTP decoding, typed API exceptions, and authenticated `401` session cleanup.

### Product states

The interface contains reusable loading, empty, error, and retry patterns. Route parsing also handles invalid identifiers rather than assuming every deep link is valid.

## Automated testing status

A comprehensive automated unit, integration, browser, or end-to-end suite was not verified. No test-coverage percentage is claimed.

A CI workflow was not verified. The repository should therefore not be presented as continuously tested by GitHub Actions or an equivalent service.

## Manual validation

Testing and debugging were part of the owner's end-to-end graduation-project delivery. This showcase does not convert that fact into an unsupported automated-coverage claim.

A practical manual regression set for the deployed product should include:

1. registration and real email delivery
2. expired, incorrect, reused, and resent verification codes
3. verified and unverified email login
4. Google Sign-In for new and existing email accounts
5. forgot-password and reset-password
6. session expiry and unauthorized API responses
7. profile completion and editing
8. course enrollment and course-hub access
9. note ownership, visibility, save, and vote states
10. resources, community, meetings, calendar, and notifications
11. AI context switching and explicit artifact attachment
12. Arabic/English direction switching
13. theme, contrast, and text-size persistence
14. mobile, tablet, and desktop navigation
15. production frontend-to-API connectivity

## Recommended next quality investments

- backend unit tests for auth-code and authorization rules
- API integration tests against a disposable PostgreSQL database
- Flutter widget tests for account and navigation states
- browser-level tests for full account lifecycle
- automated accessibility checks
- Markdown and Mermaid validation for this showcase
- CI with lint, test, build, and secret-scanning steps
