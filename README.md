# Mobile Network Connectivity Expert System

**Jadara University · Expert Systems (501451) · Team project**

A small, educational SWI-Prolog expert system for preliminary 4G/5G mobile connectivity troubleshooting. Users select a general problem category and answer relevant Yes/No checks; the system infers possible causes from a knowledge base of **32 rules**, explains supporting evidence, and recommends next steps.

**Team:** Khaled Aburjea (Leader), Ahmad Aburjea, Rashid Al-Qawasmeh, Ibrahim Abualhayjaa.  
**Domain expert:** Eng. Moawya Mohammed, telecommunications engineer at Zain. This project is an independent academic prototype, not a Zain product and not connected to operator systems.

## Getting started

### SWISH (online)
1. Open <https://swish.swi-prolog.org/> and create a **Program**.
2. Paste `src/mobile_network_expert.pl` into the Program editor.
3. In **Query**, run `run_all_m3_tests.` for five reference comparisons or `run_all_32_tests.` for 32 regression examples.
4. To test a chosen observation set, query `diagnose_facts([weak_signal_indoors,signal_improves_outside]).`.

### Local SWI-Prolog (adaptive questions)

```bash
swipl -q -s src/mobile_network_expert.pl -g main -t halt
```

Choose a category such as `data.` or `network_5g.` (trailing dot is required by the interactive term reader), then answer `y` or `n` when prompted. The command-line `main.` experience is not guaranteed to accept interactive replies inside SWISH; use local SWI-Prolog for that flow.

### Unit tests

```bash
swipl -q -s tests/prolog_tests.pl -g run_tests -t halt
swipl -q -s src/mobile_network_expert.pl -g run_all_m3_tests -t halt
swipl -q -s src/mobile_network_expert.pl -g run_all_32_tests -t halt
```

GitHub Actions runs these tests automatically on push/PR once the repository is uploaded.

### Browser-based demo

Open `tools/offline_diagnostic_tester.html` locally. This is an independent reference interface for experimenting with adaptive questions, **not** an execution of Prolog and not a substitute for the `.pl` file.

## Repository layout

- `src/` — main improved Prolog program (release 4.1)
- `tests/` — automatic Prolog tests, five reference cases and verification template
- `docs/milestone-01/` — topic, team, expert, related work and architecture
- `docs/milestone-02/` — original 32-rule knowledge base and first prototype
- `docs/milestone-03/` — comparison, reference agreement and improvements
- `tools/` — independent offline browser demo
- `evidence/` — directory for authentic screenshots and permitted expert records
- `archive/` — previous code versions for change history

## New interactive SWISH evidence (4 December 2026)

Five authentic `main.` runs and an academic evidence report are included in `evidence/milestone-03/` and `docs/milestone-03/Milestone_03_Observed_Tests_and_Improvements.docx`. These runs output R11, R17, R20, R02 and R26, **not** the earlier predefined M3 five-case set. Expert-versus-system accuracy for these new interactive cases requires five explicit expert reference labels; see the report.

## New interactive SWISH evidence (4 December 2026)

Five authentic `main.` runs and an academic evidence report are included in `evidence/milestone-03/` and `docs/milestone-03/Milestone_03_Observed_Tests_and_Improvements.docx`. These runs output R11, R17, R20, R02 and R26, **not** the earlier predefined M3 five-case set. Expert-versus-system accuracy for these new interactive cases requires five explicit expert reference labels; see the report.

## New interactive SWISH evidence (4 December 2026)

Five authentic `main.` runs and an academic evidence report are included in `evidence/milestone-03/` and `docs/milestone-03/Milestone_03_Observed_Tests_and_Improvements.docx`. These runs output R11, R17, R20, R02 and R26, **not** the earlier predefined M3 five-case set. Expert-versus-system accuracy for these new interactive cases requires five explicit expert reference labels; see the report.

## New interactive SWISH evidence (4 December 2026)

Five authentic `main.` runs and an academic evidence report are included in `evidence/milestone-03/` and `docs/milestone-03/Milestone_03_Observed_Tests_and_Improvements.docx`. These runs output R11, R17, R20, R02 and R26, **not** the earlier predefined M3 five-case set. Expert-versus-system accuracy for these new interactive cases requires five explicit expert reference labels; see the report.

## Testing integrity

The five selected reference labels were reported by the project representative as consistent with the expert's opinion; direct expert transcripts were **not** provided. Independent reference-rule checks and proposed outcomes must not be described as proof of SWI-Prolog execution. Actual Prolog outputs, environment details, and dated expert confirmation should be added to `evidence/` as they become available.

The system offers plausible troubleshooting hypotheses, not operator-grade diagnostics. No third-party telecom logs, proprietary systems or subscriber data are used. The repo is best kept **private** during course review, despite team permission to share.

## Source and licensing

This academic code is shared for the team project with all member permissions reported by the group. No open-source license has been selected; do not treat this as granting general reuse rights. For the classic expert-system reference in milestone 1, verify the instructor's Chapter 3 alignment before external publication.
