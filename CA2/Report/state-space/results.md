# SPIN state-space results

The **baseline** is the original model. **service** is the final model in `Code/service_d_step`. **idle** is the independent second optimization in `Code/clear_idle_id`. Each directory contains both `main.pml` (normal protocol) and `livelock.pml` (intentional P11 fault).

For the comparison, each verifier used a 2,048 MB limit, an initial hash width of 22, depth 10,000 and partial order reduction. Safety checks cover assertions, invalid end states and empty queues. Progress checks search for non-progress cycles without weak fairness. Completed normal checks reported zero errors.

Each case links to its full commands and output. Memory includes the hash table. Times are SPIN's elapsed seconds, excluding compilation. A zero is below its timer resolution. Rows marked incomplete or memory-limited are partial counts.

## Safety search

| Model | Case | N | M | Status | Bytes | Stored | Matched | Transitions | Depth | MB | Seconds |
|---|---|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|
| baseline | [A](#baseline-A-safety) | 2 | 1 | complete | 80 | 433 | 162 | 595 | 81 | 32.730 | 0 |
| baseline | [B](#baseline-B-safety) | 3 | 1 | complete | 116 | 3,476 | 3,240 | 6,716 | 112 | 33.022 | 0 |
| baseline | [C](#baseline-C-safety) | 4 | 1 | complete | 140 | 29,598 | 43,740 | 73,338 | 143 | 36.050 | 0.02 |
| baseline | [D](#baseline-D-safety) | 2 | 2 | complete | 96 | 143,094 | 80,150 | 223,244 | 147 | 45.815 | 0.06 |
| baseline | [E](#baseline-E-safety) | 3 | 2 | complete | 140 | 5,305,866 | 4,726,006 | 10,031,872 | 206 | 680.190 | 4.03 |
| baseline | [F](#baseline-F-safety) | 2 | 3 | memory limit | 112 | 16,545,631 | 10,482,256 | 27,027,887 | 213 | 2047.937 | 13.7 |
| service | [A](#service-A-safety) | 2 | 1 | complete | 80 | 253 | 54 | 307 | 75 | 32.730 | 0 |
| service | [B](#service-B-safety) | 3 | 1 | complete | 116 | 1,088 | 648 | 1,736 | 103 | 32.827 | 0 |
| service | [C](#service-C-safety) | 4 | 1 | complete | 140 | 5,058 | 5,130 | 10,188 | 131 | 33.218 | 0 |
| service | [D](#service-D-safety) | 2 | 2 | complete | 96 | 73,434 | 35,162 | 108,596 | 135 | 39.370 | 0.62 |
| service | [E](#service-E-safety) | 3 | 2 | complete | 140 | 1,413,132 | 1,069,876 | 2,483,008 | 188 | 205.093 | 0.94 |
| service | [F](#service-F-safety) | 2 | 3 | complete | 112 | 15,660,617 | 9,336,402 | 24,997,019 | 195 | 1946.374 | 13.4 |
| idle | [E](#idle-E-safety) | 3 | 2 | complete | 140 | 3,543,397 | 3,381,641 | 6,925,038 | 206 | 465.151 | 2.58 |

### Change from baseline

Negative values mean a reduction. Percentages use completed runs for the same case only.

| Model | Case | Stored | Transitions | Memory (MB) | Time (s) |
|---|---|---:|---:|---:|---:|
| service | A | -41.57% | -48.40% | +0.000 | +0.00 |
| service | B | -68.70% | -74.15% | -0.195 | +0.00 |
| service | C | -82.91% | -86.11% | -2.832 | -0.02 |
| service | D | -48.68% | -51.36% | -6.445 | +0.56 |
| service | E | -73.37% | -75.25% | -475.097 | -3.09 |
| idle | E | -33.22% | -30.97% | -215.039 | -1.45 |

## Progress search

| Model | Case | N | M | Status | Bytes | Stored | Matched | Transitions | Depth | MB | Seconds |
|---|---|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|
| baseline | [A](#baseline-A-progress) | 2 | 1 | complete | 88 | 862 | 1,498 | 2,789 | 149 | 32.730 | 0 |
| baseline | [B](#baseline-B-progress) | 3 | 1 | complete | 124 | 6,947 | 19,892 | 30,310 | 208 | 33.413 | 0.01 |
| baseline | [C](#baseline-C-progress) | 4 | 1 | complete | 148 | 59,190 | 234,132 | 322,914 | 267 | 39.468 | 0.1 |
| baseline | [D](#baseline-D-progress) | 2 | 2 | complete | 104 | 286,919 | 598,090 | 1,026,596 | 278 | 61.147 | 0.27 |
| baseline | [E](#baseline-E-progress) | 3 | 2 | complete | 148 | 10,620,887 | 29,434,108 | 45,342,280 | 393 | 1452.819 | 17.5 |
| baseline | [F](#baseline-F-progress) | 2 | 3 | memory limit | 120 | 16,519,644 | 36,498,531 | 69,537,707 | 366 | 2047.937 | 22.2 |
| service | [A](#service-A-progress) | 2 | 1 | complete | 88 | 502 | 706 | 1,457 | 137 | 32.730 | 0.01 |
| service | [B](#service-B-progress) | 3 | 1 | complete | 124 | 2,171 | 4,748 | 8,002 | 190 | 32.925 | 0 |
| service | [C](#service-C-progress) | 4 | 1 | complete | 148 | 10,110 | 30,612 | 45,774 | 243 | 33.804 | 0.35 |
| service | [D](#service-D-progress) | 2 | 2 | complete | 104 | 147,563 | 281,734 | 501,764 | 254 | 47.280 | 0.14 |
| service | [E](#service-E-progress) | 3 | 2 | complete | 148 | 2,832,251 | 7,068,736 | 11,306,818 | 357 | 378.237 | 4.12 |
| service | [F](#service-F-progress) | 2 | 3 | memory limit | 120 | 16,520,242 | 35,025,958 | 66,037,043 | 359 | 2047.937 | 22.6 |
| idle | [E](#idle-E-progress) | 3 | 2 | complete | 148 | 7,088,989 | 20,580,102 | 31,204,027 | 393 | 1021.862 | 11.9 |

### Change from baseline

Negative values mean a reduction. Percentages use completed runs for the same case only.

| Model | Case | Stored | Transitions | Memory (MB) | Time (s) |
|---|---|---:|---:|---:|---:|
| service | A | -41.76% | -47.76% | +0.000 | +0.01 |
| service | B | -68.75% | -73.60% | -0.488 | -0.01 |
| service | C | -82.92% | -85.82% | -5.664 | +0.25 |
| service | D | -48.57% | -51.12% | -13.867 | -0.13 |
| service | E | -73.33% | -75.06% | -1074.582 | -13.38 |
| idle | E | -33.25% | -31.18% | -430.957 | -5.60 |

## Interpretation and limits

For case E, the service model groups the deterministic termination checks and flag update in a single `d_step`. The two message operations remain separate. The decision is final and the service owns the flag. The idle model instead clears a local transaction ID immediately after sending its reply. Every new request overwrites that ID. It preserves the message and all transaction records. The checks observe neither the intermediate local steps nor an idle service's previous client.

The service model reduced stored safety states by 73.37% and the idle model by 33.22% in E. Both keep the 140-byte safety vector. All A–E baseline searches completed. In F, both baseline searches and the service progress search reached the memory limit. Their numbers are partial and do not establish correctness. The service safety search completed. No percentages are calculated against an incomplete baseline.

### Supplemental F progress check

The [additional run](#extra-F-progress) used the same final model with a 4,608 MB limit. It is excluded from the fixed-budget comparison.

| N | M | Status | Bytes | Stored | Matched | Transitions | Depth | MB | Seconds |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|
| 2 | 3 | complete | 120 | 32,007,042 | 67,832,043 | 115,350,860 | 371 | 4316.870 | 53.6 |

## P11 counterexamples

With two services and one transaction, each deliberate retry variant produced a non-progress cycle at depth 56. Service 0 succeeds, service 1 fails and compensation of service 0 can fail indefinitely. The transaction remains ABORTING. The search stops at its first counterexample.

| Model | Non-progress search | Replay |
|---|---|---|
| baseline | [Verifier](#retry-baseline-A-progress) | [Trace](#retry-baseline-trace) |
| service | [Verifier](#retry-service-A-progress) | [Trace](#retry-service-trace) |
| idle | [Verifier](#retry-idle-A-progress) | [Trace](#retry-idle-trace) |

## SPIN output

Run each command in the indicated model directory. For a replay, first run the corresponding non-progress search to generate its trail. The model paths are relative to the project, with `CA2/` corresponding to the top-level submission folder.

<a id="baseline-A-progress"></a>

### baseline-A-progress

```text
Model: CA2/Code/baseline/main.pml
$ spin -a -DN=2 -DM=1 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 88 byte, depth reached 149, errors: 0
      862 states, stored (1291 visited)
     1498 states, matched
     2789 transitions (= visited+matched)
       28 atomic steps
hash conflicts:         0 (resolved)

Stats on memory usage (in Megabytes):
    0.095       equivalent memory usage for states (stored*(State-vector + overhead))
    0.279       actual memory usage for states
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   32.730       total actual memory usage


unreached in proctype Service
        main.pml:34, state 49, "assert(0)"
        main.pml:23, state 58, "-end-"
        (2 of 58 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0 seconds
```

<a id="baseline-A-safety"></a>

### baseline-A-safety

```text
Model: CA2/Code/baseline/main.pml
$ spin -a -DN=2 -DM=1 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 80 byte, depth reached 81, errors: 0
      433 states, stored
      162 states, matched
      595 transitions (= stored+matched)
       14 atomic steps
hash conflicts:         0 (resolved)

Stats on memory usage (in Megabytes):
    0.045       equivalent memory usage for states (stored*(State-vector + overhead))
    0.279       actual memory usage for states
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   32.730       total actual memory usage


unreached in proctype Service
        main.pml:34, state 49, "assert(0)"
        main.pml:23, state 58, "-end-"
        (2 of 58 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0 seconds
```

<a id="baseline-B-progress"></a>

### baseline-B-progress

```text
Model: CA2/Code/baseline/main.pml
$ spin -a -DN=3 -DM=1 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 124 byte, depth reached 208, errors: 0
     6947 states, stored (10418 visited)
    19892 states, matched
    30310 transitions (= visited+matched)
       34 atomic steps
hash conflicts:         2 (resolved)

Stats on memory usage (in Megabytes):
    1.007       equivalent memory usage for states (stored*(State-vector + overhead))
    0.963       actual memory usage for states (compression: 95.59%)
                state-vector as stored = 117 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   33.413       total actual memory usage


unreached in proctype Service
        main.pml:34, state 49, "assert(0)"
        main.pml:23, state 58, "-end-"
        (2 of 58 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0.01 seconds
```

<a id="baseline-B-safety"></a>

### baseline-B-safety

```text
Model: CA2/Code/baseline/main.pml
$ spin -a -DN=3 -DM=1 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 116 byte, depth reached 112, errors: 0
     3476 states, stored
     3240 states, matched
     6716 transitions (= stored+matched)
       17 atomic steps
hash conflicts:         0 (resolved)

Stats on memory usage (in Megabytes):
    0.477       equivalent memory usage for states (stored*(State-vector + overhead))
    0.572       actual memory usage for states
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   33.022       total actual memory usage


unreached in proctype Service
        main.pml:34, state 49, "assert(0)"
        main.pml:23, state 58, "-end-"
        (2 of 58 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0 seconds
```

<a id="baseline-C-progress"></a>

### baseline-C-progress

```text
Model: CA2/Code/baseline/main.pml
$ spin -a -DN=4 -DM=1 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 148 byte, depth reached 267, errors: 0
    59190 states, stored (88782 visited)
   234132 states, matched
   322914 transitions (= visited+matched)
       40 atomic steps
hash conflicts:      1058 (resolved)

Stats on memory usage (in Megabytes):
    9.935       equivalent memory usage for states (stored*(State-vector + overhead))
    7.019       actual memory usage for states (compression: 70.65%)
                state-vector as stored = 96 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   39.468       total actual memory usage


unreached in proctype Service
        main.pml:34, state 49, "assert(0)"
        main.pml:23, state 58, "-end-"
        (2 of 58 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0.1 seconds
pan: rate    887820 states/second
```

<a id="baseline-C-safety"></a>

### baseline-C-safety

```text
Model: CA2/Code/baseline/main.pml
$ spin -a -DN=4 -DM=1 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 140 byte, depth reached 143, errors: 0
    29598 states, stored
    43740 states, matched
    73338 transitions (= stored+matched)
       20 atomic steps
hash conflicts:        84 (resolved)

Stats on memory usage (in Megabytes):
    4.742       equivalent memory usage for states (stored*(State-vector + overhead))
    3.600       actual memory usage for states (compression: 75.91%)
                state-vector as stored = 100 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   36.050       total actual memory usage


unreached in proctype Service
        main.pml:34, state 49, "assert(0)"
        main.pml:23, state 58, "-end-"
        (2 of 58 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0.02 seconds
pan: rate   1479900 states/second
```

<a id="baseline-D-progress"></a>

### baseline-D-progress

```text
Model: CA2/Code/baseline/main.pml
$ spin -a -DN=2 -DM=2 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 104 byte, depth reached 278, errors: 0
   286919 states, stored (428506 visited)
   598090 states, matched
  1026596 transitions (= visited+matched)
       34 atomic steps
hash conflicts:     11516 (resolved)

Stats on memory usage (in Megabytes):
   36.119       equivalent memory usage for states (stored*(State-vector + overhead))
   28.712       actual memory usage for states (compression: 79.49%)
                state-vector as stored = 77 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   61.147       total actual memory usage


unreached in proctype Service
        main.pml:34, state 49, "assert(0)"
        main.pml:23, state 58, "-end-"
        (2 of 58 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0.27 seconds
pan: rate 1587059.3 states/second
```

<a id="baseline-D-safety"></a>

### baseline-D-safety

```text
Model: CA2/Code/baseline/main.pml
$ spin -a -DN=2 -DM=2 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 96 byte, depth reached 147, errors: 0
   143094 states, stored
    80150 states, matched
   223244 transitions (= stored+matched)
       17 atomic steps
hash conflicts:       710 (resolved)

Stats on memory usage (in Megabytes):
   16.922       equivalent memory usage for states (stored*(State-vector + overhead))
   13.372       actual memory usage for states (compression: 79.02%)
                state-vector as stored = 70 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   45.815       total actual memory usage


unreached in proctype Service
        main.pml:34, state 49, "assert(0)"
        main.pml:23, state 58, "-end-"
        (2 of 58 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0.06 seconds
pan: rate   2384900 states/second
```

<a id="baseline-E-progress"></a>

### baseline-E-progress

```text
Model: CA2/Code/baseline/main.pml
$ spin -a -DN=3 -DM=2 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l
Depth=     338 States=    1e+06 Transitions= 2.36e+06 Memory=    93.765 t=     0.67 R=   1e+06
Depth=     338 States=    2e+06 Transitions= 4.76e+06 Memory=   154.800 t=     1.32 R=   2e+06
Depth=     364 States=    3e+06 Transitions= 7.14e+06 Memory=   215.835 t=     2.03 R=   1e+06
Depth=     364 States=    4e+06 Transitions= 9.52e+06 Memory=   276.870 t=     2.82 R=   1e+06
Depth=     364 States=    5e+06 Transitions= 1.19e+07 Memory=   337.905 t=      3.6 R=   1e+06
Depth=     364 States=    6e+06 Transitions= 1.43e+07 Memory=   398.940 t=     4.38 R=   1e+06
Depth=     364 States=    7e+06 Transitions= 1.66e+07 Memory=   459.976 t=     5.22 R=   1e+06
Depth=     364 States=    8e+06 Transitions=  1.9e+07 Memory=   521.011 t=     6.05 R=   1e+06
Depth=     364 States=    9e+06 Transitions= 2.14e+07 Memory=   582.046 t=     6.87 R=   1e+06
pan: resizing hashtable to -w24..  done
Depth=     364 States=    1e+07 Transitions= 2.38e+07 Memory=   767.175 t=     7.89 R=   1e+06
Depth=     367 States=  1.1e+07 Transitions=  2.7e+07 Memory=   861.022 t=     9.13 R=   1e+06
Depth=     393 States=  1.2e+07 Transitions= 3.07e+07 Memory=   981.530 t=     10.7 R=   1e+06
Depth=     393 States=  1.3e+07 Transitions= 3.44e+07 Memory=  1102.233 t=     12.4 R=   1e+06
Depth=     393 States=  1.4e+07 Transitions= 3.81e+07 Memory=  1222.448 t=     14.1 R=   1e+06
Depth=     393 States=  1.5e+07 Transitions= 4.19e+07 Memory=  1342.956 t=     15.9 R=   9e+05

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 148 byte, depth reached 393, errors: 0
 10620887 states, stored (1.59082e+07 visited)
 29434108 states, matched
 45342280 transitions (= visited+matched)
       40 atomic steps
hash conflicts:   9761330 (resolved)

Stats on memory usage (in Megabytes):
 1782.681       equivalent memory usage for states (stored*(State-vector + overhead))
 1324.528       actual memory usage for states (compression: 74.30%)
                state-vector as stored = 103 byte + 28 byte overhead
  128.000       memory used for hash table (-w24)
    0.534       memory used for DFS stack (-m10000)
 1452.819       total actual memory usage


unreached in proctype Service
        main.pml:34, state 49, "assert(0)"
        main.pml:23, state 58, "-end-"
        (2 of 58 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 17.5 seconds
pan: rate 908000.68 states/second
```

<a id="baseline-E-safety"></a>

### baseline-E-safety

```text
Model: CA2/Code/baseline/main.pml
$ spin -a -DN=3 -DM=2 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q
Depth=     193 States=    1e+06 Transitions= 1.88e+06 Memory=   154.702 t=     0.55 R=   2e+06
Depth=     206 States=    2e+06 Transitions= 3.77e+06 Memory=   276.772 t=     1.22 R=   2e+06
Depth=     206 States=    3e+06 Transitions= 5.65e+06 Memory=   398.745 t=     1.99 R=   2e+06
Depth=     206 States=    4e+06 Transitions= 7.53e+06 Memory=   520.815 t=     2.86 R=   1e+06
Depth=     206 States=    5e+06 Transitions= 9.44e+06 Memory=   642.788 t=     3.72 R=   1e+06

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 140 byte, depth reached 206, errors: 0
  5305866 states, stored
  4726006 states, matched
 10031872 transitions (= stored+matched)
       20 atomic steps
hash conflicts:   2238609 (resolved)

Stats on memory usage (in Megabytes):
  850.091       equivalent memory usage for states (stored*(State-vector + overhead))
  647.796       actual memory usage for states (compression: 76.20%)
                state-vector as stored = 100 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
  680.190       total actual memory usage


unreached in proctype Service
        main.pml:34, state 49, "assert(0)"
        main.pml:23, state 58, "-end-"
        (2 of 58 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 4.03 seconds
pan: rate 1316592.1 states/second
```

<a id="baseline-F-progress"></a>

### baseline-F-progress

```text
Model: CA2/Code/baseline/main.pml
$ spin -a -DN=2 -DM=3 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l
Depth=     354 States=    1e+06 Transitions= 1.94e+06 Memory=    89.956 t=     0.52 R=   2e+06
Depth=     354 States=    2e+06 Transitions=    4e+06 Memory=   147.183 t=     1.07 R=   2e+06
Depth=     354 States=    3e+06 Transitions= 6.04e+06 Memory=   204.409 t=     1.61 R=   2e+06
Depth=     354 States=    4e+06 Transitions= 8.08e+06 Memory=   261.636 t=      2.2 R=   2e+06
Depth=     354 States=    5e+06 Transitions= 1.03e+07 Memory=   318.862 t=     2.84 R=   2e+06
Depth=     354 States=    6e+06 Transitions= 1.24e+07 Memory=   376.187 t=     3.48 R=   2e+06
Depth=     354 States=    7e+06 Transitions= 1.45e+07 Memory=   433.413 t=     4.18 R=   2e+06
Depth=     354 States=    8e+06 Transitions= 1.66e+07 Memory=   490.640 t=     4.85 R=   2e+06
Depth=     354 States=    9e+06 Transitions= 1.88e+07 Memory=   547.866 t=     5.56 R=   2e+06
pan: resizing hashtable to -w24..  done
Depth=     354 States=    1e+07 Transitions= 2.08e+07 Memory=   729.187 t=     6.45 R=   2e+06
Depth=     354 States=  1.1e+07 Transitions=  2.3e+07 Memory=   786.413 t=     7.11 R=   2e+06
Depth=     354 States=  1.2e+07 Transitions= 2.53e+07 Memory=   843.640 t=     7.76 R=   2e+06
Depth=     354 States=  1.3e+07 Transitions= 2.73e+07 Memory=   900.866 t=     8.33 R=   2e+06
Depth=     354 States=  1.4e+07 Transitions= 2.94e+07 Memory=   958.093 t=     8.94 R=   2e+06
Depth=     354 States=  1.5e+07 Transitions= 3.15e+07 Memory=  1015.417 t=     9.62 R=   2e+06
Depth=     354 States=  1.6e+07 Transitions= 3.36e+07 Memory=  1072.644 t=     10.3 R=   2e+06
Depth=     366 States=  1.7e+07 Transitions= 3.57e+07 Memory=  1129.870 t=     10.9 R=   2e+06
Depth=     366 States=  1.8e+07 Transitions= 3.78e+07 Memory=  1187.097 t=     11.5 R=   2e+06
Depth=     366 States=  1.9e+07 Transitions= 3.99e+07 Memory=  1244.323 t=     12.2 R=   2e+06
Depth=     366 States=    2e+07 Transitions= 4.21e+07 Memory=  1301.550 t=     12.9 R=   2e+06
Depth=     366 States=  2.1e+07 Transitions= 4.41e+07 Memory=  1358.874 t=     13.6 R=   2e+06
Depth=     366 States=  2.2e+07 Transitions= 4.62e+07 Memory=  1416.101 t=     14.2 R=   2e+06
Depth=     366 States=  2.3e+07 Transitions= 4.83e+07 Memory=  1473.327 t=     14.9 R=   2e+06
Depth=     366 States=  2.4e+07 Transitions= 5.04e+07 Memory=  1530.554 t=     15.6 R=   2e+06
Depth=     366 States=  2.5e+07 Transitions= 5.26e+07 Memory=  1587.780 t=     16.3 R=   2e+06
Depth=     366 States=  2.6e+07 Transitions= 5.47e+07 Memory=  1645.007 t=     17.1 R=   2e+06
Depth=     366 States=  2.7e+07 Transitions=  5.7e+07 Memory=  1702.331 t=     17.8 R=   2e+06
Depth=     366 States=  2.8e+07 Transitions= 5.91e+07 Memory=  1759.558 t=     18.5 R=   2e+06
Depth=     366 States=  2.9e+07 Transitions= 6.12e+07 Memory=  1816.784 t=     19.3 R=   2e+06
Depth=     366 States=    3e+07 Transitions= 6.33e+07 Memory=  1874.011 t=     19.9 R=   2e+06
Depth=     366 States=  3.1e+07 Transitions= 6.54e+07 Memory=  1931.237 t=     20.7 R=   1e+06
Depth=     366 States=  3.2e+07 Transitions= 6.75e+07 Memory=  1988.464 t=     21.4 R=   1e+06
Depth=     366 States=  3.3e+07 Transitions= 6.95e+07 Memory=  2045.788 t=     22.2 R=   1e+06
pan: reached -DMEMLIM bound
        2.14742e+09 bytes used
        102400 bytes more needed
        2.14748e+09 bytes limit
hint: to reduce memory, recompile with
  -DCOLLAPSE # good, fast compression, or
  -DMA=120   # better/slower compression, or
  -DHC # hash-compaction, approximation
  -DBITSTATE # supertrace, approximation

(Spin Version 6.5.3 -- 3 November 2026)
Warning: Search not completed
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 120 byte, depth reached 366, errors: 0
 16519644 states, stored (3.30392e+07 visited)
 36498531 states, matched
 69537707 transitions (= visited+matched)
       20 atomic steps
hash conflicts:  18755972 (resolved)

Stats on memory usage (in Megabytes):
 2331.645       equivalent memory usage for states (stored*(State-vector + overhead))
 1920.264       actual memory usage for states (compression: 82.36%)
                state-vector as stored = 94 byte + 28 byte overhead
  128.000       memory used for hash table (-w24)
    0.534       memory used for DFS stack (-m10000)
 2047.937       total actual memory usage



pan: elapsed time 22.2 seconds
pan: rate 1488251.2 states/second
```

<a id="baseline-F-safety"></a>

### baseline-F-safety

```text
Model: CA2/Code/baseline/main.pml
$ spin -a -DN=2 -DM=3 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q
Depth=     207 States=    1e+06 Transitions= 1.55e+06 Memory=   146.206 t=     0.48 R=   2e+06
Depth=     207 States=    2e+06 Transitions= 3.11e+06 Memory=   260.464 t=     1.09 R=   2e+06
Depth=     207 States=    3e+06 Transitions= 4.76e+06 Memory=   374.917 t=     1.75 R=   2e+06
Depth=     207 States=    4e+06 Transitions= 6.41e+06 Memory=   489.272 t=     2.47 R=   2e+06
Depth=     207 States=    5e+06 Transitions= 8.05e+06 Memory=   603.726 t=     3.28 R=   2e+06
Depth=     207 States=    6e+06 Transitions= 9.69e+06 Memory=   718.081 t=     4.14 R=   1e+06
Depth=     207 States=    7e+06 Transitions= 1.14e+07 Memory=   832.534 t=     5.03 R=   1e+06
Depth=     207 States=    8e+06 Transitions=  1.3e+07 Memory=   946.792 t=      5.9 R=   1e+06
Depth=     207 States=    9e+06 Transitions= 1.46e+07 Memory=  1061.050 t=     6.91 R=   1e+06
pan: resizing hashtable to -w24..  done
Depth=     213 States=    1e+07 Transitions= 1.63e+07 Memory=  1299.401 t=     8.39 R=   1e+06
Depth=     213 States=  1.1e+07 Transitions= 1.79e+07 Memory=  1413.659 t=     9.09 R=   1e+06
Depth=     213 States=  1.2e+07 Transitions= 1.95e+07 Memory=  1527.917 t=     9.86 R=   1e+06
Depth=     213 States=  1.3e+07 Transitions= 2.11e+07 Memory=  1642.175 t=     10.7 R=   1e+06
Depth=     213 States=  1.4e+07 Transitions= 2.28e+07 Memory=  1756.530 t=     11.5 R=   1e+06
Depth=     213 States=  1.5e+07 Transitions= 2.45e+07 Memory=  1871.081 t=     12.3 R=   1e+06
Depth=     213 States=  1.6e+07 Transitions= 2.61e+07 Memory=  1985.534 t=     13.2 R=   1e+06
pan: reached -DMEMLIM bound
        2.14742e+09 bytes used
        102400 bytes more needed
        2.14748e+09 bytes limit
hint: to reduce memory, recompile with
  -DCOLLAPSE # good, fast compression, or
  -DMA=112   # better/slower compression, or
  -DHC # hash-compaction, approximation
  -DBITSTATE # supertrace, approximation

(Spin Version 6.5.3 -- 3 November 2026)
Warning: Search not completed
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 112 byte, depth reached 213, errors: 0
 16545631 states, stored
 10482256 states, matched
 27027887 transitions (= stored+matched)
       20 atomic steps
hash conflicts:   8796192 (resolved)

Stats on memory usage (in Megabytes):
 2209.080       equivalent memory usage for states (stored*(State-vector + overhead))
 1920.382       actual memory usage for states (compression: 86.93%)
                state-vector as stored = 94 byte + 28 byte overhead
  128.000       memory used for hash table (-w24)
    0.534       memory used for DFS stack (-m10000)
 2047.937       total actual memory usage



pan: elapsed time 13.7 seconds
pan: rate 1208592.5 states/second
```

<a id="extra-F-progress"></a>

### extra-F-progress

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=2 -DM=3 main.pml
$ gcc -O2 -DMEMLIM=4608 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l
Depth=     318 States=    1e+06 Transitions= 1.95e+06 Memory=    89.956 t=     5.97 R=   2e+05
Depth=     318 States=    2e+06 Transitions= 3.99e+06 Memory=   147.183 t=     6.52 R=   3e+05
Depth=     318 States=    3e+06 Transitions= 6.04e+06 Memory=   204.409 t=     7.11 R=   4e+05
Depth=     318 States=    4e+06 Transitions=  8.1e+06 Memory=   261.636 t=     7.69 R=   5e+05
Depth=     318 States=    5e+06 Transitions= 1.02e+07 Memory=   318.862 t=     8.32 R=   6e+05
Depth=     318 States=    6e+06 Transitions= 1.22e+07 Memory=   376.187 t=     8.95 R=   7e+05
Depth=     330 States=    7e+06 Transitions= 1.43e+07 Memory=   433.413 t=     9.58 R=   7e+05
Depth=     330 States=    8e+06 Transitions= 1.63e+07 Memory=   490.640 t=     10.3 R=   8e+05
Depth=     330 States=    9e+06 Transitions= 1.84e+07 Memory=   547.866 t=       11 R=   8e+05
pan: resizing hashtable to -w24..  done
Depth=     330 States=    1e+07 Transitions= 2.04e+07 Memory=   729.187 t=     11.9 R=   8e+05
Depth=     330 States=  1.1e+07 Transitions= 2.25e+07 Memory=   786.413 t=     12.6 R=   9e+05
Depth=     330 States=  1.2e+07 Transitions= 2.46e+07 Memory=   843.640 t=     13.3 R=   9e+05
Depth=     330 States=  1.3e+07 Transitions= 2.67e+07 Memory=   900.866 t=       14 R=   9e+05
Depth=     330 States=  1.4e+07 Transitions= 2.88e+07 Memory=   958.093 t=     14.6 R=   1e+06
Depth=     330 States=  1.5e+07 Transitions= 3.08e+07 Memory=  1015.417 t=     15.2 R=   1e+06
Depth=     330 States=  1.6e+07 Transitions= 3.27e+07 Memory=  1072.644 t=     15.8 R=   1e+06
Depth=     330 States=  1.7e+07 Transitions= 3.48e+07 Memory=  1129.870 t=     16.5 R=   1e+06
Depth=     330 States=  1.8e+07 Transitions= 3.69e+07 Memory=  1187.097 t=     17.1 R=   1e+06
Depth=     330 States=  1.9e+07 Transitions= 3.89e+07 Memory=  1244.323 t=     17.8 R=   1e+06
Depth=     330 States=    2e+07 Transitions=  4.1e+07 Memory=  1301.550 t=     18.4 R=   1e+06
Depth=     330 States=  2.1e+07 Transitions= 4.32e+07 Memory=  1358.874 t=     19.1 R=   1e+06
Depth=     330 States=  2.2e+07 Transitions= 4.52e+07 Memory=  1416.101 t=     19.8 R=   1e+06
Depth=     330 States=  2.3e+07 Transitions= 4.74e+07 Memory=  1473.327 t=     20.5 R=   1e+06
Depth=     330 States=  2.4e+07 Transitions= 4.95e+07 Memory=  1530.554 t=     21.2 R=   1e+06
Depth=     330 States=  2.5e+07 Transitions= 5.16e+07 Memory=  1587.780 t=     21.9 R=   1e+06
Depth=     330 States=  2.6e+07 Transitions= 5.38e+07 Memory=  1645.007 t=     22.7 R=   1e+06
Depth=     330 States=  2.7e+07 Transitions= 5.59e+07 Memory=  1702.331 t=     23.4 R=   1e+06
Depth=     330 States=  2.8e+07 Transitions=  5.8e+07 Memory=  1759.558 t=     24.1 R=   1e+06
Depth=     359 States=  2.9e+07 Transitions= 6.03e+07 Memory=  1834.851 t=     25.1 R=   1e+06
Depth=     359 States=    3e+07 Transitions=  6.3e+07 Memory=  1940.124 t=     26.5 R=   1e+06
Depth=     359 States=  3.1e+07 Transitions=  6.6e+07 Memory=  2046.765 t=     27.9 R=   1e+06
Depth=     359 States=  3.2e+07 Transitions=  6.9e+07 Memory=  2154.577 t=     29.6 R=   1e+06
Depth=     359 States=  3.3e+07 Transitions= 7.19e+07 Memory=  2260.144 t=     30.9 R=   1e+06
Depth=     371 States=  3.4e+07 Transitions= 7.47e+07 Memory=  2365.515 t=     32.5 R=   1e+06
pan: resizing hashtable to -w26..  done
Depth=     371 States=  3.5e+07 Transitions= 7.76e+07 Memory=  2968.042 t=     35.4 R=   1e+06
Depth=     371 States=  3.6e+07 Transitions= 8.06e+07 Memory=  3074.976 t=     36.8 R=   1e+06
Depth=     371 States=  3.7e+07 Transitions= 8.37e+07 Memory=  3184.839 t=     38.3 R=   1e+06
Depth=     371 States=  3.8e+07 Transitions= 8.67e+07 Memory=  3292.749 t=     39.7 R=   1e+06
Depth=     371 States=  3.9e+07 Transitions= 8.95e+07 Memory=  3397.144 t=       41 R=   1e+06
Depth=     371 States=    4e+07 Transitions= 9.23e+07 Memory=  3503.101 t=     42.2 R=   9e+05
Depth=     371 States=  4.1e+07 Transitions= 9.52e+07 Memory=  3609.741 t=     43.7 R=   9e+05
Depth=     371 States=  4.2e+07 Transitions= 9.82e+07 Memory=  3717.456 t=     45.2 R=   9e+05
Depth=     371 States=  4.3e+07 Transitions= 1.01e+08 Memory=  3825.269 t=     46.7 R=   9e+05
Depth=     371 States=  4.4e+07 Transitions= 1.04e+08 Memory=  3934.448 t=     48.2 R=   9e+05
Depth=     371 States=  4.5e+07 Transitions= 1.08e+08 Memory=  4043.335 t=     49.8 R=   9e+05
Depth=     371 States=  4.6e+07 Transitions= 1.11e+08 Memory=  4152.124 t=     51.3 R=   9e+05
Depth=     371 States=  4.7e+07 Transitions= 1.14e+08 Memory=  4260.815 t=     52.9 R=   9e+05

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 120 byte, depth reached 371, errors: 0
 32007042 states, stored (4.75188e+07 visited)
 67832043 states, matched
1.1535086e+08 transitions (= visited+matched)
       40 atomic steps
hash conflicts:  25162880 (resolved)

Stats on memory usage (in Megabytes):
 4517.595       equivalent memory usage for states (stored*(State-vector + overhead))
 3805.914       actual memory usage for states (compression: 84.25%)
                state-vector as stored = 97 byte + 28 byte overhead
  512.000       memory used for hash table (-w26)
    0.534       memory used for DFS stack (-m10000)
    1.582       memory lost to fragmentation
 4316.870       total actual memory usage


unreached in proctype Service
        main.pml:25, state 59, "-end-"
        (1 of 59 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 53.6 seconds
pan: rate 885718.84 states/second
```

<a id="idle-E-progress"></a>

### idle-E-progress

```text
Model: CA2/Code/clear_idle_id/main.pml
$ spin -a -DN=3 -DM=2 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l
Depth=     338 States=    1e+06 Transitions=  2.4e+06 Memory=    93.765 t=     0.67 R=   1e+06
Depth=     338 States=    2e+06 Transitions= 4.87e+06 Memory=   154.800 t=     1.35 R=   1e+06
Depth=     364 States=    3e+06 Transitions= 7.32e+06 Memory=   215.835 t=     2.14 R=   1e+06
Depth=     364 States=    4e+06 Transitions= 9.78e+06 Memory=   276.870 t=     2.86 R=   1e+06
Depth=     364 States=    5e+06 Transitions= 1.22e+07 Memory=   337.905 t=     3.64 R=   1e+06
Depth=     364 States=    6e+06 Transitions= 1.46e+07 Memory=   398.940 t=     4.39 R=   1e+06
Depth=     364 States=    7e+06 Transitions= 1.71e+07 Memory=   459.976 t=     5.25 R=   1e+06
Depth=     367 States=    8e+06 Transitions=  2.1e+07 Memory=   580.093 t=      6.9 R=   1e+06
Depth=     393 States=    9e+06 Transitions= 2.49e+07 Memory=   701.187 t=     8.91 R=   1e+06
pan: resizing hashtable to -w24..  done
Depth=     393 States=    1e+07 Transitions= 2.87e+07 Memory=   946.081 t=     10.8 R=   9e+05

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 148 byte, depth reached 393, errors: 0
  7088989 states, stored (1.06239e+07 visited)
 20580102 states, matched
 31204027 transitions (= visited+matched)
       40 atomic steps
hash conflicts:   7894965 (resolved)

Stats on memory usage (in Megabytes):
 1189.863       equivalent memory usage for states (stored*(State-vector + overhead))
  893.480       actual memory usage for states (compression: 75.09%)
                state-vector as stored = 104 byte + 28 byte overhead
  128.000       memory used for hash table (-w24)
    0.534       memory used for DFS stack (-m10000)
 1021.862       total actual memory usage


unreached in proctype Service
        main.pml:34, state 58, "assert(0)"
        main.pml:23, state 70, "-end-"
        (2 of 70 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 11.9 seconds
pan: rate 892017.21 states/second
```

<a id="idle-E-safety"></a>

### idle-E-safety

```text
Model: CA2/Code/clear_idle_id/main.pml
$ spin -a -DN=3 -DM=2 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q
Depth=     193 States=    1e+06 Transitions= 1.94e+06 Memory=   154.702 t=     0.66 R=   2e+06
Depth=     206 States=    2e+06 Transitions=  3.9e+06 Memory=   276.772 t=     1.39 R=   1e+06
Depth=     206 States=    3e+06 Transitions= 5.84e+06 Memory=   398.843 t=     2.14 R=   1e+06

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 140 byte, depth reached 206, errors: 0
  3543397 states, stored
  3381641 states, matched
  6925038 transitions (= stored+matched)
       20 atomic steps
hash conflicts:   1050540 (resolved)

Stats on memory usage (in Megabytes):
  567.713       equivalent memory usage for states (stored*(State-vector + overhead))
  432.715       actual memory usage for states (compression: 76.22%)
                state-vector as stored = 100 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
  465.151       total actual memory usage


unreached in proctype Service
        main.pml:34, state 58, "assert(0)"
        main.pml:23, state 70, "-end-"
        (2 of 70 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 2.58 seconds
pan: rate 1373409.7 states/second
```

<a id="retry-baseline-A-progress"></a>

### retry-baseline-A-progress

```text
Model: CA2/Code/baseline/livelock.pml
$ spin -a -DN=2 -DM=1 livelock.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l
pan:1: non-progress cycle (at depth 56)
pan: wrote livelock.pml.trail

(Spin Version 6.5.3 -- 3 November 2026)
Warning: Search not completed
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 88 byte, depth reached 132, errors: 1
      285 states, stored (543 visited)
      470 states, matched
     1013 transitions (= visited+matched)
       14 atomic steps
hash conflicts:         0 (resolved)

Stats on memory usage (in Megabytes):
    0.032       equivalent memory usage for states (stored*(State-vector + overhead))
    0.277       actual memory usage for states
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   32.730       total actual memory usage



pan: elapsed time 0 seconds
```

<a id="retry-baseline-trace"></a>

### retry-baseline-trace

```text
Model: CA2/Code/baseline/livelock.pml
$ spin -t -r -s -DN=2 -DM=1 livelock.pml
starting claim 3
spin: couldn't find claim 3 (ignored)
 20:    proc  3 (TransactionCoordinator:1) transaction_coordinator.pml:7 Send EXECUTE,0 -> queue 1 (requests[0])
 22:    proc  1 (Service:1) service.pml:6 Recv EXECUTE,0        <- queue 1 (requests[0])
 28:    proc  1 (Service:1) service.pml:10 Send SUCCESS,0       -> queue 3 (replies[0])
 30:    proc  3 (TransactionCoordinator:1) transaction_coordinator.pml:9 Recv SUCCESS,0 <- queue 3 (replies[0])
 36:    proc  3 (TransactionCoordinator:1) transaction_coordinator.pml:7 Send EXECUTE,0 -> queue 2 (requests[1])
 38:    proc  2 (Service:1) service.pml:6 Recv EXECUTE,0        <- queue 2 (requests[1])
 44:    proc  2 (Service:1) service.pml:12 Send FAILURE,0       -> queue 4 (replies[1])
 46:    proc  3 (TransactionCoordinator:1) transaction_coordinator.pml:10 Recv FAILURE,0        <- queue 4 (replies[1])
 52:    proc  3 (TransactionCoordinator:1) livelock.pml:15 Send COMPENSATE,0    -> queue 1 (requests[0])
 54:    proc  1 (Service:1) service.pml:14 Recv COMPENSATE,0    <- queue 1 (requests[0])
      <<<<<START OF CYCLE>>>>>
 58:    proc  1 (Service:1) livelock.pml:9 Send FAILURE,0       -> queue 3 (replies[0])
 60:    proc  3 (TransactionCoordinator:1) livelock.pml:18 Recv FAILURE,0       <- queue 3 (replies[0])
 64:    proc  3 (TransactionCoordinator:1) livelock.pml:15 Send COMPENSATE,0    -> queue 1 (requests[0])
 66:    proc  1 (Service:1) service.pml:14 Recv COMPENSATE,0    <- queue 1 (requests[0])
spin: trail ends after 68 steps
#processes: 4
                serviceState[0].subtransaction[0] = APPLIED
                serviceState[0].terminated[0] = 0
                serviceState[1].subtransaction[0] = FAILED
                serviceState[1].terminated[0] = 0
                transactionState[0] = ABORTING
                protocolDone[0] = 0
                queue 1 (requests[0]):
                queue 2 (requests[1]):
                queue 3 (replies[0]):
                queue 4 (replies[1]):
 68:    proc  3 (TransactionCoordinator:1) livelock.pml:16 (state 14)
 68:    proc  2 (Service:1) service.pml:5 (state 58) <valid end state>
 68:    proc  1 (Service:1) livelock.pml:5 (state 44)
 68:    proc  0 (:init::1) main.pml:46 (state 20)
4 processes created
```

<a id="retry-idle-A-progress"></a>

### retry-idle-A-progress

```text
Model: CA2/Code/clear_idle_id/livelock.pml
$ spin -a -DN=2 -DM=1 livelock.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l
pan:1: non-progress cycle (at depth 56)
pan: wrote livelock.pml.trail

(Spin Version 6.5.3 -- 3 November 2026)
Warning: Search not completed
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 88 byte, depth reached 132, errors: 1
      285 states, stored (543 visited)
      470 states, matched
     1013 transitions (= visited+matched)
       14 atomic steps
hash conflicts:         0 (resolved)

Stats on memory usage (in Megabytes):
    0.032       equivalent memory usage for states (stored*(State-vector + overhead))
    0.275       actual memory usage for states
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   32.730       total actual memory usage



pan: elapsed time 0 seconds
```

<a id="retry-idle-trace"></a>

### retry-idle-trace

```text
Model: CA2/Code/clear_idle_id/livelock.pml
$ spin -t -r -s -DN=2 -DM=1 livelock.pml
starting claim 3
spin: couldn't find claim 3 (ignored)
 20:    proc  3 (TransactionCoordinator:1) transaction_coordinator.pml:7 Send EXECUTE,0 -> queue 1 (requests[0])
 22:    proc  1 (Service:1) service.pml:6 Recv EXECUTE,0        <- queue 1 (requests[0])
 28:    proc  1 (Service:1) main.pml:28 Send SUCCESS,0  -> queue 3 (replies[0])
 30:    proc  3 (TransactionCoordinator:1) transaction_coordinator.pml:9 Recv SUCCESS,0 <- queue 3 (replies[0])
 36:    proc  3 (TransactionCoordinator:1) transaction_coordinator.pml:7 Send EXECUTE,0 -> queue 2 (requests[1])
 38:    proc  2 (Service:1) service.pml:6 Recv EXECUTE,0        <- queue 2 (requests[1])
 44:    proc  2 (Service:1) main.pml:28 Send FAILURE,0  -> queue 4 (replies[1])
 46:    proc  3 (TransactionCoordinator:1) transaction_coordinator.pml:10 Recv FAILURE,0        <- queue 4 (replies[1])
 52:    proc  3 (TransactionCoordinator:1) livelock.pml:15 Send COMPENSATE,0    -> queue 1 (requests[0])
 54:    proc  1 (Service:1) service.pml:14 Recv COMPENSATE,0    <- queue 1 (requests[0])
      <<<<<START OF CYCLE>>>>>
 58:    proc  1 (Service:1) main.pml:28 Send FAILURE,0  -> queue 3 (replies[0])
 60:    proc  3 (TransactionCoordinator:1) livelock.pml:18 Recv FAILURE,0       <- queue 3 (replies[0])
 64:    proc  3 (TransactionCoordinator:1) livelock.pml:15 Send COMPENSATE,0    -> queue 1 (requests[0])
 66:    proc  1 (Service:1) service.pml:14 Recv COMPENSATE,0    <- queue 1 (requests[0])
spin: trail ends after 68 steps
#processes: 4
                serviceState[0].subtransaction[0] = APPLIED
                serviceState[0].terminated[0] = 0
                serviceState[1].subtransaction[0] = FAILED
                serviceState[1].terminated[0] = 0
                transactionState[0] = ABORTING
                protocolDone[0] = 0
                queue 1 (requests[0]):
                queue 2 (requests[1]):
                queue 3 (replies[0]):
                queue 4 (replies[1]):
 68:    proc  3 (TransactionCoordinator:1) livelock.pml:16 (state 14)
 68:    proc  2 (Service:1) service.pml:5 (state 73) <valid end state>
 68:    proc  1 (Service:1) livelock.pml:5 (state 56)
 68:    proc  0 (:init::1) main.pml:50 (state 20)
4 processes created
```

<a id="retry-service-A-progress"></a>

### retry-service-A-progress

```text
Model: CA2/Code/service_d_step/livelock.pml
$ spin -a -DN=2 -DM=1 livelock.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l
pan:1: non-progress cycle (at depth 56)
pan: wrote livelock.pml.trail

(Spin Version 6.5.3 -- 3 November 2026)
Warning: Search not completed
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 88 byte, depth reached 120, errors: 1
      165 states, stored (303 visited)
      206 states, matched
      509 transitions (= visited+matched)
       14 atomic steps
hash conflicts:         0 (resolved)

Stats on memory usage (in Megabytes):
    0.018       equivalent memory usage for states (stored*(State-vector + overhead))
    0.279       actual memory usage for states
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   32.730       total actual memory usage



pan: elapsed time 0 seconds
```

<a id="retry-service-trace"></a>

### retry-service-trace

```text
Model: CA2/Code/service_d_step/livelock.pml
$ spin -t -r -s -DN=2 -DM=1 livelock.pml
starting claim 3
spin: couldn't find claim 3 (ignored)
 20:    proc  3 (TransactionCoordinator:1) transaction_coordinator.pml:7 Send EXECUTE,0 -> queue 1 (requests[0])
 22:    proc  1 (Service:1) service.pml:6 Recv EXECUTE,0        <- queue 1 (requests[0])
 28:    proc  1 (Service:1) service.pml:10 Send SUCCESS,0       -> queue 3 (replies[0])
 30:    proc  3 (TransactionCoordinator:1) transaction_coordinator.pml:9 Recv SUCCESS,0 <- queue 3 (replies[0])
 36:    proc  3 (TransactionCoordinator:1) transaction_coordinator.pml:7 Send EXECUTE,0 -> queue 2 (requests[1])
 38:    proc  2 (Service:1) service.pml:6 Recv EXECUTE,0        <- queue 2 (requests[1])
 44:    proc  2 (Service:1) service.pml:12 Send FAILURE,0       -> queue 4 (replies[1])
 46:    proc  3 (TransactionCoordinator:1) transaction_coordinator.pml:10 Recv FAILURE,0        <- queue 4 (replies[1])
 52:    proc  3 (TransactionCoordinator:1) livelock.pml:15 Send COMPENSATE,0    -> queue 1 (requests[0])
 54:    proc  1 (Service:1) service.pml:14 Recv COMPENSATE,0    <- queue 1 (requests[0])
      <<<<<START OF CYCLE>>>>>
 58:    proc  1 (Service:1) livelock.pml:9 Send FAILURE,0       -> queue 3 (replies[0])
 60:    proc  3 (TransactionCoordinator:1) livelock.pml:18 Recv FAILURE,0       <- queue 3 (replies[0])
 64:    proc  3 (TransactionCoordinator:1) livelock.pml:15 Send COMPENSATE,0    -> queue 1 (requests[0])
 66:    proc  1 (Service:1) service.pml:14 Recv COMPENSATE,0    <- queue 1 (requests[0])
spin: trail ends after 68 steps
#processes: 4
                serviceState[0].subtransaction[0] = APPLIED
                serviceState[0].terminated[0] = 0
                serviceState[1].subtransaction[0] = FAILED
                serviceState[1].terminated[0] = 0
                transactionState[0] = ABORTING
                protocolDone[0] = 0
                queue 1 (requests[0]):
                queue 2 (requests[1]):
                queue 3 (replies[0]):
                queue 4 (replies[1]):
 68:    proc  3 (TransactionCoordinator:1) livelock.pml:16 (state 14)
 68:    proc  2 (Service:1) service.pml:5 (state 59) <valid end state>
 68:    proc  1 (Service:1) livelock.pml:5 (state 44)
 68:    proc  0 (:init::1) main.pml:46 (state 20)
4 processes created
```

<a id="service-A-progress"></a>

### service-A-progress

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=2 -DM=1 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 88 byte, depth reached 137, errors: 0
      502 states, stored (751 visited)
      706 states, matched
     1457 transitions (= visited+matched)
       28 atomic steps
hash conflicts:         0 (resolved)

Stats on memory usage (in Megabytes):
    0.056       equivalent memory usage for states (stored*(State-vector + overhead))
    0.280       actual memory usage for states
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   32.730       total actual memory usage


unreached in proctype Service
        main.pml:25, state 59, "-end-"
        (1 of 59 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0.01 seconds
```

<a id="service-A-safety"></a>

### service-A-safety

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=2 -DM=1 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 80 byte, depth reached 75, errors: 0
      253 states, stored
       54 states, matched
      307 transitions (= stored+matched)
       14 atomic steps
hash conflicts:         0 (resolved)

Stats on memory usage (in Megabytes):
    0.026       equivalent memory usage for states (stored*(State-vector + overhead))
    0.280       actual memory usage for states
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   32.730       total actual memory usage


unreached in proctype Service
        main.pml:25, state 59, "-end-"
        (1 of 59 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0 seconds
```

<a id="service-B-progress"></a>

### service-B-progress

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=3 -DM=1 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 124 byte, depth reached 190, errors: 0
     2171 states, stored (3254 visited)
     4748 states, matched
     8002 transitions (= visited+matched)
       34 atomic steps
hash conflicts:         0 (resolved)

Stats on memory usage (in Megabytes):
    0.315       equivalent memory usage for states (stored*(State-vector + overhead))
    0.475       actual memory usage for states
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   32.925       total actual memory usage


unreached in proctype Service
        main.pml:25, state 59, "-end-"
        (1 of 59 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0 seconds
```

<a id="service-B-safety"></a>

### service-B-safety

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=3 -DM=1 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 116 byte, depth reached 103, errors: 0
     1088 states, stored
      648 states, matched
     1736 transitions (= stored+matched)
       17 atomic steps
hash conflicts:         0 (resolved)

Stats on memory usage (in Megabytes):
    0.149       equivalent memory usage for states (stored*(State-vector + overhead))
    0.377       actual memory usage for states
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   32.827       total actual memory usage


unreached in proctype Service
        main.pml:25, state 59, "-end-"
        (1 of 59 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0 seconds
```

<a id="service-C-progress"></a>

### service-C-progress

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=4 -DM=1 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 148 byte, depth reached 243, errors: 0
    10110 states, stored (15162 visited)
    30612 states, matched
    45774 transitions (= visited+matched)
       40 atomic steps
hash conflicts:        28 (resolved)

Stats on memory usage (in Megabytes):
    1.697       equivalent memory usage for states (stored*(State-vector + overhead))
    1.354       actual memory usage for states (compression: 79.77%)
                state-vector as stored = 112 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   33.804       total actual memory usage


unreached in proctype Service
        main.pml:25, state 59, "-end-"
        (1 of 59 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0.35 seconds
pan: rate     43320 states/second
```

<a id="service-C-safety"></a>

### service-C-safety

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=4 -DM=1 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 140 byte, depth reached 131, errors: 0
     5058 states, stored
     5130 states, matched
    10188 transitions (= stored+matched)
       20 atomic steps
hash conflicts:         0 (resolved)

Stats on memory usage (in Megabytes):
    0.810       equivalent memory usage for states (stored*(State-vector + overhead))
    0.768       actual memory usage for states (compression: 94.71%)
                state-vector as stored = 131 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   33.218       total actual memory usage


unreached in proctype Service
        main.pml:25, state 59, "-end-"
        (1 of 59 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0 seconds
```

<a id="service-D-progress"></a>

### service-D-progress

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=2 -DM=2 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 104 byte, depth reached 254, errors: 0
   147563 states, stored (220030 visited)
   281734 states, matched
   501764 transitions (= visited+matched)
       34 atomic steps
hash conflicts:      2712 (resolved)

Stats on memory usage (in Megabytes):
   18.576       equivalent memory usage for states (stored*(State-vector + overhead))
   14.838       actual memory usage for states (compression: 79.88%)
                state-vector as stored = 77 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   47.280       total actual memory usage


unreached in proctype Service
        main.pml:25, state 59, "-end-"
        (1 of 59 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0.14 seconds
pan: rate 1571642.9 states/second
```

<a id="service-D-safety"></a>

### service-D-safety

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=2 -DM=2 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 96 byte, depth reached 135, errors: 0
    73434 states, stored
    35162 states, matched
   108596 transitions (= stored+matched)
       17 atomic steps
hash conflicts:       126 (resolved)

Stats on memory usage (in Megabytes):
    8.684       equivalent memory usage for states (stored*(State-vector + overhead))
    6.923       actual memory usage for states (compression: 79.72%)
                state-vector as stored = 71 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
   39.370       total actual memory usage


unreached in proctype Service
        main.pml:25, state 59, "-end-"
        (1 of 59 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0.62 seconds
pan: rate 118441.94 states/second
```

<a id="service-E-progress"></a>

### service-E-progress

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=3 -DM=2 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l
Depth=     328 States=    1e+06 Transitions= 2.25e+06 Memory=    93.765 t=     0.66 R=   2e+06
Depth=     328 States=    2e+06 Transitions= 4.49e+06 Memory=   154.800 t=     1.34 R=   1e+06
Depth=     331 States=    3e+06 Transitions= 7.04e+06 Memory=   229.995 t=     2.21 R=   1e+06
Depth=     357 States=    4e+06 Transitions= 1.05e+07 Memory=   349.526 t=     3.71 R=   1e+06

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 148 byte, depth reached 357, errors: 0
  2832251 states, stored (4.23808e+06 visited)
  7068736 states, matched
 11306818 transitions (= visited+matched)
       40 atomic steps
hash conflicts:   1435888 (resolved)

Stats on memory usage (in Megabytes):
  475.384       equivalent memory usage for states (stored*(State-vector + overhead))
  345.817       actual memory usage for states (compression: 72.74%)
                state-vector as stored = 100 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
  378.237       total actual memory usage


unreached in proctype Service
        main.pml:25, state 59, "-end-"
        (1 of 59 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 4.12 seconds
pan: rate 1028660.7 states/second
```

<a id="service-E-safety"></a>

### service-E-safety

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=3 -DM=2 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q
Depth=     188 States=    1e+06 Transitions= 1.75e+06 Memory=   154.702 t=     0.64 R=   2e+06

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 140 byte, depth reached 188, errors: 0
  1413132 states, stored
  1069876 states, matched
  2483008 transitions (= stored+matched)
       20 atomic steps
hash conflicts:    104703 (resolved)

Stats on memory usage (in Megabytes):
  226.408       equivalent memory usage for states (stored*(State-vector + overhead))
  172.666       actual memory usage for states (compression: 76.26%)
                state-vector as stored = 100 byte + 28 byte overhead
   32.000       memory used for hash table (-w22)
    0.534       memory used for DFS stack (-m10000)
  205.093       total actual memory usage


unreached in proctype Service
        main.pml:25, state 59, "-end-"
        (1 of 59 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 0.94 seconds
pan: rate 1503331.9 states/second
```

<a id="service-F-progress"></a>

### service-F-progress

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=2 -DM=3 main.pml
$ gcc -O2 -DMEMLIM=2048 -DNP -DNOFAIR -o pan pan.c
$ ./pan -m10000 -w22 -l
Depth=     318 States=    1e+06 Transitions= 1.95e+06 Memory=    89.956 t=     0.51 R=   2e+06
Depth=     318 States=    2e+06 Transitions= 3.99e+06 Memory=   147.183 t=     1.07 R=   2e+06
Depth=     318 States=    3e+06 Transitions= 6.04e+06 Memory=   204.409 t=     1.68 R=   2e+06
Depth=     318 States=    4e+06 Transitions=  8.1e+06 Memory=   261.636 t=     2.33 R=   2e+06
Depth=     318 States=    5e+06 Transitions= 1.02e+07 Memory=   318.862 t=     2.96 R=   2e+06
Depth=     318 States=    6e+06 Transitions= 1.22e+07 Memory=   376.187 t=     3.56 R=   2e+06
Depth=     330 States=    7e+06 Transitions= 1.43e+07 Memory=   433.413 t=     4.23 R=   2e+06
Depth=     330 States=    8e+06 Transitions= 1.63e+07 Memory=   490.640 t=     4.97 R=   2e+06
Depth=     330 States=    9e+06 Transitions= 1.84e+07 Memory=   547.866 t=     5.66 R=   2e+06
pan: resizing hashtable to -w24..  done
Depth=     330 States=    1e+07 Transitions= 2.04e+07 Memory=   729.187 t=     6.49 R=   2e+06
Depth=     330 States=  1.1e+07 Transitions= 2.25e+07 Memory=   786.413 t=     7.12 R=   2e+06
Depth=     330 States=  1.2e+07 Transitions= 2.46e+07 Memory=   843.640 t=      7.8 R=   2e+06
Depth=     330 States=  1.3e+07 Transitions= 2.67e+07 Memory=   900.866 t=     8.43 R=   2e+06
Depth=     330 States=  1.4e+07 Transitions= 2.88e+07 Memory=   958.093 t=     9.07 R=   2e+06
Depth=     330 States=  1.5e+07 Transitions= 3.08e+07 Memory=  1015.417 t=     9.67 R=   2e+06
Depth=     330 States=  1.6e+07 Transitions= 3.27e+07 Memory=  1072.644 t=     10.3 R=   2e+06
Depth=     330 States=  1.7e+07 Transitions= 3.48e+07 Memory=  1129.870 t=       11 R=   2e+06
Depth=     330 States=  1.8e+07 Transitions= 3.69e+07 Memory=  1187.097 t=     11.6 R=   2e+06
Depth=     330 States=  1.9e+07 Transitions= 3.89e+07 Memory=  1244.323 t=     12.2 R=   2e+06
Depth=     330 States=    2e+07 Transitions=  4.1e+07 Memory=  1301.550 t=     12.9 R=   2e+06
Depth=     330 States=  2.1e+07 Transitions= 4.32e+07 Memory=  1358.874 t=     13.6 R=   2e+06
Depth=     330 States=  2.2e+07 Transitions= 4.52e+07 Memory=  1416.101 t=     14.3 R=   2e+06
Depth=     330 States=  2.3e+07 Transitions= 4.74e+07 Memory=  1473.327 t=       15 R=   2e+06
Depth=     330 States=  2.4e+07 Transitions= 4.95e+07 Memory=  1530.554 t=     15.7 R=   2e+06
Depth=     330 States=  2.5e+07 Transitions= 5.16e+07 Memory=  1587.780 t=     16.5 R=   2e+06
Depth=     330 States=  2.6e+07 Transitions= 5.38e+07 Memory=  1645.007 t=     17.3 R=   2e+06
Depth=     330 States=  2.7e+07 Transitions= 5.59e+07 Memory=  1702.331 t=       18 R=   2e+06
Depth=     330 States=  2.8e+07 Transitions=  5.8e+07 Memory=  1759.558 t=     18.7 R=   1e+06
Depth=     359 States=  2.9e+07 Transitions= 6.03e+07 Memory=  1834.851 t=     19.7 R=   1e+06
Depth=     359 States=    3e+07 Transitions=  6.3e+07 Memory=  1940.124 t=     21.1 R=   1e+06
Depth=     359 States=  3.1e+07 Transitions=  6.6e+07 Memory=  2046.765 t=     22.6 R=   1e+06
pan: reached -DMEMLIM bound
        2.14742e+09 bytes used
        102400 bytes more needed
        2.14748e+09 bytes limit
hint: to reduce memory, recompile with
  -DCOLLAPSE # good, fast compression, or
  -DMA=120   # better/slower compression, or
  -DHC # hash-compaction, approximation
  -DBITSTATE # supertrace, approximation

(Spin Version 6.5.3 -- 3 November 2026)
Warning: Search not completed
        + Partial Order Reduction

Full statespace search for:
        never claim             + (:np_:)
        assertion violations    + (if within scope of claim)
        non-progress cycles     + (fairness disabled)
        invalid end states      - (disabled by never claim)

State-vector 120 byte, depth reached 359, errors: 0
 16520242 states, stored (3.10111e+07 visited)
 35025958 states, matched
 66037043 transitions (= visited+matched)
       40 atomic steps
hash conflicts:  15741207 (resolved)

Stats on memory usage (in Megabytes):
 2331.730       equivalent memory usage for states (stored*(State-vector + overhead))
 1920.267       actual memory usage for states (compression: 82.35%)
                state-vector as stored = 94 byte + 28 byte overhead
  128.000       memory used for hash table (-w24)
    0.534       memory used for DFS stack (-m10000)
 2047.937       total actual memory usage



pan: elapsed time 22.6 seconds
pan: rate 1373387.3 states/second
```

<a id="service-F-safety"></a>

### service-F-safety

```text
Model: CA2/Code/service_d_step/main.pml
$ spin -a -DN=2 -DM=3 main.pml
$ gcc -O2 -DMEMLIM=2048 -DSAFETY -o pan pan.c
$ ./pan -m10000 -w22 -q
Depth=     189 States=    1e+06 Transitions=  1.5e+06 Memory=   146.499 t=     0.49 R=   2e+06
Depth=     189 States=    2e+06 Transitions=  3.1e+06 Memory=   260.855 t=     1.11 R=   2e+06
Depth=     189 States=    3e+06 Transitions=  4.7e+06 Memory=   375.210 t=     1.87 R=   2e+06
Depth=     195 States=    4e+06 Transitions= 6.26e+06 Memory=   489.370 t=     2.64 R=   2e+06
Depth=     195 States=    5e+06 Transitions= 7.84e+06 Memory=   603.628 t=     3.41 R=   1e+06
Depth=     195 States=    6e+06 Transitions= 9.43e+06 Memory=   717.886 t=     4.27 R=   1e+06
Depth=     195 States=    7e+06 Transitions= 1.11e+07 Memory=   832.339 t=     5.27 R=   1e+06
Depth=     195 States=    8e+06 Transitions= 1.27e+07 Memory=   946.890 t=     6.28 R=   1e+06
Depth=     195 States=    9e+06 Transitions= 1.42e+07 Memory=  1060.757 t=     7.19 R=   1e+06
pan: resizing hashtable to -w24..  done
Depth=     195 States=    1e+07 Transitions= 1.57e+07 Memory=  1299.108 t=     8.74 R=   1e+06
Depth=     195 States=  1.1e+07 Transitions= 1.74e+07 Memory=  1413.464 t=     9.51 R=   1e+06
Depth=     195 States=  1.2e+07 Transitions=  1.9e+07 Memory=  1527.722 t=     10.2 R=   1e+06
Depth=     195 States=  1.3e+07 Transitions= 2.06e+07 Memory=  1641.980 t=     11.1 R=   1e+06
Depth=     195 States=  1.4e+07 Transitions= 2.23e+07 Memory=  1756.237 t=       12 R=   1e+06
Depth=     195 States=  1.5e+07 Transitions= 2.39e+07 Memory=  1870.690 t=     12.8 R=   1e+06

(Spin Version 6.5.3 -- 3 November 2026)
        + Partial Order Reduction

Full statespace search for:
        never claim             - (none specified)
        assertion violations    +
        cycle checks            - (disabled by -DSAFETY)
        invalid end states      +

State-vector 112 byte, depth reached 195, errors: 0
 15660617 states, stored
  9336402 states, matched
 24997019 transitions (= stored+matched)
       20 atomic steps
hash conflicts:   7845951 (resolved)

Stats on memory usage (in Megabytes):
 2090.918       equivalent memory usage for states (stored*(State-vector + overhead))
 1818.768       actual memory usage for states (compression: 86.98%)
                state-vector as stored = 94 byte + 28 byte overhead
  128.000       memory used for hash table (-w24)
    0.534       memory used for DFS stack (-m10000)
 1946.374       total actual memory usage


unreached in proctype Service
        main.pml:25, state 59, "-end-"
        (1 of 59 states)
unreached in proctype TransactionCoordinator
        (0 of 80 states)
unreached in init
        (0 of 30 states)

pan: elapsed time 13.4 seconds
pan: rate 1168702.8 states/second
```
