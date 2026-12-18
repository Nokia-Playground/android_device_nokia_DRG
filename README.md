# Device Tree for Nokia 6.1 Plus

The Nokia 6.1 Plus/Nokia X6 (codenamed _"Drgaon"_, TLA _"DRG"_) is a mid-range smartphone from Nokia.
It was released in July 2018.

| Basic                   | Spec Sheet                                                                                                                     |
| -----------------------:|:------------------------------------------------------------------------------------------------------------------------------ |
| CPU                     | Octa-core 4x1.8 & 4x1.6 GHz Kryo 260 (Gold & Silver)                                                                           |
| Chipset                 | Qualcomm SDM660 Snapdragon 636                                                                                                 |
| GPU                     | Adreno 509                                                                                                                     |
| Memory                  | 4/6 GB RAM                                                                                                                     |
| Shipped Android Version | 8.1                                                                                                                            |
| Storage                 | 64 GB                                                                                                                          |
| Battery                 | Non-removable Li-Po 3060 mAh battery                                                                                           |
| Display                 | 1080 x 2280 pixels, 19:9 ratio (~432 ppi density)                                                                              |
| Camera (Back)           | 16 MP, f/2.0, 1.0µm, PDAF, 5 MP, f/2.4, (depth)                                                                                |
| Camera (Front)          | 16 MP, f/2.0, 1/3.1", 1.0µm                                                                                                    |

![Nokia 6.1 Plus](https://fdn2.gsmarena.com/vv/pics/nokia/nokia-x6-3.jpg)

## Build Instructions (CloverOS)

1. Create a working directory and initialize the CloverOS source tree (shallow clone with `--depth=1`):

```bash
mkdir -p clover_drg && cd clover_drg
repo init -u https://github.com/The-Clover-Project/manifest.git -b 17 --git-lfs --depth=1
```

2. Add the local manifest for Nokia 6.1 Plus (`DRG`):

```bash
mkdir -p .repo/local_manifests
curl -fsSL https://raw.githubusercontent.com/Nokia-Playground/android_device_nokia_DRG/Clover-4.x/drg.xml -o .repo/local_manifests/drg.xml
```

3. Sync the CloverOS source along with the device, common, kernel, and vendor repositories:

```bash
repo sync -c --force-sync --optimized-fetch --no-tags --no-clone-bundle --prune -j$(nproc --all)
```

4. Set up the build environment (with Core GMS), lunch, and build:

```bash
source build/envsetup.sh
export WITH_GMS=core

lunch clover_DRG-cp2a-userdebug
m clover
```

**Copyright 2020 - The LineageOS Project**
