# Debate Competition Draw and Scoring
## Cumulative Project Report — CA1 to CA4

**Course:** CAP455 — Object-Oriented Programming using C++  
**Academic session:** 2026–27  
**Student:** Yashodip Prabhakar Deore  
**Registration number:** 12620514  
**Roll number:** 42  
**School:** School of Computer Application, Lovely Professional University  
**Faculty:** Prof. Adarsh Singh  
**Repository:** https://github.com/yashodipdeore2006/Debate_Competition_Draw_and_Scoring  
**Final phase branch:** `ca4-integrate-and-defend`

> This report is the cumulative CA1–CA4 record for one continuously developed project. It describes the implementation currently proposed in the CA4 pull request. The automated CI results are recorded separately from the remaining student-side Windows/MinGW evidence.

---

## 1. Abstract

Debate Competition Draw and Scoring is a menu-driven C++ console application for recording official and practice debate matches, maintaining scores, calculating results, and managing match records. It supports validated creation, display, search, full-detail update and confirmed deletion. Match records are persisted in a tagged fixed-size binary file so they remain available after the application restarts.

The application was developed incrementally across four continuous assessment phases. CA1 established the match entity and in-memory operations. CA2 introduced object lifecycle features and binary persistence. CA3 added inheritance, runtime polymorphism, operator overloading, type conversion and safe record management. CA4 integrates the complete CRUD workflow and demonstrates exception handling, function and class templates, STL containers and algorithms, and CSV export.

## 2. Problem Statement

Competition organisers need a consistent way to record match pairings, debate motions and scores. Manual registers and temporary records can make it difficult to identify matches, detect duplicate IDs, prevent a team from appearing twice in the same round, and preserve scores between sessions.

This application provides a structured local tool for maintaining debate match records, validating entered information, retrieving matches by ID and generating an exportable report.

## 3. Aim and Objectives

The aim is to design and implement a C++ application that applies the Object-Oriented Programming concepts prescribed in CAP455 while solving a bounded debate-match record-management problem.

Objectives:

1. Represent official and practice matches using classes and inheritance.
2. Validate required match details, unique IDs, team pairings and score ranges.
3. Support Create, Read, Search, Update and Delete operations.
4. Persist records in a fixed-size tagged binary format.
5. Demonstrate constructors, destructors, pointers, arrays, virtual functions and dynamic memory management.
6. Demonstrate operator overloading and user-defined type conversion.
7. Add custom exception handling, generic function/class templates and STL containers/algorithms.
8. Export match information to CSV for spreadsheet use.

## 4. Scope and Assumptions

### Included

- Official debate matches and practice matches.
- Manual entry of team pairings.
- Match ID, round, two teams, motion and two scores.
- Score validation from 0 through 100.
- Unique match ID validation.
- Prevention of self-pairing and same-round team conflicts.
- Binary persistence, search, full-detail update and confirmed deletion.
- Summary and match comparison.
- STL reports and CSV export.

### Excluded

- Automatic/random pairing or draw generation.
- Tournament bracket generation.
- Database connectivity, authentication and network access.
- Multi-user or concurrent editing.
- A master registry of teams.

The application is local and single-user. Team names are entered by the organiser and compared as entered. Any material change to the approved project scope requires faculty approval.

## 5. System Overview

The program is a console application. The organiser selects an operation from the main menu. Input is collected line by line, validated, and then sent to the relevant match-management function.

### CA4 main menu

| Option | Operation |
|---:|---|
| 1 | Create an official or practice match |
| 2 | View all matches |
| 3 | Search by match ID |
| 4 | Update match details and scores |
| 5 | Delete a match after confirmation |
| 6 | Display competition summary |
| 7 | Compare two matches |
| 8 | Generate STL reports |
| 9 | Export records to CSV |
| 0 | Exit |

## 6. Object-Oriented Design

### 6.1 Abstract base class — MatchBase

