proctype TransactionCoordinator(byte tid) {
    byte sid = 0;
    bool acknowledged[N] = false;

    do
    :: sid < N ->
        requests[sid]!EXECUTE,tid;
        if
        :: replies[sid]??SUCCESS,eval(tid) -> sid++
        :: replies[sid]??FAILURE,eval(tid) ->
            transactionState[tid] = ABORTING;
            do
            :: sid > 0 ->
                sid--;
                request_compensation(sid, tid)
            :: else -> break
            od;
            transactionState[tid] = ABORTED;
            break
        fi
    :: else ->
        transactionState[tid] = COMMITTING;
        transactionState[tid] = COMMITTED;
        break
    od;

    check_decision(tid);

    for (sid : 0 .. N-1) {
        assert(transactionState[tid] == COMMITTED ||
               transactionState[tid] == ABORTED); // P8.1
        requests[sid]!TERMINATE,tid
    }
    for (sid : 0 .. N-1) {
        replies[sid]??ACK,eval(tid);
        acknowledged[sid] = true
    };

    skip;
    // P8.5
    d_step {
        for (sid : 0 .. N-1) {
            assert(acknowledged[sid])
        };
    };
progress_completed: // P10, P11
    protocolDone[tid] = true // P8.5, P10
}
