[Defines]
  VENDOR_NAME                    = OPPO
  PLATFORM_NAME                  = r11s
  PLATFORM_GUID                  = 28f1a3bf-193a-47e3-a7b9-5a435eaab2ee
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010019
  OUTPUT_DIRECTORY               = Build/$(PLATFORM_NAME)
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = DEBUG|RELEASE
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = Platform/Qualcomm/sdm660/sdm660.fdf
  DEVICE_DXE_FV_COMPONENTS       = Platform/OPPO/sdm660/r11x.fdf.inc

!include Platform/Qualcomm/sdm660/sdm660.dsc

[BuildOptions.common]
  # SimpleInit GUI disabled for r11s (it crashes in UEFI); use Boot Manager instead
  GCC:*_*_AARCH64_CC_FLAGS =

[PcdsFixedAtBuild.common]
  # 6 GiB board: describe the full DRAM span (base 0x80000000 + 0x180000000)
  gArmTokenSpaceGuid.PcdSystemMemorySize|0x180000000

  gQcomTokenSpaceGuid.PcdMipiFrameBufferWidth|1080
  gQcomTokenSpaceGuid.PcdMipiFrameBufferHeight|2160

  # Simple Init
  gSimpleInitTokenSpaceGuid.PcdGuiDefaultDPI|300

  gRenegadePkgTokenSpaceGuid.PcdDeviceVendor|"OPPO"
  gRenegadePkgTokenSpaceGuid.PcdDeviceProduct|"R11S"
  gRenegadePkgTokenSpaceGuid.PcdDeviceCodeName|"r11s"
