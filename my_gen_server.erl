-module(my_gen_server).
-behaviour(gen_server).

%% API
-export([start_link/0, stop/1, get_state/1, update_state/2]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {value = 0}).

%%%===================================================================
%%% API
%%%===================================================================

start_link() ->
    gen_server:start_link(?MODULE, [], []).

stop(Pid) ->
    gen_server:stop(Pid).

get_state(Pid) ->
    gen_server:call(Pid, get_state).

update_state(Pid, NewValue) ->
    gen_server:cast(Pid, {update_state, NewValue}).

%%%===================================================================
%%% gen_server callbacks
%%%===================================================================

init([]) ->
    {ok, #state{}}.

handle_call(get_state, _From, State) ->
    {reply, State#state.value, State}.

handle_cast({update_state, NewValue}, State) ->
    {noreply, State#state{value = NewValue}}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.