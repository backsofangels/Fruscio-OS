# ========================================
# Fruscio OS - Emulator x86_64 Product Definition
# ========================================

# ===== Inherit Emulator Template ===== #
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_x86_64.mk)

# ===== Inherit Fruscio Customizations ===== #
$(call inherit-product, device/fruscio/common/common.mk)

# ===== Product Identity ===== #
PRODUCT_NAME := fruscio_emu_x86_64
PRODUCT_DEVICE := fruscio_emu_x86_64
PRODUCT_MODEL := FruscioOS-Emulator-x64
PRODUCT_BRAND := Fruscio
PRODUCT_MANUFACTURER := FruscioProject


PRODUCT_PROPERTY_OVERRIDES += \
    dalvik.vm.heapstartsize=8m \
    dalvik.vm.heapgrowthlimit=192m \
    dalvik.vm.heapsize=512m \
    dalvik.vm.heaptargetutilization=0.75 \
    dalvik.vm.heapminfree=512k \
    dalvik.vm.heapmaxfree=8m \
    dalvik.vm.isa.x86.variant=atom \
    dalvik.vm.isa.x86.features=default \
    ro.sf.lcd_density=480
