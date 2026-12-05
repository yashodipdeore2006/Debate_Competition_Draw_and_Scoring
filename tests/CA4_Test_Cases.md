# CA4 Test Cases

Run automated smoke tests from the repository root. Use isolated temporary data so the real project records are not changed.

| ID | Area | Scenario | Expected result |
|---|---|---|---|
| CA4-01 | Build | Compile with C++11, `-Wall -Wextra -pedantic` | Build succeeds without warnings. |
| CA4-02 | CRUD/Create | Add a valid official match | Match is stored and displayed. |
| CA4-03 | CRUD/Create | Add a valid practice match | Practice match is stored with its type tag. |
| CA4-04 | CRUD/Read | View all loaded records | Official and practice records are displayed. |
| CA4-05 | CRUD/Search | Search an existing ID | Correct record is displayed. |
| CA4-06 | CRUD/Search | Search a missing ID | Not-found message appears; application continues. |
| CA4-07 | CRUD/Update | Confirm a valid full-detail update | Updated record is persisted and reloaded. |
| CA4-08 | CRUD/Update | Cancel an update | Existing record remains unchanged. |
| CA4-09 | CRUD/Delete | Confirm deletion | Selected record is removed; other records remain. |
| CA4-10 | CRUD/Delete | Cancel deletion | Existing record remains unchanged. |
| CA4-11 | Exceptions | Create duplicate match ID | Custom exception is caught and menu remains available. |
| CA4-12 | Exceptions | Attempt same-team/same-round pairing | Custom exception is caught; invalid record is not stored. |
| CA4-13 | Exceptions | Trigger persistence/export failure | Custom exception is reported without an uncaught termination. |
| CA4-14 | Function template | Print vector/list iterator ranges | Match records are displayed through the generic function. |
| CA4-15 | Function template | Find an existing ID | `find_if` returns the requested record. |
| CA4-16 | Function template | Find an unknown ID | Not-found result is displayed. |
| CA4-17 | Class template | Instantiate with vector and list | Both container specialisations compile and operate. |
| CA4-18 | STL/vector | Sort by combined score | Vector records are ordered using `std::sort` and `operator<`. |
| CA4-19 | STL/list | Sort by match ID | List records are ordered using `list::sort`. |
| CA4-20 | STL/count | Count practice matches | `count_if` reports the correct count. |
| CA4-21 | CSV | Export records | CSV file is created with header and one row per match. |
| CA4-22 | CSV escaping | Export text containing comma or quote | Fields remain correctly quoted and embedded quotes are doubled. |
| CA4-23 | Persistence | Exit and restart | Existing CA3 binary records remain readable. |
| CA4-24 | Regression | Search, update and delete after CA4 changes | Existing CA3 persistence and CRUD behaviours remain available. |

## Automated smoke scenario

`tests/ca4_smoke_test.sh` performs an isolated C++ application run:

1. Creates an official test match.
2. Runs the STL report.
3. Locates the match using `find_if`.
4. Counts practice matches using `count_if`.
5. Exports CSV.
6. Checks the CSV header and record.
7. Exits cleanly.

The GitHub Actions workflow compiles the application and runs this smoke test for the CA4 branch and pull request.
