-module(t24_otp_tests).
-include_lib("eunit/include/eunit.hrl").
actor_test() ->
    P = t24_actor:start(),
    try ?assertEqual({ok,49}, t24_actor:call(P, {square,7}))
    after t24_actor:stop(P) end.
parallel_test() -> ?assertEqual([1,4,9], t24_actor:parallel_squares([1,2,3])).
restart_test() ->
    {ok, Sup} = t24_sup:start_link(),
    try
        Before = whereis(t24_counter),
        Mon = monitor(process, Before),
        ?assertEqual(1, t24_counter:inc()),
        t24_counter:crash(),
        receive {'DOWN',Mon,process,Before,_} -> ok after 2000 -> error(no_down) end,
        After = t24_otp_demo:wait_restarted(Before, 200),
        ?assert(Before =/= After),
        ?assertEqual(0, t24_counter:value())
    after gen_server:stop(Sup) end.
packet_test() -> ?assertEqual({1,2,<<"Hi">>}, t24_specific:packet()).
maybe_success_test() -> ?assertEqual({ok,43}, t24_specific:maybe_add(<<"42">>)).
maybe_failure_test() ->
    ?assertEqual({error,not_an_integer}, t24_specific:maybe_add(<<"x">>)).
