# POSIX Memory Leak

Fixing a memory leak in `clib` using Valgrind.

## Requirements

```bash
sudo apt install build-essential libcurl4-openssl-dev valgrind wget patch
```

## Reproduction

```bash
make
make valgrind
make patch
make valgrind
```

## Fix

Release the HTTP response using `http_get_free()` before retrying a failed request in `clib_package_new_from_slug_with_package_name()`.

## Results

| Metric | Before | After |
|---|---:|---:|
| Definitely lost (bytes) | 1615 | 207 |
| Indirectly lost (bytes) | 660 | 0 |
| Valgrind errors | 22 | 8 |

Memory leaks reduced by 2068 bytes (90.9%).

Remaining leaks are outside the scope of this patch.

## Cleanup

```bash
make clean
```
