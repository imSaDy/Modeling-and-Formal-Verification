proctype Service(byte sid) {
    byte tid;

    // An idle shared service is a valid end state when all clients finish.
end_idle:
    do
    :: requests[sid]?EXECUTE,tid ->
        if
        :: serviceState[sid].subtransaction[tid] = APPLIED ->
            replies[sid]!SUCCESS,tid
        :: serviceState[sid].subtransaction[tid] = FAILED ->
            replies[sid]!FAILURE,tid
        fi
    :: requests[sid]?COMPENSATE,tid ->
        serviceState[sid].subtransaction[tid] = COMPENSATED;
        replies[sid]!COMPENSATED,tid
    :: requests[sid]?TERMINATE,tid ->
        serviceState[sid].terminated[tid] = true;
        replies[sid]!ACK,tid
    od
}
