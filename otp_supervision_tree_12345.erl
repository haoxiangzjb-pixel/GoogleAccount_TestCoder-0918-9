%% OTP Supervision Tree Example
%% This module demonstrates a complete OTP supervision tree structure

-module(otp_supervision_tree_12345).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_link/0]).

%% Application callbacks
start(_StartType, _StartArgs) ->
    start_link().

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

stop(_State) ->
    ok.

%% Supervisor callbacks
-export([init/1]).

init([]) ->
    % Define child specifications for the supervision tree
    ChildSpecs = [
        % Example worker process
        {example_worker_1, 
         {example_worker, start_link, [1]},
         permanent, 
         5000, 
         worker, 
         [example_worker]},
        
        % Another worker process
        {example_worker_2, 
         {example_worker, start_link, [2]},
         permanent, 
         5000, 
         worker, 
         [example_worker]},
        
        % Example supervisor (for a subtree)
        {sub_supervisor,
         {sub_supervisor, start_link, []},
         permanent,
         5000,
         supervisor,
         [sub_supervisor]}
    ],
    
    % Return supervisor strategy and child specifications
    % one_for_one: if a child process terminates, only that process is restarted
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.

%% Example worker module definition (in the same file for completeness)
-behaviour(gen_server).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {id}).

%% Gen Server implementation for example worker
init([Id]) ->
    {ok, #state{id=Id}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    io:format("Worker terminating~n"),
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.