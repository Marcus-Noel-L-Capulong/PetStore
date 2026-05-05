---
description: "Task list for pet browsing feature implementation"
---

# Tasks: Pet Browsing

**Input**: Design documents from `/specs/001-pet-browsing/`
**Prerequisites**: plan.md (required), spec.md (required for user stories), research.md, data-model.md, contracts/

**Tests**: Write tests FIRST, ensure they FAIL before implementation.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2)
- Include exact file paths in descriptions

## Path Conventions

- **Backend**: `backend/src/main/java/com/capulong/petstore/`, `backend/src/test/java/com/capulong/petstore/`
- **Frontend**: `frontend/src/components/`, `frontend/src/services/`, `frontend/src/test/`
- **Database**: `backend/src/main/resources/db/migration/` (Flyway scripts)
- **Docker**: `docker-compose.yml`, `Dockerfile` (backend)

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure

- [ ] T001 Create project structure: `backend/`, `frontend/`, Docker files
- [ ] T002 Initialize Spring Boot project with dependencies (Web, Data JPA, PostgreSQL driver)
- [ ] T003 [P] Initialize React project with Vite/CRA, Tailwind, MUI
- [ ] T004 [P] Configure linting (checkstyle/PMD for Java, ESLint for JS)
- [ ] T005 Create `docker-compose.yml` with backend, frontend, and PostgreSQL services

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core infrastructure that MUST be complete before ANY user story can be implemented

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [ ] T006 Setup Flyway migration framework and create `V1__Create_pet_tables.sql` schema
- [ ] T007 [P] Create JPA entities: `PetListing.java`, `Seller.java`, `Species.java` in `backend/src/main/java/com/capulong/petstore/common/models/`
- [ ] T008 [P] Create Spring Data repositories: `PetListingRepository.java`, `SellerRepository.java` in `backend/src/main/java/com/capulong/petstore/common/repository/`
- [ ] T009 Create base Spring Boot controller class in `backend/src/main/java/com/capulong/petstore/browsing/controller/`
- [ ] T010 Configure Spring Boot application properties (DB connection, logging)
- [ ] T011 [P] Create API DTO classes in `backend/src/main/java/com/capulong/petstore/browsing/dto/`: `PetListingDto.java`, `SearchRequest.java`, `ComplianceNotice.java`
- [ ] T012 [P] Add compliance and human-review workflow for regulated listings (policy docs, verification steps, audit logging) in `backend/src/main/java/com/capulong/petstore/browsing/service/ComplianceService.java`
- [ ] T013 [P] Configure DB migration tool (Flyway) with initial migration scripts in `backend/src/main/resources/db/migration/`
- [ ] T014 Provide `docker-compose.yml` for local dev (backend, frontend, Postgres) and README for Render deployment constraints

**Checkpoint**: Foundation ready - user story implementation can now begin in parallel

---

## Phase 3: User Story 1 - Browse Catalog (Priority: P1) 🎯 MVP

**Goal**: Users can view paginated pet listings with filters and see detailed read-only view for each listing.

**Independent Test**: Open the catalog page, verify listings load with pagination, apply species filter, click on a listing to view details.

### Tests for User Story 1 (WRITE FIRST)

> **NOTE: Write these tests FIRST, ensure they FAIL before implementation**

- [ ] T015 [P] [US1] Contract test for `GET /v1/capulong/pets` endpoint in `backend/src/test/java/com/capulong/petstore/browsing/integration/PetBrowsingE2ETest.java`
- [ ] T016 [P] [US1] Contract test for `GET /v1/capulong/pets/{id}` endpoint (detail view)
- [ ] T017 [P] [US1] Unit test for `PetCatalogService.listPets()` with pagination in `backend/src/test/java/com/capulong/petstore/browsing/service/PetCatalogServiceTest.java`
- [ ] T018 [P] [US1] Unit test for `ComplianceService.isRegulated()` flag validation
- [ ] T019 [P] [US1] React component test for `PetCatalog.jsx` rendering listings in `frontend/src/test/components/PetCatalog.test.jsx`
- [ ] T020 [P] [US1] React component test for `PetDetailView.jsx` displaying compliance notice (if regulated)

### Implementation for User Story 1

