# Debate Competition Draw and Scoring

**Course:** CAP455 — Object-Oriented Programming using C++  
**Student:** Yashodip Prabhakar Deore  
**Registration / Roll:** 12620514 / 42  
**Faculty:** Prof. Adarsh Singh  
**Institution:** LPU, School of Computer Application | MCA | 2026–27

A menu-driven C++ console application for recording official and practice debate matches, scores and results. Pairings are entered manually by the organiser; automatic/random draw and bracket generation are not included.

## Implemented assessment scope

### CA1 — Design and Create
- `DebateMatch` class with encapsulation, static member, inline getters, friend display function and `this` pointer.
- Fixed array of objects, pointers, `std::string`, validation, in-memory Create/Read and competition summary.

### CA2 — Persist and Search
- Default, parameterised and copy constructors plus destructor.
- Fixed-size binary records and persistence across restarts.
- Search with `seekg()` and score updates with `seekp()`.

### CA3 — Inheritance, Overloading and Safe Record Management
- Abstract `MatchBase` class with two derived classes: `DebateMatch` and `PracticeMatch`.
- Virtual functions, virtual destructor, polymorphic base pointers and dynamic `new`/`delete` for practice-match objects.
- Overloaded `<<`, `>>`, `==`, `<` and `!=` operators.
- User-defined type conversion between class objects and `DebateMatchRecord`.
- Confirmed full-detail update and confirmed delete using a temporary-file rewrite and backup/restore sequence.
- CA2 records are imported once into the tagged CA3 storage file while the original CA2 file is retained.

### CA4 — Integrate and Defend
- One integrated menu for Create, Read, Search, Update and Delete.
- Custom `MatchException` with `try`, `throw` and `catch` handling for application-level failures.
- Function templates: generic iterator-range display and match-ID search using `find_if`.
- Class template: `MatchCollection<Container>`, instantiated with `vector` and `list`.
- STL operations: `vector` with `std::sort`, `list` with `list::sort`, `find_if` for ID search and `count_if` for practice-match count.
- Advanced feature: export all loaded records to `data/debate_matches_export.csv`, with CSV field quoting and embedded-quote escaping.

## Build and run

Run commands from the repository root. The `data/` directory must exist.

### Windows PowerShell (MinGW)

```powershell
New-Item -ItemType Directory -Force -Path .\data
g++ -std=c++11 -Wall -Wextra -pedantic .\src\main.cpp -o .\debate_tracker.exe
.\debate_tracker.exe
```

### Linux/macOS

```bash
mkdir -p data
g++ -std=c++11 -Wall -Wextra -pedantic src/main.cpp -o debate_tracker
./debate_tracker
```

## CA4 menu

1. Create official or practice match
2. View all matches
3. Search match by ID
4. Update match details and scores
5. Delete match with confirmation
6. Display competition summary
7. Compare two matches
8. STL reports (vector, list, sort, find_if, count_if)
9. Export records to CSV
0. Exit

## Runtime data files

- `data/debate_matches.dat` — legacy CA2 fixed-record file. If present and the CA3 file does not yet exist, its records are imported as official matches.
- `data/debate_matches_ca3.dat` — active tagged CA3/CA4 binary file.
- `data/debate_matches.tmp` and `data/debate_matches.bak` — temporary/rollback files used during Update and Delete.
- `data/debate_matches_export.csv` — generated CSV report created by CA4 menu option 9.

The working directory must be the project root because the program uses relative paths. Do not edit runtime binary files manually. CSV export does not replace the binary file as the source of truth.

## Project documentation

- [CA4 cumulative project report](docs/CA4_Cumulative_Project_Report.md)
- [CA4 design](docs/CA4_Design.md)
- [CA4 progress report](docs/CA4_Progress_Report.md)
- [CA4 submission checklist](docs/CA4_Submission_Checklist.md)
- [CA4 test cases](tests/CA4_Test_Cases.md)
- [CA4 test results](tests/CA4_Test_Results.md)

## Repository structure

- `src/main.cpp` — complete application source.
- `data/` — legacy/runtime data location.
- `docs/` — assessment design, progress reports, diagrams and checklists.
- `tests/` — test cases, test results and the CA4 smoke-test script.
- `.github/workflows/ca4.yml` — C++11 build and CA4 smoke-test workflow.

## Testing

The CA4 smoke test can be run after compiling:

```bash
chmod +x tests/ca4_smoke_test.sh
tests/ca4_smoke_test.sh "$PWD/debate_tracker"
```

The GitHub Actions workflow compiles with C++11 warnings enabled and runs the smoke test on the CA4 branch and pull requests to main. Check the workflow result before treating automated tests as passed. Manual Windows/MinGW execution, screenshots, invalid/boundary testing and the individual viva remain required for final submission.

## Scope boundaries

Automatic/random draw generation, bracket generation, database connectivity, authentication and simultaneous multi-user editing are not included. Pairings remain manually entered by the organiser.

## Academic integrity

This is individual academic work. Disclose AI assistance according to faculty requirements. The student must review, understand, explain and be able to modify every submitted line. Genuine manual execution screenshots must be captured by the student.
