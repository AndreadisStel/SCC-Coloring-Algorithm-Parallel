CFLAGS = -O3
MMIO = Matrix_Market/mmio.c

all: bin/serial bin/omp bin/pthreads

bin/serial: serial.c $(MMIO)
	@mkdir -p bin
	gcc $(CFLAGS) -fopenmp $^ -o $@

bin/omp: omp.c $(MMIO)
	@mkdir -p bin
	gcc $(CFLAGS) -fopenmp $^ -o $@

bin/pthreads: pthreads.c $(MMIO)
	@mkdir -p bin
	gcc $(CFLAGS) -fopenmp -pthread $^ -o $@

# needs OpenCilk (https://www.opencilk.org)
cilk: bin/cilk
bin/cilk: cilk.c $(MMIO)
	@mkdir -p bin
	clang $(CFLAGS) -fopencilk $^ -o $@

.PHONY: all cilk clean
clean:
	rm -f bin/*
