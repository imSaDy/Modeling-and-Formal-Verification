proctype TransactionCoordinator(byte tid) {
    byte sid = 0;
    bool acknowledged[N] = false;

    // sid counts successful steps. Select only our own replies, even
    // when another transaction's reply is at the head of the queue.
    do
    :: sid < N ->
        requests[sid]!EXECUTE,tid;
        if
        :: replies[sid]??SUCCESS,eval(tid) -> sid++
        :: replies[sid]??FAILURE,eval(tid) ->
            transactionState[tid] = ABORTING;
            // Undo the successful prefix in reverse order.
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

    // Notify even the services skipped after a failure.
    for (sid : 0 .. N-1) {
        assert(transactionState[tid] == COMMITTED ||
               transactionState[tid] == ABORTED); // P8.1
        requests[sid]!TERMINATE,tid
    }
    for (sid : 0 .. N-1) {
        replies[sid]??ACK,eval(tid);
        acknowledged[sid] = true
    };

    skip; // Keep the preceding loop's exit outside d_step.
    // P8.5
    d_step {
        for (sid : 0 .. N-1) {
            assert(acknowledged[sid])
        };
    };
progress_completed:
    protocolDone[tid] = true
}
