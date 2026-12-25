# CA2 • State-space analysis

[Results, percentage changes and links to all logs](results.md) · [Baseline](../../Code/baseline/main.pml)

## Reproduce the experiment

From the repository root, run `python3 CA2/Code/analyze.py`. The runner builds in a temporary directory, runs one search at a time and saves the command lines with each log. To repeat only the independent tests, use `python3 CA2/Code/analyze.py service idle`. The script refreshes the comparison tables from the logs.

In SpinRCP, refresh the IFM_CA2 project with **F5**, expand the desired folder and activate its entry file. Use **Spin → Verification → Advanced Options → Extra verifier generation options** for N and M only. Each directory includes its own Promela dependencies.

| Variant | File under Code | Generation options |
|---|---|---|
| Baseline | [baseline/main.pml](../../Code/baseline/main.pml) | `-DN=3 -DM=2` |
| Service only | [service_d_step/main.pml](../../Code/service_d_step/main.pml) | `-DN=3 -DM=2` |
| Clear idle ID only | [clear_idle_id/main.pml](../../Code/clear_idle_id/main.pml) | `-DN=3 -DM=2` |
| Service retry cycle | [service_d_step/livelock.pml](../../Code/service_d_step/livelock.pml) | `-DN=2 -DM=1` |
| Idle ID retry cycle | [clear_idle_id/livelock.pml](../../Code/clear_idle_id/livelock.pml) | `-DN=2 -DM=1` |

The original experiment logs retain the commands used before the folders were separated. For a new run, select the matching folder above instead of passing optimization flags. The analysis script does this automatically.

Use exhaustive storage and partial order reduction. The runner sets a 2,048 MB verifier limit, depth 10,000 and initial hash width 22. SPIN may expand the hash table during a search. The logs show the exact flags. Different GUI defaults can change memory use and timing.

* **Safety** checks assertions, invalid end states and empty queues at valid termination (`-q`). At global quiescence, every transaction must be done.
* **Progress** looks for non-progress cycles (`-l`) without weak fairness. The normal protocol bounds every coordinator's sends and every service action consumes a request. Together with the completion checks, this rules out unfinished executions in the configurations fully checked. A progress label alone cannot establish per-transaction completion.
* **Fault test** runs separately for each optimization. Compare the [service log](retry-service-A-progress.txt) and [trace](retry-service-trace.txt) with the [idle ID log](retry-idle-A-progress.txt) and [trace](retry-idle-trace.txt).

## What changes in the model?

1. **Service termination checks.** A `d_step` groups the duplicate-termination assertion, outcome check and update of the termination flag. Only the owning service writes that flag. Its transaction has already reached a stable decision. The receive and ACK send remain separate, and the nondeterministic execution choices remain outside the block.
2. **Clear the idle service ID.** Each service remembers the ID from its last receive. Once the reply has been sent, that value is dead. Every next request overwrites it before use. The optimized service sends the original ID and resets its private copy to zero in one atomic block. A blocked send retains the ID. An idle service now has one representation regardless of the previous customer. With M = 1 the ID is already zero, so this change alone cannot distinguish fewer IDs.

The changes preserve message boundaries, transaction IDs in messages, per-transaction records, channel capacities, recovery order and assertions. No process can read another service's private ID here. A property about exact step counts or a service's previous client would require a different analysis. Matching verification outcomes alone would not prove equivalence.


## Reading the baseline results

* **Service count.** Holding M at one, the safety search stores 433, 3,476 and 29,598 states as N grows from two to four. Extra services add more possible failure positions and recovery paths. Even a skipped service takes part in termination.
* **Transaction count.** At N = 2, increasing M from one to two raises stored states from 433 to 143,094. Each coordinator has an independent phase, and requests and replies for different transactions can coexist in each shared service's queues. Channel capacity also scales with M.
* **Comparing the two.** From A, one more service multiplies the count by about 8, while one more transaction multiplies it by about 330. These ratios describe this model and these settings.
* **Vector versus state count.** C and E both use 140-byte safety vectors. C stores 29,598 states and E stores 5,305,866. Vector size measures the representation of one configuration. The number of reachable configurations depends on how the values can change together.
* **Transitions versus states.** Different schedules can reach a state already seen. In E, the safety search counts 5,305,866 new states and 4,726,006 matches, yielding 10,031,872 transitions. The progress search also counts revisits during cycle detection, so use its reported transitions directly.

## Results and limits

In E, grouping service checks alone reduced stored safety states by **73.37%**. Clearing idle IDs alone reduced them by **33.22%**.

Both optimizations completed the safety and progress checks for E. The baseline completed A–E. Both baseline F searches exhausted the 2,048 MB limit. Their counts are partial and cannot establish correctness. The [tables](results.md) exclude incomplete runs from percentage comparisons.
