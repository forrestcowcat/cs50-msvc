# cs50-msvc 1.0.2

Compile the C programs of Harvard's CS50 with Visual Studio's own compiler (`cl`), on Windows, with no Linux, WSL or codespace.
By Forrest Cowcat. Not made or endorsed by CS50.

## Use it

Open the *x64 Native Tools Command Prompt for VS*, add this folder to the PATH, and work as in the course:

    set "PATH=G:\dev\cs50-msvc_1.0.2;%PATH%"
    make hello
    hello

`make speller dictionary` compiles more than one file (without `.c`). The compiler's warnings are all shown.

In Visual Studio: *File > Open > Folder*, choose this folder, and pick a program beside the green arrow. A new `.c` file in `programs/` becomes a program of its own.

## What stopped `cl` before

| In the course | With `cl` | Here |
|---|---|---|
| `cs50.h`: `__attribute__((format(printf, 1, 2)))` after every function | syntax error | a macro that is empty for `cl` |
| `strings.h`, `unistd.h`, `getopt`, `getrusage` | no such file | from [CowKit](https://github.com/forrestcowcat/cowkit) |
| `strcpy`, `scanf`, `fopen`, `strdup` | warning C4996 | the same functions under names `cl` does not warn about (CowKit) |
| `fopen(name, "r")` for pictures and sound | Windows reads them as text: line ends change, byte 26 ends the file | files are binary unless asked otherwise, as on Linux (Microsoft's `binmode.obj`) |

## What is still different

- **`int a[n];` with `n` a variable:** `cl` has no such arrays. Use a constant or `malloc`, or compile with Clang: `make filter helpers CC=clang-cl` (Visual Studio Installer > Individual components > C++ Clang Compiler for Windows). CS50's `bmp.h`, with its `__attribute__((__packed__))`, needs Clang too.
- **`long` has 32 bits on Windows.** For card numbers use `long long`, `get_long_long` and `%lld`.
- `make` here is a small script, `make.cmd`. It does not read Makefiles.
- `check50`, `valgrind` and the SQL, Python and web weeks are not part of this.

## Tests

`test_cs50.cmd` builds everything, runs the tests and writes `cs50_report.log`.

## For John

John Ioannidis told me about CS50. In 2021 I asked him how to compile it with MSVC. This is the answer, five years later.

"To John Ioannidis, your code fire burns forever in this repository."

Forrest Cowcat · 兽人ID(ORCID): https://orcid.org/0000-0001-6239-5720

## Licence

MIT, see [LICENSE](LICENSE). CS50's two files keep their own: see [NOTICE](NOTICE).
