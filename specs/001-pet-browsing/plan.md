# Implementation Plan: Pet Browsing

**Branch**: `001-pet-browsing` | **Date**: 2026-05-05 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `specs/001-pet-browsing/spec.md`

## Summary

Pet browsing is a read-only catalog view that allows users to discover available animals without purchasing. The feature includes paginated listings, filtering by species/age/availability, search by keywords, and a detailed read-only view for each listing with compliance notices for regulated species. This MVP enables the store's core discovery experience, building on a shared backend API and React-based frontend.

## Technical Context

**Language/Version**: Java 21 (Spring Boot 3.x LTS), PostgreSQL 15+  
**Primary Dependencies**: Spring Boot (Web, Data JPA), React 18+, Tailwind CSS, Material UI (MUI)  
**Storage**: PostgreSQL with Flyway migrations  
**Testing**: JUnit 5, Mockito (backend); Jest, React Testing Library (frontend)  
**Target Platform**: Render free-tier (managed Postgres + web services)  
**Project Type**: Full-stack web application (backend API + React SPA)  
**Performance Goals**: 95% of catalog pages load within 3 seconds (P99); search/filter response <500ms  
**Constraints**: Render free-tier instance sizing; Docker-based local dev and CI; no purchase endpoints exposed  
**Scale/Scope**: MVP for initial launch; 100–10k pet listings; 1000+ concurrent browsing users

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

Constitution reference: see `.specify/memory/constitution.md` for mandatory gates (animal-sale compliance, API versioning, migration rules, and Render free-tier constraints).

**Constitution Compliance:**
- ✅ **User-Centered Commerce**: Feature is read-only; no purchase/checkout flows exposed. Regulated listings flagged with compliance notice (addresses animal welfare).
- ✅ **API-First Backend**: All catalog, search, and listing queries via Spring Boot REST API; responses versioned (v1/pets, v1/petlistings).
- ✅ **Test-First & CI**: Unit tests for models/services, integration tests for API endpoints, contract tests for frontend-backend interaction.
- ✅ **Safety & Compliance**: Regulated flag enforced; compliance notice displayed in UI; no purchase flows enable safe browsing.
- ✅ **Simplicity & Cost**: Simple read-only queries; pagination reduces memory; suitable for Render free-tier single instance.

No constitution violations identified for this feature.

## Project Structure

### Documentation (this feature)

```text
specs/001-pet-browsing/
├── plan.md              # This file
├── spec.md              # Feature specification
├── research.md          # Phase 0 research (TBD)
├── data-model.md        # Phase 1 data model (TBD)
├── quickstart.md        # Phase 1 quickstart (TBD)
├── contracts/           # Phase 1 API contracts (TBD)
│   ├── list-pets.contract.json
│   ├── search-pets.contract.json
│   └── get-pet-detail.contract.json
└── checklists/          # Quality checklists
    └── requirements.md  # Specification QA
```

### Source Code (repository root) — Web Application Layout

```text
backend/
├── src/main/java/com/capulong/petstore/
│   ├── common/
│   │   ├── models/
│   │   │   ├── PetListing.java      # JPA entity
│   │   │   ├── Seller.java          # JPA entity
│   │   │   └── Species.java         # Enum: DOG, CAT, BIRD, SALAMANDER, AMPHIBIAN, FISH
│   │   └── repository/
│   │       ├── PetListingRepository.java  # Spring Data JPA
│   │       └── SellerRepository.java
│   ├── browsing/
│   │   ├── controller/
│   │   │   └── PetBrowsingController.java  # REST endpoints: GET /v1/capulong/pets, /v1/capulong/pets/search, /v1/capulong/pets/{id}
│   │   ├── service/
│   │   │   ├── PetCatalogService.java     # Business logic: search, filter, pagination
│   │   │   └── ComplianceService.java     # Regulated listing checks
│   │   └── dto/
│   │       ├── PetListingDto.java
│   │       ├── SearchRequest.java
│   │       └── ComplianceNotice.java
│   └── PetStoreApplication.java     # Spring Boot entry point
├── src/main/resources/
│   ├── application.properties        # DB, logging config
│   └── db/migration/                 # Flyway migrations
│       ├── V1__Create_pet_tables.sql
│       └── V2__Add_compliance_flags.sql
└── src/test/java/com/capulong/petstore/
    ├── browsing/
    │   ├── controller/
    │   │   └── PetBrowsingControllerTest.java
    │   ├── service/
    │   │   ├── PetCatalogServiceTest.java
    │   │   └── ComplianceServiceTest.java
    │   └── integration/
    │       └── PetBrowsingE2ETest.java
    └── common/
        └── repository/
            └── PetListingRepositoryTest.java

frontend/
├── src/
│   ├── components/
│   │   ├── PetCatalog.jsx           # Main catalog view (paginated grid)
│   │   ├── PetListingCard.jsx       # Individual listing card
│   │   ├── PetDetailView.jsx        # Detail modal/page
│   │   ├── SearchBar.jsx            # Search + filter UI
│   │   ├── SpeciesFilter.jsx        # Species multi-select
│   │   ├── AgeRangeFilter.jsx       # Age range slider/select
│   │   └── ComplianceNotice.jsx     # Regulated listing notice
│   ├── pages/
│   │   ├── BrowsePage.jsx           # Route: /browse or /pets
│   │   └── PetDetailPage.jsx        # Route: /pets/:id
│   ├── services/
│   │   └── petApi.js                # API client (axios/fetch): listPets, searchPets, getPetDetail
│   ├── hooks/
│   │   ├── usePetCatalog.js         # Custom hook for pagination & filters
│   │   └── usePetSearch.js          # Custom hook for search
│   ├── styles/
│   │   ├── Catalog.module.css       # Tailwind modules
│   │   └── DetailView.module.css
│   └── App.jsx
└── src/test/
    ├── components/
    │   ├── PetCatalog.test.jsx
    │   ├── SearchBar.test.jsx
    │   └── ComplianceNotice.test.jsx
    └── services/
        └── petApi.test.js

docker-compose.yml                      # Local dev: backend, frontend, postgres
Dockerfile (backend)                    # Multi-stage Spring Boot build
Dockerfile.frontend (optional)          # React dev server
.github/workflows/ci.yml                # GitHub Actions: test + build
```

**Structure Decision**: 
- **Backend**: Spring Boot web service with JPA models, repositories, services, REST controllers.
- **Frontend**: React SPA with component-driven architecture, hooks for state management.
- **Database**: PostgreSQL with Flyway migrations for schema versioning.
- **Deployment**: Docker containers on Render free-tier; managed Postgres for the database.

## Complexity Tracking

No constitution violations or exceptional complexity. This feature is a straightforward read-only catalog with standard pagination and filtering, suitable for initial MVP on Render free-tier.

| Item | Status |
|------|--------|
| Purchase/checkout flows excluded | ✅ Scoped out (browsing-only) |
| Regulated listings compliance | ✅ Addressed via flag + notice (no special logic needed for MVP) |
| Performance (3s page load) | ✅ Simple queries + pagination achievable on free-tier instance |
| Auth for browsing | ✅ Optional; not required (public read-only) |

