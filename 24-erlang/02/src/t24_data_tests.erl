-module(t24_data_tests).
-include_lib("eunit/include/eunit.hrl").
wrap_test() -> ?assertEqual({ok,42}, t24_data:wrap(42)).
parse_test() -> ?assertEqual({ok,42}, t24_data:parse_int(<<"42">>)).
bad_input_test() -> ?assertMatch({error,_}, t24_data:parse_int(<<"x">>)).
zero_test() -> ?assertEqual({error,zero_division}, t24_data:divide(1, 0)).
float_zero_test() -> ?assertEqual({error,zero_division}, t24_data:divide(1, 0.0)).
exception_test() -> assert_invalid_integer(<<"x">>).
assert_invalid_integer(Bin) -> ?assertError(badarg, binary_to_integer(Bin)).
collections_test() ->
    C = t24_data:collections(),
    ?assertEqual([1,4,9], maps:get(squares,C)),
    ?assertEqual(2, maps:get(set_size,C)),
    ?assertEqual(#{count=>1}, maps:get(original_map,C)).
iterator_test() -> ?assertEqual([{a,1},{b,2}], t24_data:map_pairs(#{b=>2,a=>1})).
file_test() ->
    Base = case os:getenv("TMPDIR") of false -> "."; Dir -> Dir end,
    Path = filename:join(Base, "t24_" ++ integer_to_list(erlang:unique_integer([positive]))),
    try
        {ok, Bin} = t24_data:file_roundtrip(Path),
        ?assertEqual(unicode:characters_to_binary("Команда 24\n"), Bin)
    after file:delete(Path) end.
