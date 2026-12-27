# TWRP Device Tree — Samsung Galaxy M13 (SM-M135M / `m13`)

Device tree para compilar **TWRP 12.1** (ou **OrangeFox R11.1**) para o **Samsung Galaxy M13 (SM-M135M, `m13ub`)** — compatível também com variantes `SM-M135F` (`m13nsxx`) / `SM-M135FU` (`m13ins`).

## Base da Stock ROM

Os binários em `prebuilt/` (`kernel`, `dtb.img`, `dtbo.img`) e os parâmetros de boot/partição foram extraídos da Stock ROM oficial:

- **Modelo:** `SM-M135M` (`m13ub` / `OWO_ZTO`, compatível com `m13nsxx`)
- **Base Stock:** Android 14 / One UI 6.1 — Binário E (`UP1A.231005.007.M135MUBSEEZE2`, patch `2026-05-05`)
- **Kernel Stock:** `Linux 4.19.198-28701120` (ARM64 `Image`)
- **SoC:** Samsung Exynos 850 (`s5e3830` / `universal3830`)
- **Tela:** 6.6" PLS LCD, 1080×2408 (450 dpi, 60Hz)
- **Boot Header:** v2 (`base=0x10000000`, `pagesize=2048`, `kernel_offset=0x00008000`, `ramdisk_offset=0x01000000`, `tags_offset=0x00000100`)

## Como Compilar (TWRP 12.1 Minimal Manifest)

```bash
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git -b twrp-12.1
repo sync -c -j$(nproc --all) --no-clone-bundle --no-tags

# Copie esta pasta para device/samsung/m13
cp -r twrp_device_samsung_m13 device/samsung/m13

source build/envsetup.sh
export ALLOW_MISSING_DEPENDENCIES=true
lunch twrp_m13-eng
mka recoveryimage
```

## Gerando `.tar` para Flash via Odin / Heimdall

```bash
cd out/target/product/m13
tar -H ustar -cvf twrp-m135m.tar recovery.img
```

> **Importante (Samsung AVB / Bootloader):**
> 1. Desbloqueie o bootloader (OEM Unlock + modo Download).
> 2. Na primeira instalação, flasheie um `vbmeta.img` desabilitado (`--flags 3`) junto com o `recovery.img` (no slot AP do Odin).
> 3. Entre imediatamente em Recovery (`Vol+` + `Power` com cabo USB conectado), faça **Format Data** (`yes`) e flasheie o *multidisabler* se for usar Stock ROM.
