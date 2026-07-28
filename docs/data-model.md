# Data model

## Storage technology

StudyBuddy uses PostgreSQL as the persistent relational database and Prisma as the ORM.

The private application schema contains account, academic, collaboration, AI, scheduling, and progress domains. This document presents the verified structure at a high level and does not publish the complete production schema.

## Domain overview

```mermaid
erDiagram
    USER ||--o| PROFILE : has
    USER ||--o{ AUTH_PROVIDER : links
    USER ||--o{ COURSE_ENROLLMENT : enrolls
    COURSE ||--o{ COURSE_ENROLLMENT : contains

    USER ||--o{ NOTE : authors
    COURSE ||--o{ NOTE : organizes
    NOTE ||--o{ SAVED_NOTE : saved_by
    USER ||--o{ SAVED_NOTE : saves
    NOTE ||--o{ NOTE_VOTE : receives
    USER ||--o{ NOTE_VOTE : casts

    USER ||--o{ AI_CONVERSATION : owns
    COURSE o|--o{ AI_CONVERSATION : contextualizes
    AI_CONVERSATION ||--o{ AI_MESSAGE : contains

    USER ||--o{ QUIZ : creates
    COURSE o|--o{ QUIZ : contextualizes
    QUIZ ||--o{ QUIZ_QUESTION : contains

    USER ||--o{ POST : authors
    COURSE ||--o{ POST : contains
    POST ||--o{ COMMENT : contains
    USER ||--o{ COMMENT : authors

    USER ||--o{ MEETING : creates
    COURSE o|--o{ MEETING : contextualizes
    MEETING ||--o{ MEETING_PARTICIPANT : has
    USER ||--o{ MEETING_PARTICIPANT : joins

    USER ||--o{ CALENDAR_EVENT : owns
    COURSE o|--o{ CALENDAR_EVENT : contextualizes

    USER ||--o{ STUDY_SESSION : records
    COURSE o|--o{ STUDY_SESSION : contextualizes
    USER ||--o{ COURSE_PROGRESS : tracks
    COURSE ||--o{ COURSE_PROGRESS : tracks

    USER ||--o{ POINT_TRANSACTION : receives
    USER ||--o| STREAK : maintains
    USER ||--o{ USER_BADGE : earns
    BADGE ||--o{ USER_BADGE : awards

    COURSE ||--o{ STUDY_RESOURCE : contains
    USER ||--o{ STUDY_RESOURCE : creates
```

## Account domain

### User

Stores identity, normalized unique email, password hash, role, email-verification state, password-change time, and timestamps.

### Profile

A one-to-one academic profile stores university, college, department, major, academic year, semester, student type, GPA settings, avatar, and biography fields.

### AuthCode

Stores account-code purpose, HMAC hash, expiration, consumption, attempt count, and creation time. It is intentionally separate from the user row to support multiple account-lifecycle operations.

### AuthProvider

Links a local user to an external provider identity. The verified implementation supports Google.

## Academic domain

### Course and CourseEnrollment

A course has a unique code and bilingual title fields. Enrollment connects a user to a course with a uniqueness constraint preventing duplicate membership.

### Note, SavedNote, and NoteVote

Notes belong to an author and course. Visibility determines broader access. Separate join models record unique saves and votes without duplicating note content.

### StudyResource

Resources belong to a course and creator and can contain text, a URL, descriptive metadata, type, semester, year, and visibility.

### Quiz and QuizQuestion

Quizzes belong to a user and may belong to a course. Questions contain options, a correct answer, and an explanation.

## AI domain

### AiConversation and AiMessage

Conversations belong to a user and may be scoped to a course. Messages store role, text, interaction mode, and optional structured-artifact metadata.

### AiHistory

A separate history model records generated interactions for reporting or legacy product flows.

## Collaboration domain

### Post and Comment

Posts belong to users and courses. Comments belong to users and posts.

### Meeting and MeetingParticipant

Meetings store creator, optional course, schedule, location or provider URL, and optional participant limit. A unique join prevents duplicate participation.

### CalendarEvent and Notification

Events belong to users and may be course-scoped. Notifications carry display type and optional related-record metadata.

## Progress domain

### StudySession

Stores study duration, optional course, timestamps, notes, and edit state.

### CourseProgress

Maintains one progress record per user and course, including accumulated minutes, session count, and progress percentage.

### PointTransaction, Streak, Badge, and UserBadge

These models support event-based points, current and longest streaks, badge definitions, and one award record per user and badge.

## Relationship behavior

The schema uses cascading deletion for tightly owned records such as profiles, enrollments, notes, comments, and participation joins. Some optional course relationships use `SetNull` so that historical AI, quiz, meeting, event, or study-session records can remain even if their course reference is removed.

## Persistence boundaries

- PostgreSQL is the authoritative application store.
- Local preferences are not represented as server-persisted unless a corresponding model or endpoint exists.
- AI output is stored as conversation content or a structured artifact; course attachment is a separate application action.
- External provider credentials and email tokens are environment configuration, not database content published here.

## Schema delivery

The backend exposes Prisma generation and `prisma db push` commands. A versioned migration directory was not verified, so this showcase does not claim migration-history-based deployment.