`MatchBase` stores shared match state: ID, round, team names, debate motion and scores. It provides getters and common calculations such as winner and combined score. It declares virtual behaviour for match type and cloning and has a virtual destructor.

### 6.2 Derived classes

- `DebateMatch` represents an official competition match. The fixed array of official objects is retained from the early phase.
- `PracticeMatch` represents a practice debate and is dynamically allocated using `new`. It is released using `delete` through a base-class pointer.

A polymorphic `MatchBase*` registry is used to display and manage both types. Ownership flags distinguish pointers to fixed-array objects from dynamically allocated practice objects.

### 6.3 Operator overloading

The application overloads:

- `<<` to display a match.
- `>>` to read match details.
- `==` and `!=` to compare match identity by unique ID.
- `<` to compare combined scores, with match ID as a deterministic tie-breaker.

### 6.4 Type conversion

Conversion constructors rebuild application objects from the fixed-size binary record. A conversion operator maps a match object to the storage record. The separate storage structure avoids writing raw `std::string` object internals to disk.

## 7. Persistence and File Management

The active persistent file is `data/debate_matches_ca3.dat`. It stores tagged fixed-size `DebateMatchRecord` values containing a match-type tag, fixed-width character arrays and integer score fields.

The older CA2 file `data/debate_matches.dat` is retained as a legacy migration input. When the active tagged file does not exist, valid legacy records are imported as official matches. The original legacy file is not modified.

Search uses a fixed-record scan with `seekg()`. Update and Delete use a temporary-file replacement flow with backup/restore handling. The in-memory registry is reloaded after successful replacement.

The CA4 CSV file is an additional output and is not the source of truth. It is written to `data/debate_matches_export.csv`.

## 8. Cumulative Development by Assessment

### CA1 — Design and Create

- Established the `DebateMatch` entity class and private match fields.
- Demonstrated encapsulation, static members, inline getters and a friend display function.
- Used `std::string`, a fixed array of objects, pointers and the `this` pointer.
- Implemented validated in-memory Create and Read operations, unique IDs, pairing checks and score validation.

### CA2 — Persist and Search

- Added default, parameterised and copy constructors and a destructor.
- Introduced `fstream` binary operations and fixed-size records.
- Added persistent search with `seekg()` and score update with `seekp()`.
- Preserved data across program restarts.

### CA3 — Reuse and Delete

- Added abstract `MatchBase`, derived `DebateMatch` and `PracticeMatch`.
- Added runtime polymorphism, virtual functions and a virtual destructor.
- Used `new` and `delete` for dynamically allocated practice matches.
- Added stream, equality and ordering operator overloads and user-defined conversions.
- Added safe full-detail Update and confirmed Delete operations.

### CA4 — Integrate and Defend

#### 8.4.1 Full CRUD integration

The existing Create, Read, Search, Update and Delete functions are retained in a single menu. Update validates all editable fields and requires confirmation. Delete requires confirmation and uses the safe file-replacement approach established in CA3.

#### 8.4.2 Exception handling

A custom `MatchException` derives from `std::runtime_error`. The program uses `throw` for failed business operations such as duplicate match IDs, same-round team conflicts, missing records, and persistence/export failures. Menu operations are called inside a `try` block. The application catches `MatchException` and then other standard exceptions so recoverable failures are reported without terminating the menu.

#### 8.4.3 Function templates

- `printMatchRange<Iterator>()` displays a range of match pointers.
- `findMatchById<Iterator>()` uses `std::find_if` to locate a match by ID.

The functions accept iterator ranges, allowing them to operate on both vector and list iterators.

#### 8.4.4 Class template

`MatchCollection<Container>` wraps a supplied STL container with a small insertion and access interface. The reporting feature instantiates this class template with `std::vector<MatchBase*>` and `std::list<MatchBase*>`.

#### 8.4.5 STL containers and algorithms

