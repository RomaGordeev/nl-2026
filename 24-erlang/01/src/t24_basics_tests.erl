-module(t24_basics_tests).
-include_lib("eunit/include/eunit.hrl").
sum_test() -> ?assertEqual(6, t24_basics:sum([1,2,3])).
empty_test() -> ?assertEqual(0, t24_basics:sum([])).
closure_test() -> F = t24_basics:scale(2), ?assertEqual(42, F(21)).
matching_test() -> ?assertEqual(positive, t24_basics:classify(3)).
flow_test() -> ?assertEqual({even,positive,[4,16],10}, t24_basics:flow(4)).
scope_test() -> ?assertEqual(1, t24_basics:scope(error)).
