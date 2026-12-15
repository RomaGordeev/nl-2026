-module(t24_otp_demo).
-export([main/0, wait_restarted/2, stats/0]).
main() ->
    Pid = t24_actor:start(),
    io:format("actor: ~p~n", [t24_actor:call(Pid, {square, 7})]),
    t24_actor:stop(Pid),
    io:format("parallel: ~p~n", [t24_actor:parallel_squares([1,2,3,4])]),
    {ok, Sup} = t24_sup:start_link(),
    try
        Before = whereis(t24_counter),
        Mon = monitor(process, Before),
        1 = t24_counter:inc(),
        t24_counter:crash(),
        receive {'DOWN',Mon,process,Before,_} -> ok after 2000 -> error(no_down) end,
        After = wait_restarted(Before, 200),
        io:format("restarted: ~p; counter reset: ~p~n",
                  [Before =/= After, t24_counter:value()]),
        io:format("runtime: ~p~n", [stats()])
    after gen_server:stop(Sup) end,
    ok.
wait_restarted(_Before, 0) -> error(restart_timeout);
wait_restarted(Before, Tries) ->
    case whereis(t24_counter) of
        P when is_pid(P), P =/= Before -> P;
        _ -> timer:sleep(10), wait_restarted(Before, Tries - 1)
    end.
stats() ->
    #{otp => erlang:system_info(otp_release),
      schedulers => erlang:system_info(schedulers_online),
      process => process_info(self(), [memory, message_queue_len, garbage_collection]),
      total_memory => erlang:memory(total)}.
