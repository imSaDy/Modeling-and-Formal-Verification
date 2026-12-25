# SPIN state-space results

Each case links to its full commands and output. Memory includes the hash table. Times are SPIN's elapsed seconds, excluding compilation. A zero is below its timer resolution. Rows marked incomplete or memory-limited are partial counts.

## Safety search

| Model | Case | N | M | Status | Bytes | Stored | Matched | Transitions | Depth | MB | Seconds |
|---|---|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|
| baseline | [A](baseline-A-safety.txt) | 2 | 1 | complete | 80 | 433 | 162 | 595 | 81 | 32.730 | 0 |
| baseline | [B](baseline-B-safety.txt) | 3 | 1 | complete | 116 | 3,476 | 3,240 | 6,716 | 112 | 33.022 | 0 |
| baseline | [C](baseline-C-safety.txt) | 4 | 1 | complete | 140 | 29,598 | 43,740 | 73,338 | 143 | 36.050 | 0.04 |
| baseline | [D](baseline-D-safety.txt) | 2 | 2 | complete | 96 | 143,094 | 80,150 | 223,244 | 147 | 45.815 | 0.19 |
| baseline | [E](baseline-E-safety.txt) | 3 | 2 | complete | 140 | 5,305,866 | 4,726,006 | 10,031,872 | 206 | 680.190 | 9.02 |
| baseline | [F](baseline-F-safety.txt) | 2 | 3 | memory limit | 112 | 16,545,631 | 10,482,256 | 27,027,887 | 213 | 2047.937 | 29.8 |
| service | [E](service-E-safety.txt) | 3 | 2 | complete | 140 | 1,413,132 | 1,069,876 | 2,483,008 | 188 | 205.093 | 2.12 |
| idle | [E](idle-E-safety.txt) | 3 | 2 | complete | 140 | 3,543,397 | 3,381,641 | 6,925,038 | 206 | 465.151 | 2.61 |

### Change from baseline

Negative values mean a reduction. Percentages use completed runs for the same case only.

| Model | Case | Stored | Transitions | Memory (MB) | Time (s) |
|---|---|---:|---:|---:|---:|
| service | E | -73.37% | -75.25% | -475.097 | -6.90 |
| idle | E | -33.22% | -30.97% | -215.039 | -6.41 |

## Progress search

| Model | Case | N | M | Status | Bytes | Stored | Matched | Transitions | Depth | MB | Seconds |
|---|---|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|
| baseline | [A](baseline-A-progress.txt) | 2 | 1 | complete | 88 | 862 | 1,498 | 2,789 | 149 | 32.730 | 0 |
| baseline | [B](baseline-B-progress.txt) | 3 | 1 | complete | 124 | 6,947 | 19,892 | 30,310 | 208 | 33.413 | 0.03 |
| baseline | [C](baseline-C-progress.txt) | 4 | 1 | complete | 148 | 59,190 | 234,132 | 322,914 | 267 | 39.468 | 0.21 |
| baseline | [D](baseline-D-progress.txt) | 2 | 2 | complete | 104 | 286,919 | 598,090 | 1,026,596 | 278 | 61.147 | 0.74 |
| baseline | [E](baseline-E-progress.txt) | 3 | 2 | complete | 148 | 10,620,887 | 29,434,108 | 45,342,280 | 393 | 1452.819 | 41.1 |
| baseline | [F](baseline-F-progress.txt) | 2 | 3 | memory limit | 120 | 16,519,644 | 36,498,531 | 69,537,707 | 366 | 2047.937 | 57.3 |
| service | [E](service-E-progress.txt) | 3 | 2 | complete | 148 | 2,832,251 | 7,068,736 | 11,306,818 | 357 | 378.237 | 11.1 |
| idle | [E](idle-E-progress.txt) | 3 | 2 | complete | 148 | 7,088,989 | 20,580,102 | 31,204,027 | 393 | 1021.862 | 12.1 |

### Change from baseline

Negative values mean a reduction. Percentages use completed runs for the same case only.

| Model | Case | Stored | Transitions | Memory (MB) | Time (s) |
|---|---|---:|---:|---:|---:|
| service | E | -73.33% | -75.06% | -1074.582 | -30.00 |
| idle | E | -33.25% | -31.18% | -430.957 | -29.00 |
