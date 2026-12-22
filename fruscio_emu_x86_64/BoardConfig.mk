# =============================================================================
# Fruscio OS - Shared x86_64 Emulator Hardware Configuration
# =============================================================================

# Include standard AOSP x86_64
include build/target/board/generic_x86_64/BoardConfig.mk

# Inherit shared hardware logic from the platform level
include device/fruscio/common/BoardConfig.mk

# Fruscio Emulator x86_64 - Architecture Specifics
LOCAL_PATH := $(call my-dir)

# Architecture settings
TARGET_CPU_VARIANT=generic
TARGET_ARCH := x86_64
TARGET_ARCH_VARIANT := x86_64
TARGET_CPU_ABI := x86_64

# Multi-lib: Allow 32-bit binaries to run on the 64-bit OS
TARGET_2ND_ARCH := x86
TARGET_2ND_ARCH_VARIANT := x86
TARGET_2ND_CPU_ABI := x86

BOARD_SEPOLICY_DIRS := \
    system/sepolicy/private \
    system/sepolicy/public \
    device/fruscio/fruscio_emu_x86_64/sepolicy

TARGET_USERIMAGES_SPARSE_EXT_DISABLED := true


# Default fingerprint is over the 91 byte property limit for this product name: drop the user from the build number.
BUILD_FINGERPRINT = Fruscio/$(TARGET_PRODUCT)/$(TARGET_DEVICE):$(PLATFORM_VERSION)/$(BUILD_ID)/$(shell date +%m%d%H%M):$(TARGET_BUILD_VARIANT)/$(BUILD_VERSION_TAGS)
