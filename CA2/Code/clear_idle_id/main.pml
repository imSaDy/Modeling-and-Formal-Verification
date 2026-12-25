// Override with e.g. spin -DN=2 -DM=3 main.pml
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
// COMPENSATED also names the state recorded before sending that reply.
mtype = { NOT_STARTED, APPLIED, FAILED };
mtype = { PENDING, COMMITTING, COMMITTED, ABORTING, ABORTED };

// Service sid owns serviceState[sid], indexed by transaction ID.
typedef ServiceState {
    mtype subtransaction[M] = NOT_STARTED;
    bool terminated[M] = false;
}
ServiceState serviceState[N];

// Only the coordinator for tid writes these entries.
mtype transactionState[M] = PENDING;
bool protocolDone[M] = false;

// The channel index identifies the service. Each transaction has at most
// one outstanding request per service, so M slots suffice in each direction.
chan requests[N] = [M] of { mtype, byte };
chan replies[N]  = [M] of { mtype, byte };

// Every service receive overwrites tid. After sending a reply, the
// previous transaction ID carries no information for the next request.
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

    // P1/P10: when no process can move, every coordinator must be done.
    // The normal protocol has bounded loops and no retry transitions.
    timeout;
    for (i : 0 .. M-1) {
        assert(protocolDone[i])
    }
}
