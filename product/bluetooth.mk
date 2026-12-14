# Bluetooth packages
PRODUCT_PACKAGES += \
    init.qcom.bt.sh

# Bluetooth properties
PRODUCT_PROPERTY_OVERRIDES += \
    ro.qualcomm.bt.hci_transport=smd

# The first BT enable after boot runs hciattach/hci_qcomm_init (Riva BT
# firmware download over SMD), which takes ~3.3 s; the stack's default
# startup timeout is 2900 ms, so the first enable always timed out and the
# HAL aborted in close(). Give it more time.
PRODUCT_PROPERTY_OVERRIDES += \
    bluetooth.enable_timeout_ms=10000
