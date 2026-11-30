# CSE233 Lab 5 - Process Management, Linker and Loader

Alamein University - Faculty of Computer Science & Engineering - Operating Systems (CSE233)

Small C programs and shell scripts that demonstrate how processes are created and controlled
on Linux, and the roles of the linker and the loader.

## Description

This project covers the six exercises of Lab 5:

| Exercise | Topic | File |
|---|---|---|
| 1 | Creating a process with `fork()` | `process_creation.c` |
| 2-4 | Background jobs, `kill`, `kill -STOP`, `kill -CONT` | `background_demo.sh` |
| 5 | Role of the linker (two files linked into one program) | `file1.c`, `file2.c` |
| 6 | Role of the loader (`ldd`) | `simple_program.c` |

Explanations of every example, the job of the linker and the job of the loader are in
[`answers.txt`](answers.txt).

## Requirements

- Linux (or WSL) with `gcc` and `make`: `sudo apt install gcc make`
- `ldd` (pre-installed on most Linux systems)

## Installation

```bash
git clone https://github.com/JanaAmr/cse233-lab5.git
cd cse233-lab5
make
```

## Usage

```bash
make              # compile everything
make run          # run exercises 1, 5 and 6 (including ldd)
make processes    # run exercises 2-4 (background, stop, pause, resume)
make linker-steps # show compile and link as separate steps
make clean        # delete compiled files
```

Example output of `make run`:

```
This is the child process. PID: 152
This is the parent process. PID: 151
Hello from file1!
This is a simple program.
	linux-vdso.so.1
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6
	/lib64/ld-linux-x86-64.so.2
```

(PIDs and addresses differ on every run.)

## Project structure

```
.
├── Makefile
├── process_creation.c
├── file1.c
├── file2.c
├── simple_program.c
├── background_demo.sh
├── answers.txt
├── LICENSE
└── README.md
```

## Screenshots

Screenshots of compiling and running are in the `screenshots/` folder.

## License

Released under the [MIT License](LICENSE).

## Author

Jana Amr - 24100523
