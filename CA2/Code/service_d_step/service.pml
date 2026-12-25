proctype Service(byte sid) {
    byte tid;

    // An idle shared service is a valid end state when all clients finish.
end_idle:
    do
    :: requests[sid]?EXECUTE,tid ->
        check_execution(sid, tid);
        if
        :: serviceState[sid].subtransaction[tid] = APPLIED ->
            replies[sid]!SUCCESS,tid
        :: serviceState[sid].subtransaction[tid] = FAILED ->
            replies[sid]!FAILURE,tid
        fi
    :: requests[sid]?COMPENSATE,tid ->
        check_compensation(sid, tid);
        handle_compensation(sid, tid)
    :: requests[sid]?TERMINATE,tid ->
        d_step {
            assert(!serviceState[sid].terminated[tid]); // P8.3
            check_outcome(sid, tid);
            serviceState[sid].terminated[tid] = true;
        };
        replies[sid]!ACK,tid
    od
}
