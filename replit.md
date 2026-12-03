# Rafiq AI – رفيق AI للطالب اليمني

A mobile-first Arabic learning companion for Yemeni students. The current stage establishes the frontend foundation; learning tools, AI, sign-in, and admin controls will be added in later steps.

## Run & Operate

- `pnpm --filter @workspace/api-server run dev` — run the API server (port 5000)
- `pnpm run typecheck` — full typecheck across all packages
- `pnpm run build` — typecheck + build all packages
- `pnpm --filter @workspace/api-spec run codegen` — regenerate API hooks and Zod schemas from the OpenAPI spec
- `pnpm --filter @workspace/db run push` — push DB schema changes (dev only)
- `pnpm --filter @workspace/rafiq-ai run dev` — run the student-facing web app
- `DATABASE_URL` is needed only when running database-backed features or the API.

## Stack

- pnpm workspaces, Node.js 24, TypeScript 5.9
- Frontend: React, TypeScript, Vite, and Tailwind CSS
- Frontend routing: Wouter; server-state tools: TanStack Query
- API: Express 5
- DB: PostgreSQL + Drizzle ORM
- Validation: Zod (`zod/v4`), `drizzle-zod`
- API codegen: Orval (from OpenAPI spec)
- Build: esbuild (CJS bundle)

## Where things live

- `artifacts/rafiq-ai/` — student-facing React web app
- `artifacts/rafiq-ai/src/App.tsx` — app routes and shell
- `artifacts/rafiq-ai/src/pages/` — route-level pages
- `artifacts/rafiq-ai/src/components/` — shared UI components
- `artifacts/rafiq-ai/src/index.css` — app theme and global styles
- `artifacts/api-server/` — shared Express API
- `lib/api-spec/openapi.yaml` — API contract source of truth
- `lib/db/src/schema/` — PostgreSQL/Drizzle schema

## Architecture decisions

- Start with a responsive web app so the interface can be developed and tested in Android Chrome without native-app setup.
- Defer the API, database, AI integration, and authentication until their first real user workflows are defined.
- Any future administrator-only access must be enforced by the server, not only hidden in the interface.

## Product

The planned product is an AI-powered learning companion for Yemeni students with Arabic right-to-left support and an administrator-only dashboard. Only the starter interface is in scope at this stage.

## User preferences

- The product should support Arabic and right-to-left layout.
- Keep a clean, modern blue-and-white visual identity.
- Make the student interface comfortable on Android-sized screens.

## Gotchas

_Populate as you build — sharp edges, "always run X before Y" rules._

## Pointers

- See the `pnpm-workspace` skill for workspace structure, TypeScript setup, and package details
