-module(t24_data).
-export([main/0, wrap/1, parse_int/1, divide/2, collections/0,
         map_pairs/1, file_roundtrip/1, console/0, user/1]).
-export_type([result/1]).
-import(lists, [reverse/1]).
-define(DEFAULT_NAME, <<"guest">>).
-record(user, {name = ?DEFAULT_NAME}). % Classic tuple-based record.

-type result(T) :: {ok, T} | {error, term()}.
-spec wrap(T) -> result(T).
wrap(Value) -> {ok, Value}.

-spec parse_int(binary()) -> result(integer()).
parse_int(Bin) ->
    try binary_to_integer(Bin) of
        N -> {ok, N}
    catch
        error:badarg -> {error, not_an_integer}
    end.

-spec divide(number(), number()) -> result(float()).
divide(_, B) when B == 0 -> {error, zero_division};
divide(A, B) -> {ok, A / B}.

collections() ->
    List = [1,2,3],
    Map0 = #{count => 1},
    Map1 = Map0#{count := 2, label => demo},
    Set = sets:from_list([1,1,2]),
    Array = array:set(0, hello, array:new()),
    Queue = queue:in(work, queue:new()),
    #{squares => lists:map(fun(X) -> X*X end, List),
      sum => lists:foldl(fun(X,A) -> X+A end, 0, List),
      reversed => reverse(List), original_map => Map0, updated_map => Map1,
      set_size => sets:size(Set), array_first => array:get(0, Array),
      queue_head => queue:peek(Queue), pairs => map_pairs(Map1)}.

map_pairs(Map) -> lists:sort(map_pairs(maps:iterator(Map), [])).
map_pairs(Iterator, Acc) ->
    case maps:next(Iterator) of
        none -> Acc;
        {Key, Value, Next} -> map_pairs(Next, [{Key,Value}|Acc])
    end.

file_roundtrip(Path) ->
    Data = unicode:characters_to_binary("Команда 24\n"),
    case file:write_file(Path, Data) of
        ok -> file:read_file(Path);
        {error, Reason} -> {error, Reason}
    end.

console() ->
    case io:get_line("Name: ") of
        eof -> {error, eof};
        {error, Reason} -> {error, Reason};
        Name -> io:format("Hello, ~ts", [Name])
    end.

user(Name) -> U = #user{name = Name}, U#user.name.

main() ->
    io:format("collections: ~p~n", [collections()]),
    io:format("parse: ~p / ~p~n", [parse_int(<<"42">>), parse_int(<<"x">>)]),
    io:format("division: ~p~n", [divide(7, 0)]),
    io:format("record: ~p~n", [user(<<"team24">>)]),
    ok.
