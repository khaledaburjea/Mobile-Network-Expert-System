% Milestone 3: Mobile Network Connectivity Fault Diagnosis Expert System
% 32 provisional diagnostic categories (R01-R32).
% Expert review: NOT YET COMPLETED. No real expert quotations are claimed.
% Run SWISH query: run_all_m3_tests.
% Run interactive in a local SWI-Prolog terminal: main.

:- use_module(library(lists)).
:- use_module(library(readutil)).

rule_count(32).

% rule(ID, Label, PositiveEvidence, Recommendation).
rule(1, 'Airplane mode active', [airplane_mode], 'Disable airplane mode and allow the phone to register on the network.').
rule(2, 'Mobile data switched off', [mobile_data_off], 'Enable mobile data and retest.').
rule(3, 'SIM not detected', [sim_not_detected], 'Power off the phone; check SIM placement or request provider assessment.').
rule(4, 'SIM locked', [sim_locked], 'Use the valid SIM PIN or approved PUK recovery procedure.').
rule(5, 'Service plan inactive', [plan_inactive], 'Check data-plan activation with the service provider.').
rule(6, 'Data allowance exhausted', [data_exhausted], 'Check data balance and plan status.').
rule(7, 'Provider outage reported', [outage_reported], 'Check official service advisories and retest later.').
rule(8, 'No local mobile coverage', [no_signal,coverage_absent], 'Compare another location and verify service coverage.').
rule(9, 'Weak indoor cellular signal', [weak_signal,indoor_only], 'Retest near a window or outdoors and compare signal quality.').
rule(10, 'Weak signal at multiple locations', [weak_signal,multiple_locations], 'Compare another device or SIM, then consult the provider.').
rule(11, 'Mobile network registration problem', [no_service,sim_detected], 'Restart device and check network selection.').
rule(12, 'Manual operator selection mismatch', [manual_network,no_service], 'Consider automatic network selection.').
rule(13, 'APN missing', [apn_missing], 'Verify and restore the operator-approved APN settings.').
rule(14, 'APN incorrect', [apn_incorrect], 'Restore correct operator-approved APN settings.').
rule(15, 'Roaming disabled while abroad', [abroad,roaming_off], 'Review roaming eligibility and charges before enabling mobile-data roaming.').
rule(16, 'Roaming service unavailable', [abroad,roaming_on,no_service], 'Contact the provider regarding roaming eligibility and partners.').
rule(17, 'Unsupported preferred mobile network mode', [legacy_only,data_unavailable], 'Choose an appropriate supported network mode.').
rule(18, '5G not available locally', [prefer_5g,no_5g_coverage], 'Try an available 4G/LTE mode if supported.').
rule(19, 'Device-specific mobile-data problem', [other_device_works,data_unavailable], 'Check phone settings, OS and SIM operation.').
rule(20, 'Possible SIM-related fault', [sim_fails_other_phone,data_unavailable], 'Ask the provider to check the SIM and account.').
rule(21, 'Temporary device session problem', [fixed_after_restart], 'Monitor whether the problem recurs.').
rule(22, 'VPN interference', [vpn_on,works_vpn_off], 'Check VPN settings or consult the VPN administrator.').
rule(23, 'Private DNS configuration issue', [private_dns_on,works_dns_off], 'Verify DNS settings or restore automatic mode.').
rule(24, 'Specific application issue', [one_app_only,other_apps_work], 'Investigate the affected application; overall mobile data may be functional.').
rule(25, 'Wi-Fi issue mistaken for mobile data', [wifi_on,only_wifi_fails], 'Turn off Wi-Fi to isolate the cellular-data connection.').
rule(26, 'Peak-hour network congestion suspected', [slow_data,peak_hours_only], 'Compare throughput off-peak and in another area.').
rule(27, 'Slow data associated with weak signal', [slow_data,weak_signal], 'Retest where cellular signal is stronger.').
rule(28, 'Location-specific speed issue', [slow_data,one_location_only], 'Compare speed in another area and report a persistent problem.').
rule(29, 'Background data restricted', [background_only,data_saver_on], 'Check background-data permission and data-saver mode.').
rule(30, 'Mobile hotspot configuration problem', [hotspot_fails,phone_data_works], 'Check hotspot settings and the connected device.').
rule(31, 'Network mode fallback', [speed_drop,fallback_3g], 'Review current coverage and preferred network mode.').
rule(32, 'Intermittent fault with insufficient evidence', [intermittent,none_confirmed], 'Log times and locations and escalate for technical investigation.').

% R13 improvement (NEW in M3): symptoms suggest an APN check, NOT proof of an APN fault.
% Avoid implying that normal calls and good signal establish the APN as the cause.
rule(13, 'Possible APN configuration issue - requires verification',
     [mobile_data_not_working,signal_available,calls_working,mobile_data_enabled],
     'Check the APN against official operator settings; also rule out account or data-service restrictions.').

% Select the most specific matching evidence set, then the lowest rule ID.
% This prevents a single weak_signal fact from superseding a stronger two-fact diagnosis.
matching_candidate(Facts, Id, Label, Advice, Conditions, Specificity) :-
    rule(Id,Label,Conditions,Advice),
    forall(member(Condition,Conditions),memberchk(Condition,Facts)),
    length(Conditions,Specificity).

