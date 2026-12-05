# Milestone 3 — five reference cases

The domain expert was identified as Eng. Moawya Mohammed (Zain). The project representative reported that the five reference labels were consistent with the expert's opinion; this repository does **not** contain a signed transcript or direct quotes. Run actual SWI-Prolog tests before claiming executed interpreter results.

| ID | Positive observations | Reference rule | SWI-Prolog result | Expert confirmation evidence |
|---|---|---|---|---|
| TC01 | `mobile_internet_fails, signal_visible, calls_work, data_enabled, other_services_work` | R13 | To be recorded | Representative-confirmed; direct record not attached |
| TC02 | `weak_signal_indoors, signal_improves_outside` | R09 | To be recorded | Representative-confirmed; direct record not attached |
| TC03 | `mobile_internet_fails, vpn_enabled, connection_works_vpn_off` | R22 | To be recorded | Representative-confirmed; direct record not attached |
| TC04 | `sim_not_shown, no_cellular_service` | R03 | To be recorded | Representative-confirmed; direct record not attached |
| TC05 | `hotspot_connection_fails, phone_itself_has_mobile_data` | R30 | To be recorded | Representative-confirmed; direct record not attached |

**Correctness metric:** correct outcomes divided by five, expressed as a percentage. Do not count an unexecuted expected outcome as a verified system result.

SWISH queries (one at a time):

```prolog
run_all_m3_tests.
run_all_32_tests.
diagnose_facts([weak_signal_indoors,signal_improves_outside]).
```

In local SWI-Prolog, launch `main.` to select the category and answer interactive questions. For the 5G category use `network_5g.`.