| STL feature | Use in the application |
|---|---|
| `vector` | Stores a snapshot of loaded match pointers for score ordering. |
| `list` | Stores a second snapshot for ID ordering and category counting. |
| `sort` | Orders vector entries by combined score using overloaded `operator<`. |
| `list::sort` | Orders list entries by match ID. |
| `find_if` | Locates a match by its unique ID. |
| `count_if` | Counts practice matches. |

The list uses its member `sort()`; the generic `std::sort` algorithm requires random-access iterators and therefore cannot operate on list iterators.

The vector and list hold non-owning pointers. They do not own or delete match objects.

#### 8.4.6 Advanced feature — CSV export

The application exports all loaded official and practice matches to `data/debate_matches_export.csv`. Columns include match type, ID, round, teams, motion, scores and calculated winner. Text fields are quoted, and embedded quotation marks are doubled.

## 9. Validation and Error Handling

Input validation rejects blank required text, duplicate IDs, self-pairing, team reuse within a round, scores outside 0–100 and text values exceeding the fixed storage capacities.

CA4 adds exception reporting for selected application-level failures. Input cancellation remains handled by the existing input helpers. CSV export checks that the output file opens and that writing completes successfully.

## 10. Build and Execution

Run from the repository root.

### Linux/macOS

```bash
mkdir -p data
g++ -std=c++11 -Wall -Wextra -pedantic src/main.cpp -o debate_tracker
./debate_tracker
```

### Windows PowerShell (MinGW)

```powershell
New-Item -ItemType Directory -Force -Path .\data
g++ -std=c++11 -Wall -Wextra -pedantic .\src\main.cpp -o .\debate_tracker.exe
.\debate_tracker.exe
```

The working directory should be the project root because the application uses relative data paths.

## 11. Testing and Verification

### 11.1 Automated CI evidence

On 5 December 2026, GitHub Actions run [47507486701](https://github.com/yashodipdeore2006/Debate_Competition_Draw_and_Scoring/actions/runs/47507486701) completed successfully.

- Compiler: GCC 15.2.0 on Ubuntu.
- Build command: `g++ -std=c++11 -Wall -Wextra -pedantic -Werror src/main.cpp -o build/debate_tracker`.
- Build result: passed.
- Smoke test result: passed.

The smoke test uses an isolated temporary data directory and exercises:

1. Creation of an official match.
2. Creation of a practice match.
3. Duplicate-ID rejection through the custom exception.
4. Same-round team-conflict rejection through the custom exception.
5. STL reporting and lookup using `find_if`.
6. Practice-match counting using `count_if`.
7. CSV export of both saved records.
8. CSV text escaping for a motion containing a comma and quotation marks.
9. Clean application exit.

### 11.2 Manual tests still required

The following must be completed on the student's own Windows/MinGW environment before final submission:

- Full manual Create, Read, Search, Update and Delete workflow.
- Update and Delete confirmation/cancellation.
- Invalid and boundary score input.
- Maximum text field capacities.
- File open/write failure handling.
- Restart and persistence checks with the student's project data.
- Genuine screenshots and live demonstration evidence.

Automated CI does not replace the manual demonstration or viva.

## 12. Limitations

- The application is a local, single-user console program.
- Pairings are entered manually; automatic/random draw and bracket generation are not included.
- Team names are compared as entered; there is no separate team registry.
- Binary data is intended for compatible compiler/platform layouts.
- Authentication, databases, network access and simultaneous editing are not provided.
- The in-memory registry retains a maximum of 100 active match pointers per run.

## 13. Conclusion

The CA4 branch extends the CA1–CA3 application with the required integration, exception handling, templates, STL containers and algorithms, and an advanced CSV export feature. The C++11 CI build and expanded smoke test have passed. Windows/MinGW manual verification, genuine screenshots, final faculty feedback and viva preparation remain necessary before the academic submission is considered complete.

## 14. Academic Integrity and AI Disclosure

This is individual academic work. AI assistance used during planning, implementation and documentation must be disclosed according to the course/faculty requirements. The student must read, understand, explain and be able to modify the complete submitted code. The repository history and individual viva may be used to verify authorship and understanding.
