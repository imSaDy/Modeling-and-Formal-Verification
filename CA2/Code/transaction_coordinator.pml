proctype TransactionCoordinator(byte tid) {
    byte sid = 0;

    // sid counts successful steps. Select only our own replies, even
    // when another transaction's reply is at the head of the queue.
    do
    :: sid < N ->
        requests[sid]!EXECUTE,tid;
        if
        :: replies[sid]??SUCCESS,eval(tid) -> sid++
        :: replies[sid]??FAILURE,eval(tid) ->
            // Undo the successful prefix in reverse order.
            do
            :: sid > 0 ->
                sid--;
                requests[sid]!COMPENSATE,tid;
                replies[sid]??COMPENSATED,eval(tid)
            :: else -> break
            od;
            break
        fi
    :: else -> break
    od;

    // Notify even the services skipped after a failure.
    for (sid : 0 .. N-1) {
        requests[sid]!TERMINATE,tid
    }
    for (sid : 0 .. N-1) {
        replies[sid]??ACK,eval(tid)
    }
}
