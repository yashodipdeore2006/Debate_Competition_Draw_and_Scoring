# CA4 Test Results

## Verification status at branch preparation

The following repository assets are present:

- CA4 implementation in `src/main.cpp`.
- Automated smoke script at `tests/ca4_smoke_test.sh`.
- GitHub Actions workflow at `.github/workflows/ca4.yml`.
- Detailed scenarios in `tests/CA4_Test_Cases.md`.

**Important:** Do not mark compilation, smoke tests or manual tests as passed until the GitHub Actions run or local execution produces evidence. Update this file with the run URL, compiler version, date and actual results after verification.

| Test | Status | Evidence |
|---|---|---|
| C++11 warning-enabled build | Pending CI | Workflow added; run not yet verified. |
| Automated Create → STL → CSV → Exit smoke test | Pending CI | Script added; run not yet verified. |
| Exception invalid-input cases | Pending manual/automated expansion | Test cases documented. |
| Function/class template compilation | Pending CI | Compiled as part of application build. |
| vector sort / list sort | Pending CI/manual | Smoke scenario invokes STL report. |
| find_if / count_if | Pending CI/manual | Smoke scenario checks output. |
| CSV output and row content | Pending CI | Smoke scenario checks file contents. |
| Windows/MinGW run and screenshots | Pending student execution | Must be captured on the student's computer. |
| Full Update/Delete regression | Pending manual evidence | Existing CA3 test results remain the prior-phase evidence. |

## Manual evidence required before final submission

Record the actual execution date, operating system, compiler version, screenshots and observed results for the Windows/MinGW run. Include normal, invalid and boundary cases. Do not copy expected output into the results column as if it were observed.
