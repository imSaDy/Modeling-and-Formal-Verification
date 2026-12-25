proctype Service(byte sid) {
    byte tid;

    // An idle shared service is a valid end state when all clients finish.
end_idle:
    do
    :: requests[sid]?EXECUTE,tid ->
        if
        :: replies[sid]!SUCCESS,tid
        :: replies[sid]!FAILURE,tid
        fi
    :: requests[sid]?COMPENSATE,tid ->
        replies[sid]!COMPENSATED,tid
    :: requests[sid]?TERMINATE,tid ->
        replies[sid]!ACK,tid
    od
}
