// P11
#define RETRY_DEMO

// P11
inline handle_compensation(sid, tid) {
    if
    :: serviceState[sid].subtransaction[tid] = COMPENSATED ->
        send_reply(sid, tid, COMPENSATED)
    :: send_reply(sid, tid, FAILURE)
    fi
}

inline request_compensation(sid, tid) {
    do
    :: requests[sid]!COMPENSATE,tid ->
        if
        :: replies[sid]??COMPENSATED,eval(tid) -> break
        :: replies[sid]??FAILURE,eval(tid) -> skip
        fi
    od
}

#include "main.pml"
