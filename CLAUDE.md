# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project overview

This is an SAP CAP (Cloud Application Programming Model) project, scaffolded but not yet built out — `app/`, `db/`, and `srv/` are currently empty. CAP projects follow a convention-driven layout:

- `db/` — domain models and persistence data (CDS data models, e.g. `db/schema.cds`, plus CSV seed data)
- `srv/` — service definitions and custom service implementation code (`.cds` service exposition files and their `.js` handlers)
- `app/` — UI frontend(s)

CAP auto-wires these layers by convention: a CDS entity defined in `db/schema.cds` and exposed via a service in `srv/*.cds` automatically gets a REST/OData API with no manual routing code required. Custom logic is added by creating a `.js` file next to a `.cds` service file with the same base name (e.g. `srv/cat-service.cds` + `srv/cat-service.js`) to hook into CAP's event handlers (`before`/`on`/`after`).

Dev database is SQLite (`@cap-js/sqlite`, dev dependency only); no production DB is configured yet.

## Commands

- `npm start` — runs `cds-serve` (production-style start)
- `cds watch` — primary dev workflow: starts the server and auto-restarts on file changes (VS Code default build task, or run directly in a terminal)
- `cds serve --with-mocks --in-memory?` — serve with mocked external services and an in-memory DB (VS Code launch config and secondary task)

There are no test or lint scripts defined in `package.json` yet. ESLint is configured via `eslint.config.mjs` using `@sap/cds/eslint.config.mjs` recommended rules — run with `npx eslint .`.

## Notes

- No git repository has been initialized yet.
- Recommended VS Code extensions (`.vscode/extensions.json`): SAP CDS language support, ESLint, rainbow-csv, sqlite-viewer, REST client — useful context if inspecting `.cds` files, CSV seed data, or writing `.http` request files.
