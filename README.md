## SCC-Coloring Algorithm (Parallel)

Parallel implementation of the coloring algorithm for strongly connected components (SCCs) of large directed graphs, using pthreads, OpenMP, and Cilk.

Focus on performance comparison and scalability across different
parallel programming models.

Based on the SCC coloring approach and developed as part of a
parallel computing course. The assignment is in `SCC-Algorithm-Assignment.pdf`.

## How to Run

```bash
make                     # bin/serial, bin/omp, bin/pthreads (gcc)
make cilk                # bin/cilk, needs OpenCilk
./bin/omp [MatrixMarket.mtx]
```
Graphs come from the [SuiteSparse Matrix Collection](https://sparse.tamu.edu) in Matrix Market format. The parallel versions use 4 threads (`NUM_THREADS`).

## Results

Median of 3 runs on a Ryzen 5 3600 (6 cores), 4 threads for every parallel version (`CILK_NWORKERS=4` for Cilk). Times exclude reading the file and include the conversion to CSC/CSR. All versions find the SCC counts listed in the assignment.

| Graph | Nodes | Edges | SCCs | Sequential | OpenMP | pthreads | Cilk |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Pajek/foldoc | 13,356 | 120,238 | 71 | 3.2 ms | 2.7 ms (1.19x) | 4.6 ms (0.70x) | 2.5 ms (1.27x) |
| Tromble/language | 399,130 | 1,216,334 | 2,456 | 0.62 s | 0.19 s (3.31x) | 0.36 s (1.74x) | 0.20 s (3.07x) |
| LAW/eu-2005 | 862,664 | 19,235,140 | 90,768 | 7.34 s | 2.48 s (2.97x) | 2.80 s (2.62x) | 2.42 s (3.04x) |

The pthreads version creates and joins its threads for every step of the predecessor search, while OpenMP and Cilk reuse a pool of worker threads, so it falls behind most on the small graph and on `language`, where each step has little work.
