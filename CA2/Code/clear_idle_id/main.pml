#ifndef N
#define N 3
#endif
#ifndef M
#define M 2
#endif
#if N < 1 || M < 1
#error N and M must be positive
#endif

mtype = { EXECUTE, SUCCESS, FAILURE, COMPENSATE, COMPENSATED, TERMINATE, ACK };
mtype = { NOT_STARTED, APPLIED, FAILED };
mtype = { PENDING, COMMITTING, COMMITTED, ABORTING, ABORTED };

typedef ServiceState {
    mtype subtransaction[M] = NOT_STARTED;
    bool terminated[M] = false;
}
ServiceState serviceState[N];

mtype transactionState[M] = PENDING;
bool protocolDone[M] = false;

chan requests[N] = [M] of { mtype, byte };
chan replies[N]  = [M] of { mtype, byte };

inline send_reply(sid, tid, result) {
    atomic { replies[sid]!result,tid; tid = 0 }
}

#include "properties.pml"
#ifndef RETRY_DEMO
#include "compensation.pml"
#endif
#include "service.pml"
#include "transaction_coordinator.pml"

init {
    byte i;
    atomic {
        for (i : 0 .. N-1) {
            run Service(i)
        }
        for (i : 0 .. M-1) {
            run TransactionCoordinator(i)
        }
    }

    // P1, P10
    timeout;
    for (i : 0 .. M-1) {
        assert(protocolDone[i])
    }
}
