# =============================================================================
# Nosferatu OS - Global Software Definition
# =============================================================================
# This file contains the software stack and properties shared by all 
# Nosferatu OS devices. Hardware-specific HALs belong in platform common folders

# Custom packages
PRODUCT_PACKAGES += \
    KOReader \
    NosferatuLauncher \
    FBReader

# --- Performance & Low-RAM Tuning ---
# Global optimizations for devices with 1GB RAM or less
PRODUCT_PROPERTY_OVERRIDES += \
    ro.config.low_ram=true \
    ro.config.max_starting_bg=2 \
    debug.sf.nobootanimation=1 \
    ro.config.hw_quickboot=true \
    persist.sys.force_highendgfx=false

# Custom system props

TARGET_DEVICE_SYS_PROPS += device/nosferatu/common/system.prop

PRODUCT_COPY_FILES += \
    vendor/nosferatu/configs/preferred-apps.xml:system/etc/preferred-apps.xml \
    device/nosferatu/common/configs/default_permissions.xml:system/etc/default-permissions/nosferatu-permissions.xml

DEVICE_PACKAGE_OVERLAYS += device/nosferatu/common/overlay