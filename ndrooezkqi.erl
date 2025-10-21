-module(simple_app_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

%%%===================================================================
%%% API functions
%%%===================================================================

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

%%%===================================================================
%%% Supervisor callbacks
%%%===================================================================

init([]) ->
    RestartStrategy = one_for_one,
    MaxRestarts = 1000,
    MaxTime = 3600,

    ChildSpecs = [
        {simple_worker, 
         {simple_worker, start_link, []},
         permanent, 
         5000, 
         worker, 
         [simple_worker]}
    ],
    
    {ok, {{RestartStrategy, MaxRestarts, MaxTime}, ChildSpecs}}.

%%%===================================================================
%%% Internal functions
%%%===================================================================