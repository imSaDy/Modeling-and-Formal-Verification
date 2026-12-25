// P11
#define RETRY_DEMO

// P11
inline handle_compensation(sid, tid) {
    if
    :: serviceState[sid].subtransaction[tid] = COMPENSATED ->
        replies[sid]!COMPENSATED,tid
    :: replies[sid]!FAILURE,tid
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
