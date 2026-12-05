# CA4 Design — Integrate and Defend

## 1. Purpose

CA4 completes the existing Debate Competition Draw and Scoring application. It builds on the CA1 entity model, CA2 binary persistence and CA3 inheritance/polymorphic record management. It does not create a separate application or change the manually entered pairing scope.

## 2. Integrated CRUD workflow

The application retains and integrates the five primary record workflows:

| Operation | Menu option | Behaviour |
|---|---:|---|
| Create | 1 | Add a validated official or practice match and persist it. |
| Read | 2 | Display every loaded match. |
| Search | 3 | Search a match by its unique ID using the existing seekg-based record scan. |
| Update | 4 | Validate and confirm full-detail changes before safe file replacement. |
| Delete | 5 | Confirm deletion and rewrite the file while preserving the other records. |

The summary and comparison features from CA3 remain available.

## 3. Exception handling

A project-specific `MatchException` derives from `std::runtime_error`. Application-level failures such as duplicate IDs, pairing conflicts, missing records and file replacement/export failures are raised with `throw`.

The main menu wraps each selected operation in a `try` block. It catches `MatchException` first, then catches other standard exceptions. An error is reported without terminating the menu loop, allowing the organiser to continue.

Input cancellation and ordinary input correction remain controlled by the existing line-based input helpers; exceptions are reserved for failed operations and invalid business operations.

## 4. Function and class templates

### Function templates

- `printMatchRange<Iterator>()` displays a range of match pointers using iterators.
- `findMatchById<Iterator>()` uses `std::find_if` to locate a match in an iterator range.

Both functions work with iterator ranges supplied by standard containers.

### Class template

`MatchCollection<Container>` wraps an STL container and exposes a small `add()` and `values()` interface. CA4 instantiates it with:

- `std::vector<MatchBase*>`
- `std::list<MatchBase*>`

This demonstrates one reusable class template with two different container types.

## 5. STL requirements

The CA4 reporting workflow intentionally demonstrates each required container/algorithm:

| Required feature | Application |
|---|---|
| `std::vector` | Holds a snapshot of the loaded match pointers. |
| `std::list` | Holds a second match collection for ID ordering and counting. |
| `std::sort` | Sorts the vector by combined score using the CA3 overloaded `operator<`. |
| `list::sort` | Sorts the list by match ID. The list member sort is used because `std::sort` requires random-access iterators. |
| `std::find_if` | Locates a requested match ID through the generic `findMatchById` function template. |
| `std::count_if` | Counts practice matches in the list. |

The reporting collections contain non-owning pointers. They do not delete or own the match objects; the existing registry remains responsible for ownership and cleanup.

## 6. Advanced feature — CSV export

CA4 implements CSV export as its required advanced feature. Menu option 9 exports every loaded official and practice match to:

`data/debate_matches_export.csv`

The file includes match type, ID, round, both teams, motion, scores and calculated result. Text fields are quoted and embedded quotation marks are doubled according to CSV escaping rules. Export-open and write failures are reported through `MatchException`.

## 7. Compatibility and persistence

- Target language standard: C++11.
- Existing CA3 tagged binary layout remains unchanged.
- Existing CA2 migration logic remains unchanged.
- Existing `data/debate_matches_ca3.dat` remains the active persistent store.
- The CSV file is an additional export; it does not replace or modify the binary source of truth.
- Pairings continue to be entered manually. Random draw generation and bracket generation remain outside scope.

## 8. Verification

The repository includes a CA4 shell smoke test and a GitHub Actions workflow. The smoke test creates one official match in an isolated temporary data directory, runs the STL reporting path, exports CSV and verifies key output and file content.

Manual Windows/MinGW execution, screenshots and the individual viva must still be completed by the student before final submission. Automated checks do not replace those requirements.
