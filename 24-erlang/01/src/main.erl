%% Standalone file for an online runner that calls main:start/0.
-module(main).
-export([start/0]).
start() ->
    X = 42,
    {ok, N} = {ok, X},
    io:format("OTP ~s; answer ~p; squares ~p~n",
              [erlang:system_info(otp_release), N,
               [I*I || I <- [1,2,3,4], I rem 2 == 0]]).
