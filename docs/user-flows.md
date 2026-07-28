# User flows

## Registration and email verification

```mermaid
flowchart TD
    START[Open registration] --> FORM[Enter identity, password, and profile fields]
    FORM --> CLIENT[Client validation and API request]
    CLIENT --> SERVER[Server validation]
    SERVER --> EXISTS{Email exists?}
    EXISTS -->|Verified| CONFLICT[Return conflict]
    EXISTS -->|Unverified| RESEND[Send a fresh verification code]
    EXISTS -->|No| HASH[Hash password]
    HASH --> CREATE[Create user and profile]
    CREATE --> AUTHCODE[Store hashed expiring code]
    AUTHCODE --> EMAIL[Deliver account email]
    EMAIL --> VERIFYFORM[Enter verification code]
    VERIFYFORM --> CHECK{Valid, unexpired, unused, within attempt limit?}
    CHECK -->|No| ERROR[Show structured failure]
    CHECK -->|Yes| VERIFIED[Mark email verified and consume code]
    VERIFIED --> LOGIN[Continue to sign-in]
```

The code itself is not stored in plaintext. A hash, purpose, expiration time, consumption state, and attempt count are persisted.

## Email/password login

```mermaid
flowchart TD
    FORM[Email and password] --> LOOKUP[Find user by normalized email]
    LOOKUP --> EXISTS{User exists?}
    EXISTS -->|No| DENY[Return generic credential failure]
    EXISTS -->|Yes| VERIFY[Compare bcrypt hash]
    VERIFY --> MATCH{Password matches?}
    MATCH -->|No| DENY
    MATCH -->|Yes, email unverified| NEEDVERIFY[Require verification]
    MATCH -->|Yes, verified| TOKEN[Issue expiring JWT]
    TOKEN --> APP[Enter account setup or dashboard]
```

## Google Sign-In

```mermaid
flowchart TD
    POPUP[Google authorization popup] --> IDTOKEN[Frontend receives ID token]
    IDTOKEN --> API[Send token to backend]
    API --> VERIFY[Verify provider claims]
    VERIFY --> AUD{Configured audience matches?}
    AUD -->|No| DENY[Reject sign-in]
    AUD -->|Yes| EMAIL{Verified email present?}
    EMAIL -->|No| DENY
    EMAIL -->|Yes| PROVIDER{Provider link exists?}
    PROVIDER -->|Yes| TOKEN[Issue local JWT]
    PROVIDER -->|No| LOCAL{Local email exists?}
    LOCAL -->|Yes| LINK[Link provider and verify email]
    LOCAL -->|No| CREATE[Create local account and profile]
    LINK --> TOKEN
    CREATE --> WELCOME[Attempt welcome email]
    WELCOME --> TOKEN
```

The application verifies Google identity and separately supports Gmail API email delivery. The two flows are not interchangeable.

## Forgot and reset password

```mermaid
flowchart TD
    FORGOT[Submit email] --> GENERIC[Return non-enumerating response]
    GENERIC --> EXISTS{Account exists?}
    EXISTS -->|No| END[No account details disclosed]
    EXISTS -->|Yes| CODE[Invalidate old reset codes and create a new one]
    CODE --> EMAIL[Send recovery email]
    EMAIL --> RESET[Submit email, code, and new password]
    RESET --> VALID{Code valid and within attempt limit?}
    VALID -->|No| FAIL[Return failure]
    VALID -->|Yes| HASH[Hash new password]
    HASH --> UPDATE[Update password and password-changed timestamp]
    UPDATE --> CONSUME[Consume reset code]
    CONSUME --> SIGNIN[Return to sign-in]
```

## Protected route entry

```mermaid
flowchart LR
    ROUTE[Requested application route] --> PUBLIC{Public route?}
    PUBLIC -->|Yes| PAGE[Render page]
    PUBLIC -->|No| SESSION{Local authenticated state?}
    SESSION -->|No| LOGIN[Redirect to sign-in]
    SESSION -->|Yes| REQUEST[Call protected API]
    REQUEST --> JWT{Backend verifies bearer token and user?}
    JWT -->|No| CLEAR[Clear local session and redirect]
    JWT -->|Yes| DATA[Return authorized data]
```

## Main academic journey

```mermaid
flowchart TD
    DASH[Dashboard] --> COURSES[Browse and enroll in courses]
    COURSES --> HUB[Open course hub]
    HUB --> MATERIALS[Study resources]
    HUB --> NOTES[Personal and accessible notes]
    HUB --> COMMUNITY[Posts and comments]
    HUB --> MEETINGS[Meetings and participation]
    HUB --> CALENDAR[Calendar events]
    HUB --> PROGRESS[Sessions and course progress]
    HUB --> AI[Course-aware AI]
    AI --> ARTIFACT{Structured artifact created?}
    ARTIFACT -->|No| CHAT[Continue conversation]
    ARTIFACT -->|Yes| CONFIRM[User explicitly chooses whether to save or attach]
    CONFIRM --> HUB
```

## Profile and preferences

The authenticated student can open the profile and settings area to:

- edit academic profile details
- switch Arabic and English
- select system, light, or dark appearance
- choose text-size level
- enable a high-contrast visual variant
- change number and calendar preferences
- request a password-change code
- log out

Preferences backed only by local storage are documented as local preferences rather than server-enforced account policies.
