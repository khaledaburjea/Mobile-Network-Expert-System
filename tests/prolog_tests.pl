% SWI-Prolog plunit suite for the release candidate.
% Run from repository root: swipl -q -s tests/prolog_tests.pl -g run_tests -t halt
:- use_module(library(plunit)).
:- ensure_loaded('../src/mobile_network_expert.pl').

:- begin_tests(mobile_network_expert).

test(rule_count) :- rule_count(32).
test(unique_rule_ids) :- findall(Id,diag_rule(Id,_,_,_),All),sort(All,Unique),length(Unique,32).
test(category_network_5g) :- category(network_5g,_,_).
test(no_unquoted_5g_dependency) :- category(network_5g,_,Ids),member(18,Ids).
test(all_reference_cases) :- forall(m3_case(_,_,Facts,Expected),diagnose(Facts,Expected,_,_,_)).
test(all_32_regressions) :- forall(example(N,Facts),diagnose(Facts,N,_,_,_)).
test(apn_confirmation_preferred) :- diagnose([mobile_internet_fails,signal_visible,calls_work,data_enabled,other_services_work,apn_differs_official],14,_,_,_).
test(no_evidence) :- diagnose([],0,_,_,_).

:- end_tests(mobile_network_expert).
