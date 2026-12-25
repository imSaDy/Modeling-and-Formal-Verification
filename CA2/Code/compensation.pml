inline handle_compensation(s, t) {
    serviceState[s].subtransaction[t] = COMPENSATED;
    replies[s]!COMPENSATED,t
}

inline request_compensation(s, t) {
    requests[s]!COMPENSATE,t;
    replies[s]??COMPENSATED,eval(t)
}
