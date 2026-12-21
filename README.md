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
