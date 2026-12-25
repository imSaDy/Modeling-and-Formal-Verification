proctype Service(byte sid) {
    byte tid;

end_idle: // P1
    do
    :: requests[sid]?EXECUTE,tid ->
        check_execution(sid, tid);
        if
        :: serviceState[sid].subtransaction[tid] = APPLIED ->
            send_reply(sid, tid, SUCCESS)
        :: serviceState[sid].subtransaction[tid] = FAILED ->
            send_reply(sid, tid, FAILURE)
        fi
    :: requests[sid]?COMPENSATE,tid ->
        check_compensation(sid, tid);
        handle_compensation(sid, tid)
    :: requests[sid]?TERMINATE,tid ->
        assert(!serviceState[sid].terminated[tid]); // P8.3
        check_outcome(sid, tid); // P8.2
        serviceState[sid].terminated[tid] = true;
        send_reply(sid, tid, ACK)
    od
}
