-module(t24_basics).
-export([main/0, terms/0, classify/1, sum/1, scale/1, flow/1, scope/1]).

main() ->
    io:format("terms: ~p~n", [terms()]),
    io:format("sum: ~p~n", [sum([1,2,3])]),
    Twice = scale(2),
    io:format("closure: ~p~n", [Twice(21)]),
    io:format("flow: ~p~n", [flow(4)]),
    io:format("scope: ~p~n", [scope({ok, 7})]),
    ok.

terms() ->
    X = 42,
    X = 42, % This matches; X = 43 would raise badmatch.
    {ok, N} = {ok, X},
    [H|T] = [1,2,3],
    #{value := V} = #{value => N},
    #{integer => X, float => 7 / 2, quotient => 7 div 2,
      remainder => 7 rem 2, numeric_equal => (1 == 1.0),
      exact_equal => (1 =:= 1.0), head => H, tail => T,
      matched => V, converted => integer_to_binary(N),
      parsed => binary_to_integer(<<"42">>),
      tuple => {ok,N}, list => [1,ok], binary => <<1,2,3>>}.

classify(0) -> zero;
classify(N) when is_integer(N), N > 0 -> positive;
classify(_) -> other.

sum(List) -> sum(List, 0).
sum([], Acc) -> Acc;
sum([H|T], Acc) -> sum(T, Acc + H).

scale(K) -> fun(X) -> K * X end.

flow(N) when is_integer(N) ->
    Label = case N rem 2 of 0 -> even; _ -> odd end,
    Sign = if N > 0 -> positive; N == 0 -> zero; true -> negative end,
    Squares = [X*X || X <- lists:seq(1, N), X rem 2 == 0],
    Block = begin A = N + 1, A * 2 end,
    {Label, Sign, Squares, Block}.

scope(Result) ->
    % N is local to its branch; bind the whole case result instead.
    Value = case Result of {ok, N} -> N; _ -> 0 end,
    Value + 1.
