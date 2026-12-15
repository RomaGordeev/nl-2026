-module(t24_counter).
-behaviour(gen_server).
-export([start_link/0, inc/0, value/0, crash/0]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).
start_link() -> gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).
inc() -> gen_server:call(?MODULE, inc).
value() -> gen_server:call(?MODULE, value).
crash() -> gen_server:cast(?MODULE, crash).
init([]) -> {ok, 0}.
handle_call(inc, _From, N) -> {reply, N + 1, N + 1};
handle_call(value, _From, N) -> {reply, N, N};
handle_call(_Request, _From, N) -> {reply, {error, unknown_request}, N}.
handle_cast(crash, _N) -> erlang:error(demo_crash);
handle_cast(_Message, N) -> {noreply, N}.
handle_info(_Message, N) -> {noreply, N}.
terminate(_Reason, _N) -> ok.
code_change(_OldVsn, N, _Extra) -> {ok, N}.
