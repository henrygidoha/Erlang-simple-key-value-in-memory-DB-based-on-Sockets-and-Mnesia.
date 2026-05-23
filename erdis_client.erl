-module(erdis_client).
-export([client_set/2,client_get/1,client_delete/1,client_keys/0,client_size/0,client_exists/1]).

client_eval(Str) ->
    {ok, Socket} = gen_tcp:connect("localhost", 10101, [binary, {packet,4 }]),
    ok = gen_tcp:send(Socket, term_to_binary(Str)),
    receive
        {tcp, Socket, Bin} ->
            io:format("Client received binary: ~p~n", [Bin]),
            Val = binary_to_term(Bin),
            io:format("Client received value: ~p~n", [Val]),
            gen_tcp:close(Socket),
            Val
    end.

client_set(Key, Value) ->
    Str = lists:concat(["set ", Key, " ", Value]),
    client_eval(Str).

client_get(Key) ->
    Str = lists:concat(["get ", Key]),
    client_eval(Str).

client_delete(Key) ->
    Str = lists:concat(["delete ", Key]),
    client_eval(Str).

client_keys() ->
    Str = "keys",
    client_eval(Str).

client_size() ->
    Str = "size",
    client_eval(Str).

client_exists(Key) ->    
    Str = lists:concat(["exists ", Key]),
    client_eval(Str).