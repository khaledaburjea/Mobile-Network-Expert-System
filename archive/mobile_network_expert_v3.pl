/*
  Jadara University - Expert Systems (501451)
  Mobile Network Connectivity Fault Diagnosis Expert System - Milestone 3
  32 PROVISIONAL symptom / observable-check rules.
  Technical reference diagnoses are user-confirmed, but rule wording and
  implementation still require expert review. Not connected to Zain systems.

  SWISH queries (no console input needed):
      run_all_m3_tests.
      run_all_32_tests.
      diagnose_case(1).
      diagnose_facts([mobile_internet_fails,signal_visible,calls_work,
                      data_enabled,other_services_work]).
      show_questions.
  Local SWI-Prolog terminal interactive: main.
*/
:- use_module(library(lists)).
:- use_module(library(readutil)).

% diag_rule(ID, Diagnosis, Required observable evidence, Advice).
% Facts are observations or results of checks, NOT diagnostic labels.
diag_rule(1, 'Airplane mode prevents cellular connectivity',
 [airplane_on,no_cellular_service],
 'Disable airplane mode and wait for network registration.').
diag_rule(2, 'Mobile data setting is disabled',
 [data_disabled,mobile_internet_fails],
 'Enable mobile data and test again.').
diag_rule(3, 'SIM is not detected by the handset',
 [sim_not_shown,no_cellular_service],
 'Restart the phone and check the SIM safely; seek provider support if needed.').
diag_rule(4, 'SIM PIN or PUK lock',
 [sim_pin_prompt,no_cellular_service],
 'Use the correct SIM PIN or the official PUK recovery process.').
diag_rule(5, 'Data plan may be inactive',
 [mobile_internet_fails,provider_says_plan_inactive],
 'Verify plan activation and eligibility with the provider.').
diag_rule(6, 'Data allowance may be exhausted',
 [mobile_internet_fails,provider_says_allowance_empty],
 'Check remaining data and plan terms with the provider.').
diag_rule(7, 'Possible provider service outage',
 [multiple_users_affected,provider_outage_notice],
 'Check official service advisories and retry once service is restored.').
diag_rule(8, 'No cellular coverage in this location',
 [no_signal_here,signal_returns_elsewhere],
 'Check coverage at another location and contact the provider if persistent.').
diag_rule(9, 'Weak cellular signal inside buildings',
 [weak_signal_indoors,signal_improves_outside],
 'Compare reception outdoors or near a window.').
diag_rule(10, 'Persistent weak signal across locations',
 [weak_signal_indoors,weak_signal_outdoors,weak_signal_elsewhere],
 'Compare another handset/SIM and contact the provider.').
diag_rule(11, 'Possible network registration issue',
 [sim_visible,no_cellular_service,automatic_selection_on],
 'Restart the device and verify network registration status.').
diag_rule(12, 'Manual operator selection mismatch',
 [manual_operator_selected,no_cellular_service],
 'Try automatic operator selection, if appropriate.').
diag_rule(13, 'Possible APN configuration issue (verification required)',
 [mobile_internet_fails,signal_visible,calls_work,data_enabled,other_services_work],
 'Compare APN settings with official provider instructions; also check account restrictions.').
diag_rule(14, 'Incorrect APN setting confirmed by comparison',
 [mobile_internet_fails,apn_differs_official,signal_visible],
 'Restore the operator-approved APN settings and retest.').
diag_rule(15, 'Mobile data roaming is switched off abroad',
 [outside_home_country,mobile_internet_fails,roaming_setting_off],
 'Check roaming eligibility and costs before enabling data roaming.').
diag_rule(16, 'Roaming registration or eligibility problem',
 [outside_home_country,no_cellular_service,roaming_setting_on],
 'Ask the provider to verify roaming eligibility and supported partners.').
diag_rule(17, 'Preferred network mode may be unsuitable',
 [mobile_internet_fails,network_mode_legacy_only,other_services_work],
 'Try a supported automatic network mode after checking device capabilities.').
diag_rule(18, '5G unavailable at current location',
 [phone_supports_5g,phone_uses_4g,provider_5g_unavailable_here],
 'Use available 4G/LTE and verify local 5G coverage.').
diag_rule(19, 'Likely device-specific connectivity issue',
 [mobile_internet_fails,same_sim_works_other_phone],
 'Check the phone settings, updates, and network configuration.').
diag_rule(20, 'Possible SIM or account issue',
 [mobile_internet_fails,same_sim_fails_other_phone,other_sim_works_here],
 'Request a provider check of the SIM and subscription.').
diag_rule(21, 'Temporary device connectivity issue',
 [mobile_internet_fails_before_restart,works_after_restart],
 'Monitor recurrence and record the frequency of failures.').
diag_rule(22, 'Possible VPN interference',
 [mobile_internet_fails,vpn_enabled,connection_works_vpn_off],
 'Review VPN configuration or contact the VPN administrator.').
