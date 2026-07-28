# Deployment

## Verified delivery model

StudyBuddy is delivered as three primary runtime components:

1. Flutter web frontend
2. Node.js and Express API
3. PostgreSQL database

The deployed frontend is available at:

- [StudyBuddy live application](https://studybuddy-web-2zb3.onrender.com/)

The backend service URL is intentionally not published in this showcase.

## Frontend build

The frontend receives the API base URL through a Dart compile-time definition.

A safe production build pattern is:

```bash
flutter pub get
flutter build web --release --dart-define=API_BASE_URL=<backend-base-url>
```

The placeholder is resolved through hosting configuration or a controlled deployment command. No production URL or secret is committed here.

## Backend build and start

The private backend package defines:

```bash
npm install
npx prisma generate
node src/server.js
```

Its package scripts also expose:

- `npm run start`
- `npm run db:generate`
- `npm run db:push`
- `npm run db:seed`
- `npm run auth:test-email`

The API includes a simple health endpoint for deployment checks.

## Database

PostgreSQL is configured through `DATABASE_URL`. Prisma generates the client and synchronizes the schema through `prisma db push`.

A versioned migration history was not verified, so the showcase does not describe the deployment as migration-driven.

## Environment configuration

Production configuration belongs in hosting environment variables. Important categories include:

- PostgreSQL connection
- JWT signing and lifetime
- Google client ID
- email provider selection
- Gmail OAuth values when Gmail API delivery is enabled
- Anthropic API credentials
- service port
- account-code lifetime

No real values are included in this repository.

## Email delivery

The backend supports console preview, SMTP, Gmail API, and Resend adapters. The private environment guidance recommends Gmail API delivery for the hosted environment when SMTP connectivity is unreliable.

## Hosting

The live project is hosted on Render. No Blueprint file was verified in the inspected repository paths, so this document does not claim infrastructure-as-code provisioning.

## Production routing

The browser loads the static Flutter build. The compiled frontend sends API requests to the configured Express service. The API reads and writes PostgreSQL and calls configured Google, Gmail, and Anthropic services.

## Known deployment limitations

- Free or low-cost hosted services may need to wake before the first request completes.
- A repository-backed migration history was not verified.
- CI/CD automation was not verified.
- The current public showcase does not include deployable application code.
- The current live-status recheck may depend on external network availability; the URL is retained from the deployed project record.

## Security boundary

Deployment credentials, provider tokens, database values, logs, and administrative links are intentionally excluded.
