// Service checks run before changing the subtransaction state.
// The state only moves from NOT_STARTED to FAILED or APPLIED, and
// from APPLIED to COMPENSATED, so it also records prior attempts.
inline check_execution(s, t) {
    d_step {
        byte earlier;
        assert(!serviceState[s].terminated[t]);                    // P8
        assert(serviceState[s].subtransaction[t] == NOT_STARTED); // P7
        assert(transactionState[t] == PENDING);                   // P5
        for (earlier : 0 .. s-1) {
            assert(serviceState[earlier].subtransaction[t] == APPLIED)
        };
    }
}

inline check_compensation(s, t) {
    d_step {
        byte later;
        assert(!serviceState[s].terminated[t]);                // P8
        assert(serviceState[s].subtransaction[t] == APPLIED); // P4, P7
        assert(transactionState[t] == ABORTING);             // P6
        for (later : s+1 .. N-1) {
            assert(serviceState[later].subtransaction[t] != APPLIED)
        };
    }
}

// P2 and P3 at the decision, and again for each service at termination (P8).
inline check_outcome(s, t) {
    assert((transactionState[t] == COMMITTED &&
            serviceState[s].subtransaction[t] == APPLIED) ||
           (transactionState[t] == ABORTED &&
            serviceState[s].subtransaction[t] != APPLIED))
}

inline check_decision(t) {
    d_step {
        byte i;
        for (i : 0 .. N-1) {
            check_outcome(i, t)
        };
    }
}
