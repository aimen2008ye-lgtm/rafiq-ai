# Rafiq AI project foundation

Rafiq AI is being developed as an Arabic learning companion for Yemeni students. This first stage is a small mobile-first web foundation, not the complete learning platform.

## Recommended stack

- **React + TypeScript + Vite** for a straightforward, fast-to-edit web app.
- **Tailwind CSS** for responsive styling.
- **Wouter** for page routing and **TanStack Query** for server data when APIs are added.
- **pnpm workspaces** to keep the app alongside the shared API and libraries.
- **Responsive web first:** develop and check the interface in Android Chrome. Use Expo later only if native device features or a store-ready Android app become necessary.

For later server-backed features, this project already has an Express API, PostgreSQL, and Drizzle ORM available. Add them only when real learning workflows need persistent data. Any administrator-only area must use server-enforced authorization; hiding a link in the browser is not access control.

## Project map

```text
artifacts/rafiq-ai/
  public/                 Static public files
  src/
    App.tsx               App shell and routes
    main.tsx              Frontend entry point
    index.css             Theme and global styles
    components/           Reusable interface components
      ui/                 Shared UI primitives
    hooks/                Reusable React hooks
    lib/                  Small frontend utilities
    pages/                Route-level screens
  package.json            App scripts and dependencies
  vite.config.ts          Vite and preview configuration
  tsconfig.json           TypeScript configuration
```

## Run and check

- Start the web app: `pnpm --filter @workspace/rafiq-ai run dev`
- Check its TypeScript: `pnpm --filter @workspace/rafiq-ai run typecheck`
- The starter UI is intended to be previewed in a desktop browser and at an Android-sized viewport.
