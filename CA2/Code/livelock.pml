// Optional P11 variant. Run instead of main.pml with N >= 2.
// A failed attempt leaves the effect APPLIED. Repeated failures can
// keep both parties active forever without finishing recovery.
#define RETRY_DEMO

inline handle_compensation(s, t) {
    if
    :: serviceState[s].subtransaction[t] = COMPENSATED ->
        replies[s]!COMPENSATED,t
    :: replies[s]!FAILURE,t
    fi
}

inline request_compensation(s, t) {
    do
    :: requests[s]!COMPENSATE,t ->
        if
        :: replies[s]??COMPENSATED,eval(t) -> break
        :: replies[s]??FAILURE,eval(t) -> skip
        fi
    od
}

#include "main.pml"
