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

// The channel index identifies the service. Each transaction has at most
// one outstanding request per service, so M slots suffice in each direction.
chan requests[N] = [M] of { mtype, byte };
chan replies[N]  = [M] of { mtype, byte };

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
}
