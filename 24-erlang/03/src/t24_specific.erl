-module(t24_specific).
-export([packet/0, maybe_add/1]).
packet() ->
    <<Tag:8, Len:16, Body:Len/binary>> = <<1,0,2,72,105>>,
    {Tag, Len, Body}.
maybe_add(Bin) ->
    maybe
        {ok, N} ?= t24_data:parse_int(Bin),
        {ok, N + 1}
    end.
