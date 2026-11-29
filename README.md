# CSE233 Lab 5: Process Management, Linker and Loader

Small C programs and shell exercises that show how processes are created and controlled on Linux, and what the linker and the loader do. Made for the Operating Systems course (CSE233) at Alamein International University.

## Description

The project covers the six exercises from Lab 5:

|#|Topic|Where|
|-|-|-|
|1|Create a process with `fork()`|`process\_creation.c`|
|2|Start a process in the background (`\&`, `jobs`)|`exercises\_2\_to\_4.sh`|
|3|Stop a process (`ps`, `kill`)|`exercises\_2\_to\_4.sh`|
|4|Pause and resume (`kill -STOP`, `kill -CONT`)|`exercises\_2\_to\_4.sh`|
|5|Role of the linker|`file1.c`, `file2.c`|
|6|Role of the loader (`ldd`)|`simple\_program.c`|

`answers.txt` explains every example and answers what the linker and the loader do.

## Project structure

```
.
├── process\_creation.c     Exercise 1
├── file1.c                Exercise 5 (defines hello)
├── file2.c                Exercise 5 (calls hello)
├── simple\_program.c       Exercise 6
├── exercises\_2\_to\_4.sh    Exercises 2-4
├── Makefile               builds and runs everything
├── answers.txt            explanations and answers
├── LICENSE                MIT License
└── README.md
```

## Requirements

* Linux ( WSL on Windows )
* GCC and Make

```bash
sudo apt install gcc make
```

`ldd`, `nm`, `ps` and `kill` are normally pre-installed.

## Installation

```bash
git clone https://github.com/u7ana/cse233-lab5.git
cd cse233-lab5
make
```

## Usage

|Command|What it does|
|-|-|
|`make`|Build all programs|
|`make run`|Build and run Exercises 1, 5 and 6, then run `ldd`|
|`make shell-demo`|Run Exercises 2-4 (background, kill, stop/continue)|
|`make linker-steps`|Compile to `.o` files, inspect symbols with `nm`, then link|
|`make linker-error`|Link `file2.c` without `file1.c` and see the linker error|
|`make linker-modify`|Modify `file1.c`, rebuild, run, then restore it|
|`make ldd`|List the shared libraries of `simple\_program`|
|`make run-all`|Run everything above|
|`make clean`|Remove build output|

Example:

```console
$ make run
=== Exercise 1: fork() ===
This is the parent process. PID: 278
This is the child process. PID: 279
...
=== ldd simple\_program ===
	linux-vdso.so.1 (0x00007f08c42ce000)
	libc.so.6 => /lib/x86\_64-linux-gnu/libc.so.6 (0x00007f08c4000000)
	/lib64/ld-linux-x86-64.so.2 (0x00007f08c42d0000)
```

The order of the parent and child lines can change between runs because the scheduler decides which process prints first.

## Support

Open an issue on the repository.

## Contributing

This is coursework, so I am not expecting contributions, but suggestions are welcome through issues.

## Authors

Youhana Mobdea William Ayoub

## License

Released under the [MIT License](LICENSE).

## Project status

Finished for the course submission.

