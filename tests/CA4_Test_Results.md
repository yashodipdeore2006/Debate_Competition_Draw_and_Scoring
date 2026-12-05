# CA4 Test Results

## Automated CI verification — 5 December 2026

<https://github.com/yashodipdeore2006/Debate_Competition_Draw_and_Scoring/actions/runs/47507486701>

| Test | Result | Evidence |
|---|---|---|
| C++11 warning-enabled build | **Passed** | GCC 15.2.0; `g++ -std=c++11 -Wall -Wextra -pedantic -Werror src/main.cpp -o build/debate_tracker` |
| Official match creation | **Passed** | Isolated smoke run created CA4-T001. |
| Practice match creation | **Passed** | Isolated smoke run created CA4-T002. |
| Duplicate ID exception | **Passed** | Duplicate CA4-T001 was rejected and caught by the menu-level handler. |
| Same-round team conflict exception | **Passed** | Reusing Alpha in Round 1 was rejected and caught. |
| Function templates | **Passed** | Iterator-range display and generic find function compiled and executed. |
| Class template | **Passed** | `MatchCollection` instantiated with vector and list. |
| vector sorting | **Passed** | STL reporting workflow executed the score sort. |
| list sorting | **Passed** | STL reporting workflow executed the match-ID list sort. |
| `find_if` | **Passed** | CA4-T001 was located in the reporting workflow. |
| `count_if` | **Passed** | Practice-match count returned 1. |
| CSV export | **Passed** | Export file created with header and two saved match rows. |
| CSV escaping | **Passed** | Motion with a comma and embedded quotation marks was correctly quoted and escaped. |
| Isolated application exit | **Passed** | Smoke run exited successfully. |

The successful workflow job completed both steps: C++11 compilation and the isolated CA4 smoke test. Run output ended with:

`CA4 smoke test passed (CRUD create, exceptions, templates, STL algorithms and CSV export).`

## Manual verification still required

The automated workflow does not replace the student's own Windows/MinGW verification or viva. Complete and record these before final submission:

- Run the full application on the student's Windows/MinGW setup and record the compiler version.
- Capture genuine screenshots for Create, Read, Search, Update, Delete, STL reports and CSV output.
- Manually verify update/delete confirmation and cancellation.
- Test score boundaries (0 and 100), invalid scores, blank values and field-capacity boundaries.
- Verify data persistence after closing and restarting with the student's project data.
- Check behaviour when the CSV destination cannot be opened or written.
- Demonstrate and explain the implementation during the individual viva.

Do not mark these manual checks as passed until they have actually been performed and evidenced.
