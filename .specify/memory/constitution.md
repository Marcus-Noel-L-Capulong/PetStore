# Sync Impact Report
<!--
Version change: UNKNOWN -> 1.0.0
Modified principles: (added) User-Centered Commerce; API-First Backend; Test-First CI; Safety & Compliance; Simplicity & Observability
Added sections: Technology & Deployment Constraints; Development Workflow
Removed sections: none
Templates requiring updates: .specify/templates/plan-template.md (⚠ pending), .specify/templates/spec-template.md (⚠ pending), .specify/templates/tasks-template.md (⚠ pending), .specify/templates/checklist-template.md (⚠ pending)
Follow-up TODOs: TODO(RATIFICATION_DATE): confirm official ratification date if different
-->

# PetStore Constitution

## Core Principles

### I. User-Centered Commerce (NON-NEGOTIABLE)
All product and feature decisions MUST prioritize animal welfare, legal compliance, and user safety. User journeys are the primary unit of delivery: every story MUST be independently testable, minimally viable, and deliver value on its own.

### II. API-First Backend
All server-side functionality MUST be exposed via well-defined HTTP/JSON APIs (Spring Boot controllers). API contracts MUST be documented, versioned, and covered by contract tests. Data persistence uses PostgreSQL with explicit migration scripts.

### III. Test-First & Continuous Integration
Tests are required before implementation: unit tests, integration tests, and DB migration tests. CI pipelines MUST run tests, static analysis, and a lightweight integration suite (can run on Render or GitHub Actions) for every PR.

### IV. Safety, Compliance & Responsible Selling
The project MUST enforce seller verification, age and regional restrictions, and humane-handling policies. The system MUST NOT facilitate illegal trade or unsafe shipping practices. Business rules addressing live-animal sale compliance are mandatory and enforced via checks and human review where required.

### V. Simplicity, Observability & Cost-Conscious Design
- Keep the architecture simple and cloud-cost-aware to run on Render's free-tier where possible.
- Provide structured logging, health endpoints, and basic metrics (request counts, error rates). Use sensible defaults for retries, timeouts, and paginated APIs.

## Technology & Deployment Constraints
- Backend: Java Spring Boot (latest stable LTS) packaged as Docker images.
- Database: PostgreSQL (use managed Render Postgres or Docker Compose for local dev).
- Frontend: React with Tailwind CSS and Material UI (MUI) components.
- Local dev and CI: Docker Compose for full-stack integration; use Flyway or Liquibase for DB migrations.
- Deployment target: Render free-tier (web services + managed Postgres). Design must respect free-tier limits: small instance sizing, careful background jobs, and limited scheduled tasks.

## Development Workflow
- Branching: feature branches for work (prefix `feat/`), PRs for merging to `main`.
- Code review: at least one approving review, passing CI, and migration plan for schema changes.
- Secrets: store in Render environment variables; never commit secrets to repo.
- Migrations: All schema changes MUST be expressed as migration scripts and reviewed. Backwards-compatible migrations are required when possible; if breaking, document and version the API appropriately.
- Local run: Provide `docker-compose.yml` to run backend, frontend, and a dev Postgres instance.

## Governance
- Amendments: Changes to this constitution MUST be proposed in a PR referencing the reason and migration steps. Minor wording/typo fixes are PATCH bumps; new principles or material scope changes are MINOR; breaking governance changes are MAJOR.
- Versioning: Follow semantic versioning for constitution updates (MAJOR.MINOR.PATCH).
- Compliance: Any feature enabling live-animal sales MUST include documented compliance checks and a human approval step before going live.

**Version**: 1.0.0 | **Ratified**: 2026-05-05 | **Last Amended**: 2026-05-05
<!-- Example: Version: 2.1.1 | Ratified: 2025-06-13 | Last Amended: 2025-07-16 -->
