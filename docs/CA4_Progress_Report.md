# Debate Competition Draw and Scoring — CA4 Progress Report

**Course:** CAP455 — Object-Oriented Programming using C++  
**Student:** Yashodip Prabhakar Deore  
**Registration / Roll:** 12620514 / 42  
**Faculty:** Prof. Adarsh Singh  
**Session:** 2026–27  
**Repository:** https://github.com/yashodipdeore2006/Debate_Competition_Draw_and_Scoring  
**Development branch:** `ca4-integrate-and-defend`

## 1. Project continuity

CA4 extends the same Debate Competition Draw and Scoring application developed in CA1, CA2 and CA3.

| Phase | Scope | CA4 status |
|---|---|---|
| CA1 — Design and Create | Entity class, validation, fixed array, pointers, static/inline/friend concepts, in-memory Create/Read | Retained |
| CA2 — Persist and Search | Constructors/destructor, fixed-size binary records, persistence, seekg search and seekp update | Retained |
| CA3 — Reuse and Delete | Inheritance, polymorphism, operators, type conversion, dynamic allocation, safe full Update/Delete | Retained |
| CA4 — Integrate and Defend | CRUD integration, custom exceptions, templates, STL algorithms and advanced feature | Implemented in this branch; automated/manual verification tracked below |

## 2. CA4 implementation

### 2.1 Full CRUD integration

The existing Create, Read, Search, Update and Delete functions are retained in one menu-driven application. Official and practice match types continue to share the polymorphic `MatchBase*` registry and tagged binary persistence.

### 2.2 Exception handling

- Added `MatchException`, derived from `std::runtime_error`.
- Added `throw` paths for duplicate IDs, pairing conflicts, missing records and failed persistence operations.
- Added a `try`/multiple-`catch` boundary around menu operations so a recoverable error does not terminate the application.

### 2.3 Templates

- Function template `printMatchRange<Iterator>()` prints match collections.
- Function template `findMatchById<Iterator>()` locates matches using `std::find_if`.
- Class template `MatchCollection<Container>` wraps a supplied STL container and is instantiated with both vector and list.

### 2.4 STL containers and algorithms

- `std::vector<MatchBase*>` stores a report snapshot and is sorted by combined match score using `std::sort` and the existing overloaded `operator<`.
- `std::list<MatchBase*>` stores a second report snapshot and is sorted by match ID using `list::sort`.
- `std::find_if` locates a requested match ID.
- `std::count_if` counts practice matches.

### 2.5 Advanced feature: CSV export

Menu option 9 exports all loaded match records to `data/debate_matches_export.csv`. It includes type, ID, round, teams, motion, scores and result. Text fields use CSV quote escaping. The original tagged binary file remains the source of truth.

## 3. Menu after CA4

1. Create official or practice match
2. View all matches
3. Search by match ID
4. Update complete match details and scores
5. Delete with confirmation
6. Display competition summary
7. Compare two matches
8. STL reports (vector, list, sorting, find_if, count_if)
9. Export all matches to CSV
0. Exit

## 4. Build

From the repository root:

```bash
g++ -std=c++11 -Wall -Wextra -pedantic src/main.cpp -o debate_tracker
./debate_tracker
```

On Windows PowerShell:

```powershell
g++ -std=c++11 -Wall -Wextra -pedantic .\src\main.cpp -o .\debate_tracker.exe
.\debate_tracker.exe
```

The `data/` directory must exist and the application should be run from the repository root.

## 5. Verification status

A repository smoke test and GitHub Actions workflow have been added. The workflow is intended to compile with C++11 warnings enabled and run a scripted end-to-end path covering Create, STL reporting, find_if/count_if, CSV export and exit.

Do not treat a workflow as passed until its run is green. The student's Windows/MinGW run, screenshots and full manual normal/invalid/boundary tests remain pending until actually performed and recorded in `tests/CA4_Test_Results.md`.

## 6. Remaining submission actions

- Review the pull request diff and merge only after checks pass.
- Run the application on the student's Windows/MinGW setup.
- Capture genuine screenshots for create, read, search, update, delete, STL reporting and CSV output.
- Test invalid/duplicate IDs, invalid score boundaries, pairing conflicts, cancelled Update/Delete, CSV write failure and persistence after restart.
- Update this report and the result table with observed evidence.
- Prepare to explain and modify every submitted line during the individual viva.

## 7. Academic integrity

This is individual academic work. AI assistance used for implementation planning, code changes and documentation must be disclosed in the final report according to faculty requirements. The student must review, understand, explain and be able to modify the submitted implementation.
