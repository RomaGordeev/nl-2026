-module(t24_sup).
-behaviour(supervisor).
-export([start_link/0, init/1]).
start_link() -> supervisor:start_link({local, ?MODULE}, ?MODULE, []).
init([]) ->
    Flags = #{strategy => one_for_one, intensity => 3, period => 5},
    Counter = #{id => counter, start => {t24_counter,start_link,[]},
                restart => permanent, shutdown => 5000,
                type => worker, modules => [t24_counter]},
    {ok, {Flags, [Counter]}}.