diag_rule(23, 'Possible Private DNS configuration issue',
 [websites_fail,private_dns_custom,websites_work_dns_auto],
 'Review Private DNS settings; restore the appropriate configuration.').
diag_rule(24, 'Problem limited to one application',
 [one_app_fails,other_apps_work],
 'Investigate the affected application; cellular data may be working.').
diag_rule(25, 'Wi-Fi problem rather than cellular data',
 [wifi_connected,apps_fail_on_wifi,apps_work_on_cellular],
 'Troubleshoot Wi-Fi separately from the cellular connection.').
diag_rule(26, 'Possible peak-hour congestion',
 [slow_mobile_data,slow_only_busy_hours,normal_speed_other_hours],
 'Compare speed during other times and in other locations.').
diag_rule(27, 'Slow data associated with weak signal',
 [slow_mobile_data,weak_signal_indoors,speed_improves_stronger_signal],
 'Retest in a stronger signal area and compare performance.').
diag_rule(28, 'Location-specific slow data',
 [slow_mobile_data,slow_only_one_location,normal_speed_elsewhere],
 'Compare several locations and report persistent localized performance issues.').
diag_rule(29, 'Background data restricted by device settings',
 [background_updates_fail,data_saver_enabled,foreground_apps_work],
 'Review data saver and background data permissions.').
diag_rule(30, 'Mobile hotspot configuration or sharing issue',
 [hotspot_connection_fails,phone_itself_has_mobile_data],
 'Check hotspot settings and the receiving device; verify tethering allowance.').
diag_rule(31, 'Speed drop associated with fallback to older technology',
 [speed_drops_phone,phone_shows_3g_during_drop],
 'Review the current network mode and compare coverage at other locations.').
diag_rule(32, 'Intermittent problem needing additional evidence',
 [intermittent_failures,no_reproducible_pattern],
 'Record times, places and symptoms, then seek technical investigation.').

rule_count(N) :- findall(Id,diag_rule(Id,_,_,_),Ids),length(Ids,N).

% A rule matches only when every required observation is present.
rule_match(Facts,Id,Diagnosis,Used,Advice,Specificity) :-
    diag_rule(Id,Diagnosis,Used,Advice),
    forall(member(F,Used),memberchk(F,Facts)),
    length(Used,Specificity).

% Prefer most-specific matches, then lower rule IDs as deterministic tie-breaker.
% Both the preferred and alternative matches are reportable.
all_matches(Facts, Sorted) :-
    findall(Key-match(Id,Diagnosis,Used,Advice),
      (rule_match(Facts,Id,Diagnosis,Used,Advice,N), Key is -1000*N+Id),
      Pairs),
    keysort(Pairs,SortedPairs),
    findall(M,member(_-M,SortedPairs),Sorted).

% Status distinguishes a matched rule from insufficient evidence.
diagnose(Facts,Id,Diagnosis,Used,Advice) :-
    all_matches(Facts,[match(Id,Diagnosis,Used,Advice)|_]), !.
diagnose(_,0,'Insufficient evidence',[],
 'More observations or expert assessment are required; no confirmed cause.').

show_diagnosis(Facts) :-
    diagnose(Facts,Id,Diagnosis,Used,Advice),
    format('Rule R~|~`0t~d~2+~nDiagnosis: ~w~n', [Id,Diagnosis]),
    format('Supporting observations: ~w~nRecommended next step: ~w~n',[Used,Advice]),
    all_matches(Facts,Matches),
    length(Matches,Count),
    format('Matching rules found: ~d~n',[Count]),
    (Count>1 -> writeln('Caution: multiple explanations fit; examine alternatives.') ; true).

diagnose_facts(Facts) :- show_diagnosis(Facts).

% Five NEW Milestone 3 cases. Reference IDs are user-confirmed as
% aligned with expert opinion; no fabricated interview quotes are included.
m3_case(1,'APN suspected from observable symptoms',
 [mobile_internet_fails,signal_visible,calls_work,data_enabled,other_services_work],13).
m3_case(2,'Signal improves outside building',
 [weak_signal_indoors,signal_improves_outside],9).
m3_case(3,'Connection returns when VPN disabled',
 [mobile_internet_fails,vpn_enabled,connection_works_vpn_off],22).
m3_case(4,'Phone reports SIM not detected',
 [sim_not_shown,no_cellular_service],3).
m3_case(5,'Phone data works but hotspot fails',
 [hotspot_connection_fails,phone_itself_has_mobile_data],30).

