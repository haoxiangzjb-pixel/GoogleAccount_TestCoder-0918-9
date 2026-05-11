-module(gen_server_state_1c4f2082c95044da21de0d2640166ba0).
-behaviour(gen_server).

%% API
-export([start_link/0, get_state/1, update_state/3, stop/1]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {
    data = #{} :: map(),
    created_at :: erlang:timestamp()
}).

%%====================================================================
%% API functions
%%====================================================================

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

get_state(Pid) ->
    gen_server:call(Pid, get_state).

update_state(Pid, Key, Value) ->
    gen_server:call(Pid, {update_state, Key, Value}).

stop(Pid) ->
    gen_server:stop(Pid).

%%====================================================================
%% gen_server callbacks
%%====================================================================

init([]) ->
    State = #state{
        data = #{},
        created_at = erlang:timestamp()
    },
    {ok, State}.

handle_call(get_state, _From, State) ->
    {reply, {ok, State#state.data}, State};

handle_call({update_state, Key, Value}, _From, State) ->
    NewData = maps:put(Key, Value, State#state.data),
    NewState = State#state{data = NewData},
    {reply, ok, NewState};

handle_call(_Request, _From, State) ->
    {reply, {error, unknown_request}, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.
