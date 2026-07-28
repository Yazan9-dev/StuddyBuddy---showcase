# Product overview

## Product statement

StudyBuddy is a bilingual academic workspace for university students. It combines course organization, personal and shared study content, planning, collaboration, progress tracking, and course-aware AI assistance in one connected experience.

It was independently designed and developed by Alyazan Talal Aljohani as a solo full-stack graduation project.

## Problem

A student's workflow is usually spread across unrelated tools:

- course pages hold formal material
- personal notes live elsewhere
- shared resources arrive through messaging applications
- meetings and deadlines sit in separate calendars
- progress is difficult to understand across courses
- generic AI assistants do not automatically preserve the student's selected course context

The product problem is therefore not a lack of isolated features. It is a lack of continuity between them.

## Intended users

The primary user is a university student who needs to:

- organize active courses
- collect and revisit notes and resources
- coordinate with classmates
- plan meetings and calendar events
- understand study activity and progress
- ask for AI help without repeatedly rebuilding course context
- use the product in Arabic or English and across different screen sizes

## Product principles

### Course context first

A selected course becomes the organizing boundary for materials, notes, discussions, meetings, events, progress, quizzes, and AI interactions.

### Account trust before workspace access

Registration and recovery are treated as complete product flows with verification, delivery, expiration, validation, and failure states.

### One system, multiple study modes

Individual organization, peer collaboration, planning, progress review, and AI assistance coexist without being flattened into one generic dashboard.

### Preferences belong to the product architecture

Language, direction, theme, text size, contrast, number presentation, and calendar preferences are application-level state rather than one-off styling switches.

### AI output is not authoritative by default

The assistant can prepare structured study artifacts, but the user chooses whether to attach or save them.

## Information architecture

```mermaid
flowchart TD
    ENTRY[Landing and account access]
    PROFILE[Account type and academic profile]
    DASH[Dashboard]
    COURSES[Courses]
    HUB[Course hub]
    NOTES[Notes]
    RES[Resources and past exams]
    COMMUNITY[Community]
    MEETINGS[Meetings]
    CALENDAR[Calendar]
    AI[AI assistant]
    PROGRESS[Progress and achievements]
    SETTINGS[Profile and settings]

    ENTRY --> PROFILE
    PROFILE --> DASH
    DASH --> COURSES
    COURSES --> HUB
    HUB --> NOTES
    HUB --> RES
    HUB --> COMMUNITY
    HUB --> MEETINGS
    HUB --> CALENDAR
    HUB --> AI
    HUB --> PROGRESS
    DASH --> SETTINGS
```

## Main modules

### Account and profile

Registration, verification, sign-in, Google authentication, account type, academic profile completion, password recovery, password change, logout, and personal settings.

### Dashboard

A consolidated entry point for enrolled courses, recent activity, study progress, upcoming work, and shortcuts into the main product systems.

### Courses and course hubs

Course discovery and enrollment lead into a course-specific hub. The hub keeps related academic and collaborative functions under one context.

### Notes and resources

Users can create notes for enrolled courses, manage visibility, view accessible notes, save useful notes, and vote. Study resources support typed academic content such as summaries and past exams, with public or enrollment-scoped access.

### Collaboration and planning

Course posts and comments, meetings with participation limits, calendar events, and notifications support coordination without leaving the academic workspace.

### AI study assistance

The assistant receives the active course context and accessible notes, resources, and quizzes. Supported modes include explanation, summarization, quiz generation, practice exams, and general study conversation.

### Progress and motivation

Study sessions, course progress, points, streaks, badges, and achievements provide a persistent view of activity.

## Main user journey

1. The student opens StudyBuddy and chooses email registration, email login, or Google Sign-In.
2. Email registration sends a real verification code before account completion.
3. The student selects an account type and completes the academic profile.
4. The dashboard presents the current academic workspace.
5. The student enrolls in a course and enters its course hub.
6. Notes, resources, discussions, meetings, calendar events, and progress remain tied to that course where appropriate.
7. The AI assistant can use the selected course and accessible material as context.
8. The student reviews progress, notifications, and preferences across devices and languages.

## Scope boundaries

Some route-backed presentation pages exist as static or placeholder experiences. They are not described as fully implemented product systems in this showcase.

Likewise, local preference toggles are described as local preferences unless a server-backed behavior was verified. The showcase avoids converting a visible control into an unsupported backend claim.