run_m3_test(N) :-
    m3_case(N,Title,Facts,ExpertRefId),
    diagnose(Facts,SystemId,Diagnosis,Used,Advice),
    format('=== CASE ~d: ~w ===~n',[N,Title]),
    format('Input observations: ~w~n',[Facts]),
    format('Expert-aligned reference: R~d~nSystem: R~d - ~w~n',[ExpertRefId,SystemId,Diagnosis]),
    format('Explanation (matched facts): ~w~nAdvice: ~w~n',[Used,Advice]),
    (ExpertRefId=:=SystemId -> writeln('Comparison: MATCH') ; writeln('Comparison: MISMATCH')),
    nl.
run_all_m3_tests :- forall(between(1,5,N),run_m3_test(N)),m3_accuracy.

m3_accuracy :-
    findall(1,(m3_case(_,_,F,E),diagnose(F,A,_,_,_),A=:=E),CorrectList),
    length(CorrectList,Correct),
    findall(N,m3_case(N,_,_,_),Cases),length(Cases,Total),
    Percent is 100*Correct/Total,
    format('Agreement with user-confirmed reference labels: ~d/~d = ~1f%%~n',
           [Correct,Total,Percent]),
    writeln('This does not independently verify expert interviews.').

% One expected rule match for every category (coverage/regression suite).
example(1,[airplane_on,no_cellular_service]).
example(2,[data_disabled,mobile_internet_fails]).
example(3,[sim_not_shown,no_cellular_service]).
example(4,[sim_pin_prompt,no_cellular_service]).
example(5,[mobile_internet_fails,provider_says_plan_inactive]).
example(6,[mobile_internet_fails,provider_says_allowance_empty]).
example(7,[multiple_users_affected,provider_outage_notice]).
example(8,[no_signal_here,signal_returns_elsewhere]).
example(9,[weak_signal_indoors,signal_improves_outside]).
example(10,[weak_signal_indoors,weak_signal_outdoors,weak_signal_elsewhere]).
example(11,[sim_visible,no_cellular_service,automatic_selection_on]).
example(12,[manual_operator_selected,no_cellular_service]).
example(13,[mobile_internet_fails,signal_visible,calls_work,data_enabled,other_services_work]).
example(14,[mobile_internet_fails,apn_differs_official,signal_visible]).
example(15,[outside_home_country,mobile_internet_fails,roaming_setting_off]).
example(16,[outside_home_country,no_cellular_service,roaming_setting_on]).
example(17,[mobile_internet_fails,network_mode_legacy_only,other_services_work]).
example(18,[phone_supports_5g,phone_uses_4g,provider_5g_unavailable_here]).
example(19,[mobile_internet_fails,same_sim_works_other_phone]).
example(20,[mobile_internet_fails,same_sim_fails_other_phone,other_sim_works_here]).
example(21,[mobile_internet_fails_before_restart,works_after_restart]).
example(22,[mobile_internet_fails,vpn_enabled,connection_works_vpn_off]).
example(23,[websites_fail,private_dns_custom,websites_work_dns_auto]).
example(24,[one_app_fails,other_apps_work]).
example(25,[wifi_connected,apps_fail_on_wifi,apps_work_on_cellular]).
example(26,[slow_mobile_data,slow_only_busy_hours,normal_speed_other_hours]).
example(27,[slow_mobile_data,weak_signal_indoors,speed_improves_stronger_signal]).
example(28,[slow_mobile_data,slow_only_one_location,normal_speed_elsewhere]).
example(29,[background_updates_fail,data_saver_enabled,foreground_apps_work]).
example(30,[hotspot_connection_fails,phone_itself_has_mobile_data]).
example(31,[speed_drops_phone,phone_shows_3g_during_drop]).
example(32,[intermittent_failures,no_reproducible_pattern]).

run_32_test(N) :-
    example(N,Facts),diagnose(Facts,Actual,_,_,_),
    (N=:=Actual -> State='PASS';State='FAIL'),
    format('R~|~`0t~d~2+: expected ~d, got ~d  ~w~n',[N,N,Actual,State]).
run_all_32_tests :-
    forall(between(1,32,N),run_32_test(N)),
    findall(N,(example(N,F),diagnose(F,A,_,_,_),A=:=N),Passing),
    length(Passing,Total),
    format('Coverage checks: ~d/32 passed.~n',[Total]).

