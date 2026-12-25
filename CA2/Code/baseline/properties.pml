// Service checks run before changing the subtransaction state.
// The state only moves from NOT_STARTED to FAILED or APPLIED, and
// from APPLIED to COMPENSATED, so it also records prior attempts.
inline check_execution(sid, tid) {
    d_step {
        byte earlier;
        assert(!serviceState[sid].terminated[tid]);                    // P8.4
        assert(serviceState[sid].subtransaction[tid] == NOT_STARTED); // P7
        
        assert(transactionState[tid] == PENDING);                   // P5
        for (earlier : 0 .. sid-1) {
            assert(serviceState[earlier].subtransaction[tid] == APPLIED)
        };
    }
}

inline check_compensation(sid, tid) {
    d_step {
        byte later;
        assert(!serviceState[sid].terminated[tid]);                // P8.4
        assert(serviceState[sid].subtransaction[tid] == APPLIED); // P4, P7
        
        assert(transactionState[tid] == ABORTING);             // P6
        for (later : sid+1 .. N-1) {
            assert(serviceState[later].subtransaction[tid] != APPLIED)
        };
    }
}

// P2 and P3 at the decision, and again for each service at termination (P8.2).
inline check_outcome(sid, tid) {
    if
    :: transactionState[tid] == COMMITTED ->
        assert(serviceState[sid].subtransaction[tid] == APPLIED) // P2
    :: transactionState[tid] == ABORTED ->
        assert(serviceState[sid].subtransaction[tid] != APPLIED) // P3
    :: else -> assert(false) // A final decision is required.
    fi
}

inline check_decision(tid) {
    d_step {
        byte i;
        for (i : 0 .. N-1) {
            check_outcome(i, tid)
        };
    }
}
