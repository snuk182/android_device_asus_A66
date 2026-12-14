# GNSS is disabled: the stock 4.1 gps.default.so blocks forever in
# locClientOpen() (QMI LOC service 16 cannot be allocated), which hangs
# system_server's GnssLocationProvider init and trips the watchdog.
# To re-enable: restore these lines, the gnss <hal> in manifest.xml and the
# gps.default.so copy in vendor/asus/A66/A66-vendor.mk.

# GPS permissions
#PRODUCT_COPY_FILES += \
#    frameworks/native/data/etc/android.hardware.location.gps.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.location.gps.xml

# GPS HIDL interfaces
#PRODUCT_PACKAGES += \
#    android.hardware.gnss@1.0-impl.msm8960 \
#    android.hardware.gnss@1.0-service.msm8960
