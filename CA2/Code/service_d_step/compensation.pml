inline handle_compensation(sid, tid) {
    serviceState[sid].subtransaction[tid] = COMPENSATED;
    replies[sid]!COMPENSATED,tid
}

inline request_compensation(sid, tid) {
    requests[sid]!COMPENSATE,tid;
    replies[sid]??COMPENSATED,eval(tid)
}
