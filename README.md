# cs50-msvc 1.0.6

Compile the C programs of Harvard's CS50 with Visual Studio's own compiler (`cl`), on Windows, with no Linux, WSL or codespace.
By Forrest Cowcat. Not made or endorsed by CS50; its change to `cs50.h` is part of CS50's own library since 11.0.5 ([#355](https://github.com/cs50/libcs50/pull/355)).

## Use it

Open the *x64 Native Tools Command Prompt for VS*, add this folder to the PATH, and work as in the course:

    set "PATH=G:\dev\cs50-msvc_1.0.6;%PATH%"
    make hello
    hello

In a homework folder with several files and a Makefile, `make speller` compiles them all; elsewhere name them: `make greeting greet`. The compiler's warnings are all shown.

In Visual Studio: *File > Open > Folder*, choose this folder, and pick a program beside the green arrow. A new `.c` file in `programs/` becomes a program of its own, and so does a folder of them.

## What stopped `cl` before

| In the course | With `cl` | Here |
|---|---|---|
| `cs50.h`: `__attribute__((format(printf, 1, 2)))` after every function | syntax error | a macro that is empty for `cl`; in CS50's own library since 11.0.5 ([#355](https://github.com/cs50/libcs50/pull/355)) |
| `strings.h`, `unistd.h`, `getopt`, `getrusage`, `random` | no such file, no such function | from [CowKit](https://github.com/forrestcowcat/cowkit) |
| `strcpy`, `scanf`, `fopen`, `strdup` | warning C4996 | the same functions under names `cl` does not warn about (CowKit) |
| `fopen(name, "r")` for pictures and sound | Windows reads them as text: line ends change, byte 26 ends the file | files are binary unless asked otherwise, as on Linux (Microsoft's `binmode.obj`) |

## What is still different

- **`int a[n];` with `n` a variable, or a `const int`:** `cl` has no such arrays, and no `__attribute__((__packed__))` (`bmp.h`). In the course: `scores4` and `scores5` of week 2, `tideman`, `filter`, `speller`. There `make` turns to Clang by itself and says so; it needs *Visual Studio Installer > Individual components > C++ Clang Compiler for Windows*. `CC=cl` or `CC=clang-cl` after the name chooses one. In Visual Studio itself, use a constant (`#define N 26`) or `malloc`.
- **`long` has 32 bits on Windows.** For card numbers use `long long`, `get_long_long` and `%lld`.
- `make` here is a small script, `make.cmd`. It does not read what a Makefile says.
- `check50`, `valgrind` and the SQL, Python and web weeks are not part of this.

## Tests

`test_cs50.cmd` builds everything, runs the tests and writes `cs50_report.log`. `test_course.cmd` downloads CS50's own homework and lecture code and compiles all of it: `course_report.log`.

## For John

John Ioannidis told me about CS50. In 2021 I asked him how to compile it with MSVC. This is the answer, five years later.

"To John Ioannidis, your code fire burns forever in this repository."

如果我是dj 你会爱我吗 · If I were a DJ, would you love me?

Forrest Cowcat · [Spotify](https://open.spotify.com/artist/3eb84Zpkfx3p3G3XPa1Gjz) · 兽人ID(ORCID): https://orcid.org/0000-0001-6239-5720

## Licence

MIT, see [LICENSE](LICENSE). CS50's two files keep their own: see [NOTICE](NOTICE).
