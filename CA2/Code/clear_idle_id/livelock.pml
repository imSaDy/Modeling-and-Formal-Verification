// Optional P11 variant. Run instead of main.pml with N >= 2.
// A failed attempt leaves the effect APPLIED. Repeated failures can
// keep both parties active forever without finishing recovery.
#define RETRY_DEMO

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
