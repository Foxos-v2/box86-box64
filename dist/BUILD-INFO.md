# Build information

- Build date: 2026-12-29 (UTC)
- Build host: Debian GNU/Linux 13 (trixie), aarch64; glibc 2.41
- Compilers: `aarch64-linux-gnu-gcc` 14.2.0, `arm-linux-gnueabihf-gcc` 14.2.0

## box64

- Upstream: <https://github.com/ptitSeb/box64>, `main`, commit `e2738036495d00516e805ff6430075d83ec78b87`
- Version: 0.4.5
- Build flags: `-DARM64=1 -DWINLATOR_GLIBC=1 -DARM_DYNAREC=1 -DBAD_SIGNAL=1 -DCMAKE_BUILD_TYPE=Release -DNOGIT=1`
- ELF: AArch64, glibc, interpreter `/lib/ld-linux-aarch64.so.1`
- Highest referenced GLIBC symbol version: `GLIBC_2.39`
- SHA-256: `28420d282b7c9b96e3904ac0038dd26e60450a4dc662771e985a0817a7c1abe2`
- Smoke test: `tests/test01` produced `Hello x86_64 World!` (extra `lscpu` warning on this build host because `/sys/devices/system/cpu/possible` is absent).

## box86

- Upstream: <https://github.com/ptitSeb/box86>, `master`, commit `bb716a2a6576cc06da811bf55e31e2f6f03b7596`
- Version: 0.3.9
- Build flags: `-DARM64=1 -DBAD_SIGNAL=1 -DCMAKE_BUILD_TYPE=Release -DNOGIT=1`
- ELF: ARM EABI5 (armhf), glibc, interpreter `/lib/ld-linux-armhf.so.3`
- Highest referenced GLIBC symbol version: `GLIBC_2.38`
- SHA-256: `a2c7e48794e54d99f2b7535ffbceda5704a9a9d0d1b9a19075db31d3e316b538`
- Runtime test: not run on the build host (no 32-bit ARM glibc userland / loader). The ELF was validated with `file` and `readelf`.

Both builds report the suffix `nogit` in their version output because the source was imported as a snapshot without the upstream Git history. The upstream commits are recorded above.