best_match(Facts, Id, Label, Advice, Conditions) :-
    findall(Key-result(I,L,A,C),
        ( matching_candidate(Facts,I,L,A,C,Score), Key is -Score*1000+I ),
        Candidates),
    Candidates \= [],
    keysort(Candidates, [_-result(Id,Label,Advice,Conditions)|_]).

diagnose(Facts, Id, Label, Advice, Conditions) :-
    best_match(Facts,Id,Label,Advice,Conditions), !.
diagnose(_, 0, 'Insufficient evidence',
    'Gather more observations and consult a qualified telecommunications specialist.', []).

show_diagnosis(Facts) :-
    diagnose(Facts,Id,Label,Advice,Conditions),
    format('Rule: R~|~`0t~d~2+~nDiagnosis: ~w~nEvidence used: ~w~nAdvice: ~w~n',
           [Id,Label,Conditions,Advice]).

% Same three demonstrations as M2 (regression checks).
demo(1,[airplane_mode]).
demo(2,[slow_data,peak_hours_only]).
demo(3,[abroad,roaming_off]).
run_demo(N) :- demo(N,F), format('=== ORIGINAL DEMO ~d ===~n',[N]), show_diagnosis(F).
run_all_demos :- forall(between(1,3,N),(run_demo(N),nl)).

% Five NEW M3 evaluation inputs. Labels below are proposed reference hypotheses,
% NOT statements from Eng. Moawya Mohammed; they must be checked with him.
test_case(1,[mobile_data_not_working,signal_available,calls_working,mobile_data_enabled],13).
test_case(2,[weak_signal,indoor_only],9).
test_case(3,[vpn_on,works_vpn_off],22).
test_case(4,[sim_not_detected],3).
test_case(5,[hotspot_fails,phone_data_works],30).

run_m3_test(N) :-
    test_case(N,Facts,ProvisionalReferenceId),
    diagnose(Facts,ActualId,Label,Advice,Used),
    format('=== NEW TEST CASE ~d ===~nEvidence: ~w~nProposed reference rule: R~d (NOT expert-validated)~n',
           [N,Facts,ProvisionalReferenceId]),
    format('System rule: R~d~nSystem diagnosis: ~w~nMatched evidence: ~w~nAdvice: ~w~n',
           [ActualId,Label,Used,Advice]),
    ( ActualId=:=ProvisionalReferenceId -> writeln('Matches proposed reference: yes')
    ; writeln('Matches proposed reference: no') ).
run_all_m3_tests :- forall(between(1,5,N),(run_m3_test(N),nl)).

% This summarizes agreement with *provisional* labels only.
% It is NOT measured clinical/engineering accuracy or expert agreement.
provisional_agreement(Correct,Total) :-
    findall(1,(test_case(_,Facts,Expected),diagnose(Facts,Actual,_,_,_),Actual=:=Expected),Matches),
    length(Matches,Correct),
    findall(N,test_case(N,_,_),Ns),length(Ns,Total).
show_provisional_agreement :-
    provisional_agreement(C,T), Percentage is 100*C/T,
    format('Agreement with PROVISIONAL reference labels: ~d/~d (~1f%%).~n',[C,T,Percentage]),
    writeln('NOT a verified expert accuracy score.').

% Optional interactive questions for a locally installed SWI-Prolog terminal.
% SWISH may not support user_input for this workflow; use run_all_m3_tests instead.
question(airplane_mode,'Is airplane mode enabled?').
question(mobile_data_off,'Is mobile data switched off?').
question(sim_not_detected,'Is the SIM not detected?').
question(weak_signal,'Is the cellular signal weak?').
question(indoor_only,'Does weak signal occur only inside buildings?').
question(mobile_data_not_working,'Does mobile internet fail to work?').
question(signal_available,'Does the phone show cellular signal?').
question(calls_working,'Can the phone make or receive calls?').
question(mobile_data_enabled,'Is mobile data enabled?').
question(vpn_on,'Is a VPN enabled?').
question(works_vpn_off,'Does mobile internet work after disabling VPN?').
question(hotspot_fails,'Does mobile hotspot fail?').
question(phone_data_works,'Does mobile data work on the phone itself?').

read_answer(Answer) :-
    read_line_to_string(user_input,Raw),
    ( Raw == end_of_file -> Answer = no
    ; normalize_space(string(Normal),Raw), string_lower(Normal,Lower),
      ( memberchk(Lower,["y","yes"]) -> Answer=yes ; Answer=no ) ).
collect_answers([],[]).
collect_answers([C|Cs],Facts) :-
    question(C,Q),format('~w (y/n): ',[Q]),read_answer(A),
    collect_answers(Cs,Rest),
    ( A==yes -> Facts=[C|Rest] ; Facts=Rest ).
main :-
    writeln('Educational Mobile Network Expert System (provisional rule base)'),
    findall(C,question(C,_),Questions),
    collect_answers(Questions,Facts),nl,show_diagnosis(Facts).
