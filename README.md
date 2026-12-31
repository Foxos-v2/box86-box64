# box86-box64（glibc 构建）

本仓库是 **box86** 与 **box64** 官方项目最新源码的复刻快照，并提供面向 glibc 的构建脚本和预编译产物；不是 ptitSeb 的官方仓库。

- box64 上游：<https://github.com/ptitSeb/box64>（`v0.4.6`，提交 `585183f5`，2026-12-30，版本 0.4.6）
- box86 上游：<https://github.com/ptitSeb/box86>（`master`，提交 `bb716a2a`，2026-10-20，版本 0.3.9）
- 导入日期：2026-12-31
- 仓库维护：Foxos-v2

两个项目的完整源码分别位于 [`box64/`](box64) 和 [`box86/`](box86)，上游的 README、LICENSE、docs 和构建配置均原样保留。

> 由于源码以快照方式导入、没有携带上游 Git 历史，构建出的程序版本后缀为 `nogit`（例如 `v0.4.6 nogit`）。实际上游提交以上表为准。

## 构建为 glibc

需要 Linux 环境和以下工具：

- `cmake`、`make`、Python 3
- `aarch64-linux-gnu-gcc`（Box64）
- `arm-linux-gnueabihf-gcc`（Box86，需要 32 位 ARM 交叉工具链）
- `patchelf`（在 Android glibc 环境中修正解释器时可用到）

直接运行：

```bash
./build-glibc.sh
```

脚本会：

- 用 `-DARM64=1 -DWINLATOR_GLIBC=1 -DARM_DYNAREC=1 -DBAD_SIGNAL=1` 构建 Box64。  
  这是官方发布流程里 `ANDROID_GLIBC` 目标使用的组合：编译为 glibc 版本，而不是 Android bionic/NDK 版本。
- 用 `-DARM64=1 -DBAD_SIGNAL=1` 和 `arm-linux-gnueabihf-gcc` 构建 Box86 的 32 位 ARM（armhf）glibc 版本。
- 输出到 `dist/box64`、`dist/box86`，并生成 `dist/SHA256SUMS`。

可用 `JOBS=4 ./build-glibc.sh` 控制并行度；在内存较小的 Android 设备上建议 `JOBS=2`。

## 产物

预编译产物同时发布在 GitHub Release：

- [box64-0.4.6.tar.xz](https://github.com/Foxos-v2/box86-box64/releases/download/v0.4.6/box64-0.4.6.tar.xz)（box64 0.4.6，AArch64 glibc）
- [box64-0.4.6 BUILD-INFO.md](https://github.com/Foxos-v2/box86-box64/releases/download/v0.4.6/BUILD-INFO.md)
- [box64-0.4.6 SHA256SUMS](https://github.com/Foxos-v2/box86-box64/releases/download/v0.4.6/SHA256SUMS)
- [box64（AArch64 glibc）](https://github.com/Foxos-v2/box86-box64/releases/download/v0.4.5-box86-0.3.9/box64)
- [box86（armhf glibc）](https://github.com/Foxos-v2/box86-box64/releases/download/v0.4.5-box86-0.3.9/box86)
- [SHA256SUMS](https://github.com/Foxos-v2/box86-box64/releases/download/v0.4.5-box86-0.3.9/SHA256SUMS)
- [BUILD-INFO.md](https://github.com/Foxos-v2/box86-box64/releases/download/v0.4.5-box86-0.3.9/BUILD-INFO.md)

| 文件 | 架构 | 运行时 |
| --- | --- | --- |
| `box64-0.4.6.tar.xz` | AArch64 | glibc（含 Dynarec、Box32） |
| `dist/box64` | AArch64 | glibc（含 Dynarec、Box32） |
| `dist/box86` | ARMv8（armhf） | glibc（含 Dynarec） |
| `dist/SHA256SUMS` | - | 校验和 |
| `dist/BUILD-INFO.md` | - | 本次构建的编译器、标志和校验信息 |

Box64 的构建目标为 Android/FoxOS 使用的 glibc 版本（`WINLATOR_GLIBC=ON`），不是 bionic 版本。若要给普通 ARM64 Linux 发行版使用，可以去掉 `-DWINLATOR_GLIBC=1` 后重新构建。

## 在 FoxOS / Termux glibc 中使用

Box64 放到 `$PREFIX/glibc/bin/box64` 后，需要把解释器指向 glibc 的加载器：

```bash
patchelf --force-rpath --set-rpath "$PREFIX/glibc/lib" \
  --set-interpreter "$PREFIX/glibc/lib/ld-linux-aarch64.so.1" \
  "$PREFIX/glibc/bin/box64"
```

FoxOS 的 `start_termux_box.sh` 在启动容器时也会执行同样的修正，所以可以直接替换 `$PREFIX/glibc/bin/box64` 二进制。

Box86 需要 32 位 ARM 的 glibc 运行时（例如 `ld-linux-armhf.so.3`）。只有 aarch64 用户态的 glibc 环境无法直接运行 Box86，这种情况下可以使用 Box64 自带的 Box32 来运行 32 位 x86 程序。

## 许可

上游 box64 和 box86 均为 MIT 许可证；完整条款见各目录中的 `LICENSE` 文件。根目录 [`LICENSE`](LICENSE) 汇总了两者的版权声明，附加的构建脚本同样按 MIT 条款提供。