% Questions can be displayed without console input in SWISH.
% Evidence keys correspond to observable YES responses.
question(airplane_on,'Is airplane mode ON?').
question(no_cellular_service,'Does the phone show NO cellular service?').
question(data_disabled,'Is the Mobile Data switch OFF?').
question(mobile_internet_fails,'Are mobile-data websites/apps failing to connect?').
question(sim_not_shown,'Does the phone show SIM missing or not detected?').
question(sim_pin_prompt,'Is the phone requesting a SIM PIN or PUK?').
question(provider_says_plan_inactive,'Does the provider account show an inactive plan?').
question(provider_says_allowance_empty,'Does the data balance show zero remaining allowance?').
question(multiple_users_affected,'Are other subscribers nearby reporting the same issue?').
question(provider_outage_notice,'Is there an official provider outage notice?').
question(no_signal_here,'Is no cellular signal available at this location?').
question(signal_returns_elsewhere,'Does cellular signal return at another location?').
question(weak_signal_indoors,'Is cellular reception weak inside the building?').
question(signal_improves_outside,'Does signal improve outside the building?').
question(weak_signal_outdoors,'Is the signal also weak outdoors?').
question(weak_signal_elsewhere,'Is signal weak in multiple other locations?').
question(sim_visible,'Is the SIM shown as detected in phone settings?').
question(automatic_selection_on,'Is network selection set to automatic?').
question(manual_operator_selected,'Is a particular network operator selected manually?').
question(signal_visible,'Does the phone show a cellular signal?').
question(calls_work,'Can you place or receive regular cellular calls?').
question(data_enabled,'Is the Mobile Data switch ON?').
question(other_services_work,'Are other phone services functioning normally?').
question(apn_differs_official,'After checking with official provider guidance, does the APN differ?').
question(outside_home_country,'Are you currently abroad?').
question(roaming_setting_off,'Is data roaming disabled in phone settings?').
question(roaming_setting_on,'Is data roaming enabled in phone settings?').
question(network_mode_legacy_only,'Is preferred mode restricted to an old network technology?').
question(phone_supports_5g,'Does the phone support 5G?').
question(phone_uses_4g,'Does the phone currently use 4G despite a 5G preference?').
question(provider_5g_unavailable_here,'Does the provider coverage map show no 5G at this location?').
question(same_sim_works_other_phone,'Does the same SIM work in another compatible phone?').
question(same_sim_fails_other_phone,'Does the same SIM also fail in another compatible phone?').
question(other_sim_works_here,'Does a different working SIM connect in this handset?').
question(mobile_internet_fails_before_restart,'Was mobile internet failing before restart?').
question(works_after_restart,'Did the problem stop after restarting?').
question(vpn_enabled,'Is a VPN currently enabled?').
question(connection_works_vpn_off,'Does mobile internet work when the VPN is safely disabled?').
question(websites_fail,'Do websites fail to open?').
question(private_dns_custom,'Is Private DNS set to a custom server?').
question(websites_work_dns_auto,'Do websites work with automatic DNS?').
question(one_app_fails,'Does exactly one app fail?').
question(other_apps_work,'Do other apps work normally over cellular data?').
question(wifi_connected,'Is Wi-Fi connected?').
question(apps_fail_on_wifi,'Do apps fail when using Wi-Fi?').
question(apps_work_on_cellular,'Do the same apps work when Wi-Fi is off and cellular data is used?').
question(slow_mobile_data,'Is the mobile data connection slow?').
question(slow_only_busy_hours,'Is the slowdown limited to busy hours?').
question(normal_speed_other_hours,'Does speed return to normal at other times?').
question(speed_improves_stronger_signal,'Does speed improve in a stronger signal location?').
question(slow_only_one_location,'Is the slowdown limited to one location?').
question(normal_speed_elsewhere,'Is speed normal at another location?').
question(background_updates_fail,'Do only background updates or sync fail?').
question(data_saver_enabled,'Is Data Saver enabled?').
question(foreground_apps_work,'Do foreground apps work normally?').
question(hotspot_connection_fails,'Does a connected device fail to use the phone hotspot?').
question(phone_itself_has_mobile_data,'Does the phone itself have working cellular internet?').
question(speed_drops_phone,'Does mobile-data speed suddenly fall?').
question(phone_shows_3g_during_drop,'Does the phone show 3G during the slowdown?').
question(intermittent_failures,'Does mobile service fail intermittently?').
question(no_reproducible_pattern,'Can you not identify a repeatable pattern?').

show_questions :-
    forall(question(Key,Text),format('~w : ~w~n',[Key,Text])).

% Terminal interface only; run main. in a local permitted SWI-Prolog shell.
% SWISH users can instead run the ready-made test predicates or diagnose_facts/1.
read_yesno(A) :-
    read_line_to_string(user_input,Line),
    (Line==end_of_file -> A=no
    ; normalize_space(string(Trim),Line),string_lower(Trim,Lower),
      (memberchk(Lower,["y","yes"]) -> A=yes ; A=no)).
collect_questions([],[]).
collect_questions([Key|Rest],Facts) :-
    question(Key,Text),format('~w (y/n): ',[Text]),read_yesno(A),
    collect_questions(Rest,Tail),
    (A==yes -> Facts=[Key|Tail] ; Facts=Tail).
main :-
    writeln('Mobile Connectivity Expert System - provisional teaching prototype'),
    writeln('Answer the observable questions with y or n.'),
    findall(Key,question(Key,_),Keys),
    collect_questions(Keys,Facts),nl,show_diagnosis(Facts).