- [ ] T021 [P] [US1] Implement `PetCatalogService.listPets(int page, int size)` in `backend/src/main/java/com/capulong/petstore/browsing/service/PetCatalogService.java` (depends on T007, T008)
- [ ] T022 [P] [US1] Implement `PetCatalogService.getPetDetail(long id)` to fetch full listing with images and care notes
- [ ] T023 [US1] Implement `PetBrowsingController.listPets()` and `getPetDetail()` endpoints in `backend/src/main/java/com/capulong/petstore/browsing/controller/PetBrowsingController.java` (depends on T021, T022)
- [ ] T024 [US1] Add validation and error handling for not-found, invalid pagination in controller
- [ ] T025 [US1] Add structured logging for catalog operations
- [ ] T026 [P] [US1] Create `PetCatalog.jsx` component displaying paginated grid in `frontend/src/components/PetCatalog.jsx` (depends on T003)
- [ ] T027 [P] [US1] Create `PetListingCard.jsx` component for individual listing card in `frontend/src/components/PetListingCard.jsx`
- [ ] T028 [P] [US1] Create `PetDetailView.jsx` component for read-only detail modal/page in `frontend/src/components/PetDetailView.jsx`
- [ ] T029 [US1] Create `ComplianceNotice.jsx` component to display regulated listing notice in `frontend/src/components/ComplianceNotice.jsx` (depends on T028)
- [ ] T030 [US1] Create `petApi.js` API client in `frontend/src/services/petApi.js` with `listPets()` and `getPetDetail()` methods (depends on T023)
- [ ] T031 [P] [US1] Create `usePetCatalog.js` custom hook for pagination state in `frontend/src/hooks/usePetCatalog.js`
- [ ] T032 [US1] Create `BrowsePage.jsx` page component in `frontend/src/pages/BrowsePage.jsx` that assembles `PetCatalog` and `PetDetailView` (depends on T026, T028)
- [ ] T033 [US1] Add route `/browse` or `/pets` to `App.jsx` pointing to `BrowsePage`
- [ ] T034 [US1] Add Tailwind CSS modules for catalog and detail views in `frontend/src/styles/`
- [ ] T035 [US1] Run all tests locally; verify they pass before proceeding

**Checkpoint**: At this point, User Story 1 should be fully functional: paginated catalog, detail view, compliance notice visible.

---

## Phase 4: User Story 2 - Search & Filters (Priority: P2)

**Goal**: Users can search listings by keywords and filter by species, age range, and availability.

**Independent Test**: Use the search input to find "golden retriever", apply species + age filters, verify combined results match criteria.

### Tests for User Story 2 (WRITE FIRST)

- [ ] T036 [P] [US2] Contract test for `GET /v1/capulong/pets/search` endpoint in `backend/src/test/java/com/capulong/petstore/browsing/integration/PetBrowsingE2ETest.java`
- [ ] T037 [P] [US2] Unit test for `PetCatalogService.searchPets(String query, SpeciesFilter, AgeRange)` with combined filters
- [ ] T038 [P] [US2] Unit test for empty-state behavior (no results for filters)
- [ ] T039 [P] [US2] React component test for `SearchBar.jsx` input and submit in `frontend/src/test/components/SearchBar.test.jsx`
- [ ] T040 [P] [US2] React component test for `SpeciesFilter.jsx` multi-select
- [ ] T041 [P] [US2] React component test for `AgeRangeFilter.jsx` range slider/select

### Implementation for User Story 2

- [ ] T042 [P] [US2] Implement `PetCatalogService.searchPets(String query, SearchFilters)` in `backend/src/main/java/com/capulong/petstore/browsing/service/PetCatalogService.java` (depends on T007, T008)
- [ ] T043 [US2] Implement `PetBrowsingController.searchPets()` endpoint in `backend/src/main/java/com/capulong/petstore/browsing/controller/PetBrowsingController.java` (depends on T042)
- [ ] T044 [US2] Add validation for search query length, filter combinations
- [ ] T045 [US2] Add logging for search operations (query, results count)
- [ ] T046 [P] [US2] Create `SearchBar.jsx` component in `frontend/src/components/SearchBar.jsx` with input field and submit
- [ ] T047 [P] [US2] Create `SpeciesFilter.jsx` multi-select component in `frontend/src/components/SpeciesFilter.jsx`
- [ ] T048 [P] [US2] Create `AgeRangeFilter.jsx` range slider/select in `frontend/src/components/AgeRangeFilter.jsx`
- [ ] T049 [US2] Update `PetCatalog.jsx` to integrate `SearchBar` and filter components (depends on T026, T046–T048)
- [ ] T050 [US2] Create `usePetSearch.js` custom hook for search state and filter management in `frontend/src/hooks/usePetSearch.js`
- [ ] T051 [US2] Update `petApi.js` with `searchPets()` method (depends on T030, T043)
- [ ] T052 [US2] Implement empty-state UI in catalog when no results match filters
- [ ] T053 [US2] Add styles for search and filter components in `frontend/src/styles/`
- [ ] T054 [US2] Run all tests locally; verify search + filters work independently and combined

