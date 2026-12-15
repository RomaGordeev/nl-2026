-module(t24_actor).
-export([start/0, call/2, stop/1, parallel_squares/1]).
start() -> spawn(fun loop/0).
loop() ->
    receive
        {From, Ref, {square, X}} when is_number(X) ->
            From ! {Ref, X*X}, loop();
        stop -> ok;
        _Other -> loop()
    end.
call(Pid, Request) ->
    Ref = make_ref(),
    Pid ! {self(), Ref, Request},
    receive {Ref, Reply} -> {ok, Reply}
    after 1000 -> {error, timeout}
    end.
stop(Pid) -> Pid ! stop, ok.

%% Teaching example: bounded by input size, not a production worker pool.
parallel_squares(Numbers) ->
    Parent = self(),
    Jobs = [begin
        Ref = make_ref(),
        {Pid, Mon} = spawn_monitor(fun() -> Parent ! {Ref, X*X} end),
        {Ref, Pid, Mon}
    end || X <- Numbers],
    [collect(Job) || Job <- Jobs].
collect({Ref, Pid, Mon}) ->
    receive
        {Ref, Value} -> erlang:demonitor(Mon, [flush]), Value;
        {'DOWN', Mon, process, Pid, Reason} -> erlang:error({worker_failed, Reason})
    after 2000 -> exit(Pid, kill), erlang:demonitor(Mon, [flush]),
                  erlang:error(worker_timeout)
    end.
