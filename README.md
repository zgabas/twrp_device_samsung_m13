# OrangeFox / TWRP Device Tree — Samsung Galaxy M13 (SM-M135M / `m13`)

Device tree testada em hardware real para compilar **OrangeFox Recovery (`fox_12.1` / R12.0_1)** e **TWRP 12.1** para o **Samsung Galaxy M13 (SM-M135M, `m13ub`)** — compatível também com variantes `SM-M135F` (`m13nsxx`) / `SM-M135FU` (`m13ins`).

## Status em Hardware Real (`SM-M135M`, Binário E `M135MUBSEEZE2`)

| Recurso | Status |
| --- | --- |
| **Boot / UI / Touch (OrangeFox R12.0_1)** | ✅ Funcionando |
| **ADB / `adb shell` / `adb push` / Sideload** | ✅ Funcionando (`13600000.dwc3` ConfigFS + `mtp.gs0` + `usb_restrict=0`) |
| **MTP / Armazenamento Interno / Dynamic Partitions (`super`)** | ✅ Funcionando |
| **Header Binário E (`SRPVB22A014`, patch `2026-05`)** | ✅ Verificado (boota sem erro AVB/TIMA com `vbmeta` desabilitado) |

## Base da Stock ROM

Os binários em `prebuilt/` (`kernel`, `dtb.img`, `dtbo.img`) e os parâmetros de boot/partição foram extraídos da Stock ROM oficial:

- **Modelo:** `SM-M135M` (`m13ub` / `OWO_ZTO`, compatível com `m13nsxx`)
- **Base Stock:** Android 14 / One UI 6.1 — Binário E (`UP1A.231005.007.M135MUBSEEZE2`, patch `2026-05-05`)
- **Kernel Stock:** `Linux 4.19.198-28701120-abM135MUBSEEZE2` (ARM64 `Image`)
- **SoC:** Samsung Exynos 850 (`s5e3830` / `universal3830`)
- **Tela:** 6.6" PLS LCD, 1080×2408 (450 dpi, 60Hz)
- **Partições:** `boot` = `46137344` (44 MB), `recovery` = `55574528` (53 MB, ramdisk gzip)
- **Boot Header:** v2 (`--board SRPVB22A014 --os_version 14.0.0 --os_patch_level 2026-05`)

## Principais Correções Aplicadas (OrangeFox ADB Fix)

- **USB ConfigFS (`init.recovery.usb.rc`)**: substituído `ffs.mtp` (que travava esperando `sys.usb.ffs.mtp.ready=1` e impedia o gadget `13600000.dwc3` de subir) por `mtp.gs0`, montado `functionfs adb` sem `no_disconnect=1` e adicionada regra de `sideload` (`0x18d1:0xd001`).
- **Desbloqueio de USB no Boot (`init.recovery.exynos850.rc`)**: zera `usb_restrict`, aplica `SUNNY_WORK_MODE`, ativa `ro.adb.secure=0` e força `sys.usb.config=adb` em `late-init` e `boot`.
- **Binário E (`BoardConfig.mk` + `prebuilt/kernel`)**: atualizado kernel pré-compilado para `M135MUBSEEZE2` (Binário E), ramdisk gzip para caber em 53 MB e tamanho exato da partição `boot` (44 MB).

## Como Compilar (OrangeFox `fox_12.1` ou TWRP `12.1`)

```bash
# Exemplo com OrangeFox fox_12.1
# Copie esta árvore para device/samsung/m13
source build/envsetup.sh
export ALLOW_MISSING_DEPENDENCIES=true
lunch twrp_m13-eng
mka recoveryimage
```

## Gerando `.tar` para Flash via Odin / Heimdall

```bash
cd out/target/product/m13
tar -H ustar -cvf OrangeFox-R12.0_1-m135m-BinaryE.tar recovery.img
```

> **Importante (Samsung AVB / Bootloader):**
> 1. Desbloqueie o bootloader (OEM Unlock + modo Download).
> 2. Na primeira instalação, flasheie um `vbmeta.img` desabilitado (`--flags 3`) junto com o `recovery.img` (no slot AP do Odin).
> 3. Entre imediatamente em Recovery (`Vol+` + `Power` com cabo USB conectado).
