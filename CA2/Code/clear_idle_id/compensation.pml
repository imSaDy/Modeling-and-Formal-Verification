inline handle_compensation(sid, tid) {
    serviceState[sid].subtransaction[tid] = COMPENSATED;
    send_reply(sid, tid, COMPENSATED)
}

inline request_compensation(sid, tid) {
    requests[sid]!COMPENSATE,tid;
    replies[sid]??COMPENSATED,eval(tid)
}
