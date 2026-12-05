# Milestone 3: observed SWISH runs (4 December 2026)

Five original screenshots provided by the project representative are preserved here as monochrome PNG copies. They demonstrate actual runs of `main.` in SWISH with answers and rule outputs (R11, R17, R20, R02, R26). These **are not** screenshots of `run_all_m3_tests.` or `run_all_32_tests.`; do not cite them as such.

| Case | Selected category | Observed rule | Observed diagnosis |
|---|---|---|---|
| 1 | `signal` | R11 | Possible network registration issue |
| 2 | `network_5g` | R17 | Preferred network mode may be unsuitable |
| 3 | `sim` | R20 | Possible SIM or account issue |
| 4 | `hotspot` | R02 | Mobile data setting is disabled |
| 5 | `slow` | R26 | Possible peak-hour congestion |

## Interpretation

- The Hotspot category produced **R02** (Mobile Data disabled), not R30. That result follows the submitted answers and should not be silently recoded as a failure or as a successful hotspot diagnosis. Verify the intended reference label for this case with the expert.
- Signal and SIM cases produced alternative matches; the diagnosis is provisional.
- The 5G run contains an invalid reply followed by a valid answer, demonstrating input validation, not a crash.
- A technical interpretation drafted by the project team/assistant is **not** a verbatim expert statement. The project representative reports expert agreement in general; case-specific expert sign-off and exact interview quotations have not been provided.
- **Expert-versus-system accuracy for these five interactive cases is not yet verifiable** without five explicit reference decisions. The existing `run_all_m3_tests.` covers a *different* five-case reference set and must not be confused with these new screenshots.

## Reproduce

In SWISH load `src/mobile_network_expert.pl`; execute `main.` and choose category names. In another query execute `run_all_m3_tests.` and `run_all_32_tests.` and save outputs as additional evidence. `main.` interactive run screenshots show SWISH UI; exact SWISH/SWI-Prolog server version remains unrecorded.
