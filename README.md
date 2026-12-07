# Guile CI

Continuous integration workflows for [GNU Guile](https://www.gnu.org/software/guile/), running weekly builds across a range of platforms and configurations.

## Build Status

| Platform | make | check | distcheck | dist verify |
|----------|------|-------|-----------|-------------|
| Ubuntu   | [![Ubuntu](https://github.com/spk121/guile-build/actions/workflows/ubuntu-make.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/ubuntu-make.yml) | [![Ubuntu](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/ubuntu.svg)](https://github.com/spk121/guile-build/actions/workflows/ubuntu.yml)<br>[![Ubuntu test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/ubuntu-check.svg)](https://github.com/spk121/guile-build/actions/workflows/ubuntu.yml) | [![Ubuntu Distcheck](https://github.com/spk121/guile-build/actions/workflows/ubuntu-distcheck.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/ubuntu-distcheck.yml) | [![Ubuntu Dist Verify](https://github.com/spk121/guile-build/actions/workflows/ubuntu-dist-verify.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/ubuntu-dist-verify.yml) |
| Ubuntu ARM64    | | [![Ubuntu ARM64](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/ubuntu-arm.svg)](https://github.com/spk121/guile-build/actions/workflows/ubuntu-arm.yml)<br>[![Ubuntu ARM64 test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/ubuntu-arm-check.svg)](https://github.com/spk121/guile-build/actions/workflows/ubuntu-arm.yml) | | |
| Alpine          | [![Alpine Make](https://github.com/spk121/guile-build/actions/workflows/alpine-make.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/alpine-make.yml) | [![Alpine](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/alpine.svg)](https://github.com/spk121/guile-build/actions/workflows/alpine.yml)<br>[![Alpine test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/alpine-check.svg)](https://github.com/spk121/guile-build/actions/workflows/alpine.yml) | | |
| MacOS           | [![MacOS Make](https://github.com/spk121/guile-build/actions/workflows/macos-make.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/macos-make.yml) | [![MacOS](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/macos.svg)](https://github.com/spk121/guile-build/actions/workflows/macos.yml)<br>[![MacOS test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/macos-check.svg)](https://github.com/spk121/guile-build/actions/workflows/macos.yml) | | |
| Cygwin          | [![Cygwin Make](https://github.com/spk121/guile-build/actions/workflows/cygwin-make.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/cygwin-make.yml) | [![Cygwin](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/cygwin.svg)](https://github.com/spk121/guile-build/actions/workflows/cygwin.yml)<br>[![Cygwin test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/cygwin-check.svg)](https://github.com/spk121/guile-build/actions/workflows/cygwin.yml) | [![Cygwin Distcheck](https://github.com/spk121/guile-build/actions/workflows/cygwin-distcheck.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/cygwin-distcheck.yml) | |
| MSYS            | [![MSYS Make](https://github.com/spk121/guile-build/actions/workflows/msys-make.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/msys-make.yml) | [![MSYS](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/msys.svg)](https://github.com/spk121/guile-build/actions/workflows/msys.yml)<br>[![MSYS test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/msys-check.svg)](https://github.com/spk121/guile-build/actions/workflows/msys.yml) | | |
| MinGW           | [![MinGW Make](https://github.com/spk121/guile-build/actions/workflows/mingw-make.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/mingw-make.yml) | [![MINGW64](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/mingw64.svg)](https://github.com/spk121/guile-build/actions/workflows/mingw.yml)<br>[![MINGW64 test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/mingw64-check.svg)](https://github.com/spk121/guile-build/actions/workflows/mingw.yml)<br>[![UCRT64](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/ucrt64.svg)](https://github.com/spk121/guile-build/actions/workflows/mingw.yml)<br>[![UCRT64 test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/ucrt64-check.svg)](https://github.com/spk121/guile-build/actions/workflows/mingw.yml)<br>[![UCRT64 JIT](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/ucrt64-jit.svg)](https://github.com/spk121/guile-build/actions/workflows/mingw.yml)<br>[![UCRT64 JIT test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/ucrt64-jit-check.svg)](https://github.com/spk121/guile-build/actions/workflows/mingw.yml)<br>[![CLANG64](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/clang64.svg)](https://github.com/spk121/guile-build/actions/workflows/mingw.yml)<br>[![CLANG64 test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/clang64-check.svg)](https://github.com/spk121/guile-build/actions/workflows/mingw.yml) | | |
| FreeBSD         | [![FreeBSD Make](https://github.com/spk121/guile-build/actions/workflows/freebsd-make.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/freebsd-make.yml) | [![FreeBSD](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/freebsd.svg)](https://github.com/spk121/guile-build/actions/workflows/freebsd.yml)<br>[![FreeBSD test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/freebsd-check.svg)](https://github.com/spk121/guile-build/actions/workflows/freebsd.yml) | | |
| OpenBSD         | [![OpenBSD Make](https://github.com/spk121/guile-build/actions/workflows/openbsd-make.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/openbsd-make.yml) | [![OpenBSD](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/openbsd.svg)](https://github.com/spk121/guile-build/actions/workflows/openbsd.yml)<br>[![OpenBSD test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/openbsd-check.svg)](https://github.com/spk121/guile-build/actions/workflows/openbsd.yml) | | |
| Debian Hurd | [![Debian Hurd Make](https://github.com/spk121/guile-build/actions/workflows/hurd-make.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/hurd-make.yml) | [![Debian Hurd](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/hurd.svg)](https://github.com/spk121/guile-build/actions/workflows/hurd.yml)<br>[![Debian Hurd test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/hurd-check.svg)](https://github.com/spk121/guile-build/actions/workflows/hurd.yml) | | |
| Fedora      | [![Fedora Make](https://github.com/spk121/guile-build/actions/workflows/fedora-make.yml/badge.svg)](https://github.com/spk121/guile-build/actions/workflows/fedora-make.yml) | [![Fedora](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/fedora.svg)](https://github.com/spk121/guile-build/actions/workflows/fedora.yml)<br>[![Fedora test summary](https://raw.githubusercontent.com/spk121/guile-build/badges/daily/fedora-check.svg)](https://github.com/spk121/guile-build/actions/workflows/fedora.yml) | | |

The columns correspond to build stages:

- **make** — `autogen.sh` → `configure` → `make` only; the test suite is not run.
- **check** — `autogen.sh` → `configure` → `make` → `make check`. The badge is green only when the test suite passes end-to-end.
  The badge says which phase failed, or how many tests failed, and a table below it shows the results of the two test suites (`standalone` and `test-suite`). These are made by [badgemaker](https://github.com/spk121/badgemaker) and stored in the [`badges`](https://github.com/spk121/guile-build/tree/badges) branch; they are updated by the scheduled build of Codeberg's default branch.
- **distcheck** — `make distcheck`, which builds a distribution tarball and verifies it can be unpacked, configured, built, and tested in a clean tree.
- **dist verify** — runs `make distcheck`, then independently unpacks the produced tarball, configures and builds it from scratch, runs the test suite, and produces a fresh `make dist` tarball from the unpacked source. This catches issues where a tarball builds inside `distcheck`'s sandboxed environment but not in a normal user-style workflow.

## About

These workflows build and test [GNU Guile](https://www.gnu.org/software/guile/) on a variety of platforms, sourcing the code from [Codeberg](https://codeberg.org/guile/guile) by default. The build workflows run weekly on a schedule, and can also be triggered manually with a choice of source repository (Codeberg or GitHub) and a specific branch, tag, or commit.

### Platform coverage

The build matrix covers a deliberately wide range of environments:

- **Glibc Linux** on x86_64 (Ubuntu) and ARM64 (Ubuntu ARM64) — the mainline targets
- **Musl Linux** (Alpine) — exposes portability issues that glibc papers over, especially around locale and threading
- **MacOS** on Apple Silicon — Darwin / BSD userland with Homebrew
- **Windows POSIX layers** (Cygwin, MSYS) — full POSIX emulation on Windows
- **Native Windows** (MinGW matrix across MINGW64, UCRT64, CLANG64) — three different ABIs and toolchains
- **BSDs** (FreeBSD, OpenBSD) — non-Linux Unix variants
- **Hurd** — GNU's own kernel, surfacing assumptions that don't hold outside Linux

### Schedule

Weekly builds are staggered across the week (UTC):

- Monday: Ubuntu x86_64 make, check, distcheck, and dist-verify at 07:00, 07:15, 07:30, and 07:45; Ubuntu ARM64 check at 15:15
- Tuesday: Cygwin make, check, and distcheck at 08:00, 08:15, and 08:30; MSYS make and check at 10:00 and 10:15; MinGW make and check at 12:00 and 12:15
- Wednesday: MacOS make and check at 09:00 and 09:15
- Thursday: FreeBSD make and check at 13:00 and 13:15
- Friday: OpenBSD make and check at 17:00 and 17:15
- Saturday: Debian GNU/Hurd make and check at 14:00 and 14:15
- Sunday: Alpine make and check at 16:00 and 16:15; Fedora make and check at 18:00 and 18:15

### Manual runs

Every workflow exposes a **Run workflow** button under the Actions tab. Manual runs accept two inputs:

- **Repository** — choose between `https://codeberg.org/guile/guile.git` (default) and `https://github.com/spk121/guile.git`.
- **Ref** — an optional branch, tag, or commit SHA. Leave blank to use the default branch.

### Build artifacts

Each workflow uploads its logs as separate artifacts so a failure in one phase doesn't bury logs from earlier phases:

- `configure-log` — output of `autogen.sh` and `configure`, plus autotools' own `config.log`
- `build-log` — output of `make`
- `check-log` — output of `make check`, plus per-suite logs from `test-suite/tests/` and `test-suite/standalone/`

Distcheck and dist-verify workflows additionally produce:

- `distcheck-log` — output of `make distcheck`, including test logs from inside the distcheck build tree
- `dist-configure-log`, `dist-build-log`, `dist-check-log`, `dist-make-log` (dist-verify only) — logs from the independent rebuild of the distribution tarball
- `pkg-*-distcheck`, `pkg-*-dist-verify` — the produced distribution tarballs

Note that scheduled workflows on GitHub are automatically disabled if the repository sees no activity for around 60 days. If the badges all go grey at once, that's likely why — re-enable them from the Actions tab.

###
bump B: 2028/08/18