**Checkpoint**: At this point, User Stories 1 AND 2 should both work independently. Full catalog with search and filters operational.

---

## Phase 5: Integration & Polish

**Purpose**: Cross-cutting concerns and final validations

- [ ] T055 [P] Run full integration test suite: `docker-compose up`, verify backend + frontend + DB all connect
- [ ] T056 [P] Load test: verify 95% of catalog pages load within 3 seconds (use JMeter or similar)
- [ ] T057 [P] Accessibility audit: verify keyboard navigation, screen reader support for listings and filters
- [ ] T058 Run contract tests end-to-end to ensure API contracts are honored
- [ ] T059 Update `quickstart.md` with final setup and test instructions
- [ ] T060 Security hardening: ensure no purchase/checkout endpoints leak into browsing API; audit compliance
- [ ] T061 Documentation: add inline code comments, API endpoint docs (Swagger/OpenAPI if desired)
- [ ] T062 Performance optimization: profile DB queries, add indexes if needed
- [ ] T063 Commit to feature branch with meaningful commit messages per story

**Checkpoint**: All user stories complete, tested, documented, and ready for merge.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies - can start immediately
- **Foundational (Phase 2)**: Depends on Setup completion - BLOCKS all user stories
- **User Stories (Phase 3–4)**: All depend on Foundational phase completion
  - User Story 1 (P1) has no dependencies on US2; can run in parallel
  - User Story 2 (P2) has no dependencies on US1; can run in parallel
- **Integration & Polish (Phase 5)**: Depends on all user stories being functionally complete

### Within Each User Story

- Tests MUST be written and FAIL before implementation
- Models/entities before services
- Services before controllers
- Controllers before frontend components
- Story complete and tested before moving to next priority

### Parallel Opportunities

- **Phase 1**: All [P] tasks can run in parallel (different projects)
- **Phase 2**: All [P] tasks can run in parallel (independent models, repos, DTOs)
- **User Story 1 & 2**: Can be worked on simultaneously by different developers
  - One dev on backend (T021–T025)
  - One dev on frontend (T026–T034)
  - If staffed, US2 can start in parallel after Foundational phase
- **All tests marked [P]**: Can run in parallel once written

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup
2. Complete Phase 2: Foundational (CRITICAL)
3. Complete Phase 3: User Story 1
4. **STOP and VALIDATE**: Test US1 independently, deploy if ready
5. Then add US2

### Incremental Delivery

1. Complete Setup + Foundational → Foundation ready
2. Add User Story 1 → Test independently → Deploy/Demo (MVP!)
3. Add User Story 2 → Test independently → Deploy/Demo
4. Polish and performance optimization

### Parallel Team Strategy

With multiple developers:

1. Team completes Setup + Foundational together (Phases 1–2)
2. Once Foundational is done:
   - Developer A: Backend for US1 (T021–T025)
   - Developer B: Frontend for US1 (T026–T034)
   - Developer C: Backend for US2 (T042–T045)
   - Developer D: Frontend for US2 (T046–T053)
3. Stories complete and integrate independently

---

## Notes

- [P] tasks = different files, no dependencies on each other
- [Story] label maps task to specific user story for traceability
- Each user story should be independently completable and testable
- **Write tests FIRST** - ensure they FAIL before implementing
- Commit after each task or logical group
- Stop at any checkpoint to validate story independently
- Avoid: vague tasks, same file conflicts, cross-story dependencies that break independence

