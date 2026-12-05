# Debate Competition Draw and Scoring — CA4 Progress Report

**Course:** CAP455 — Object-Oriented Programming using C++  
**Student:** Yashodip Prabhakar Deore  
**Reg/Roll Number:** 12620514 / 42  
**Faculty:** Prof. Adarsh Singh  
**Repository:** https://github.com/yashodipdeore2006/Debate_Competition_Draw_and_Scoring  
**Development branch:** `ca4-integrate-and-defend`

## Phase progression

| Phase | Scope | Status |
|---|---|---|
| CA1 | In-memory Create/Read, class design, validation, array of objects, pointers, friend/static/inline/this/string concepts | Baseline retained |
| CA2 | Constructors/destructor, binary fixed records, persistence, seekg search and seekp score update | Merged into `main` |
| CA3 | Inheritance, operators, type conversion, dynamic allocation, virtual functions/destructor, safe full update/delete | Merged into `main` |
| CA4 | Full CRUD integration, custom exceptions, function/class templates, STL vector/list algorithms and CSV export | Implemented on this branch; automated CI passed |

## CA4 implementation

- Retained the existing menu-driven Create, Read, Search, Update and Delete workflows.
- Added custom `MatchException`, `throw` paths for invalid business operations and menu-level `try`/`catch` recovery.
- Added function templates `printMatchRange<Iterator>()` and `findMatchById<Iterator>()`.
- Added class template `MatchCollection<Container>`, instantiated with `std::vector` and `std::list`.
- Used `std::sort` for vector ordering, `list::sort` for list ordering, `std::find_if` for match lookup and `std::count_if` for practice-match count.
- Added CSV export to `data/debate_matches_export.csv`, with quoted text fields and embedded-quote escaping.
- Preserved CA3's tagged binary data format and CA1–CA3 capabilities.

## Verification record

**GitHub Actions:** [CA4 C++11 Build and Smoke Test — run 47507486701](https://github.com/yashodipdeore2006/Debate_Competition_Draw_and_Scoring/actions/runs/47507486701)

- Date: 5 December 2026.
- Compiler: GCC 15.2.0 on Ubuntu.
- Build: passed with `-std=c++11 -Wall -Wextra -pedantic -Werror`.
- Smoke test: passed. It created official and practice records, verified duplicate-ID and same-round conflict exception handling, exercised the templates and STL reporting path, checked `find_if`/`count_if`, and verified CSV export and escaping.

Full status is in `../tests/CA4_Test_Results.md`.

## Documentation and submission status

- CA4 design document and cumulative CA1–CA4 project report added.
- CA4 checklist and test cases added.
- README updated with build instructions, menu and runtime files.
- Automated build/smoke workflow added.

Still required from the student: Windows/MinGW run, genuine screenshots, manual invalid/boundary and CRUD regression checks, faculty feedback incorporation if applicable, and individual viva preparation.

## Scope note

Pairings remain manually entered. Automatic/random draw generation, tournament bracket generation, databases, authentication and multi-user concurrency remain outside the approved scope.

## Academic integrity

AI assistance used during implementation and documentation must be disclosed according to faculty requirements. The student must understand, explain and be able to modify every submitted line.
