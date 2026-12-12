# Settings for compiling netrani camera architecture

# Localized KCONFIG settings
CONFIG_SPECTRA_ISP := y
CONFIG_SPECTRA_ICP := y
CONFIG_SPECTRA_TFE := y
CONFIG_SPECTRA_CRE := y
CONFIG_SPECTRA_SENSOR := y

# Flags to pass into C preprocessor
ccflags-y += -DCONFIG_SPECTRA_ISP=1
ccflags-y += -DCONFIG_SPECTRA_ICP=1
ccflags-y += -DCONFIG_SPECTRA_TFE=1
ccflags-y += -DCONFIG_SPECTRA_CRE=1
ccflags-y += -DCONFIG_SPECTRA_SENSOR=1
KBUILD_CPPFLAGS +=  -D__NO_FORTIFY

# Motorola portov: gc32e1 front sensor needs the special probe path and
# the pre-powerup / OTP delay handling. The per-product portov.mk is not
# picked up by the kernel module build, so enable it in the parrot base.
CONFIG_CAM_SENSOR_PROBE_DEBUG := y
CONFIG_MOT_SENSOR_PRE_POWERUP := y
CONFIG_CAM_OTP_TIMEDELAY_SOUTION := y
ccflags-y += -DCONFIG_CAM_SENSOR_PROBE_DEBUG=1
ccflags-y += -DCONFIG_MOT_SENSOR_PRE_POWERUP=1
ccflags-y += -DCONFIG_CAM_OTP_TIMEDELAY_SOUTION=1
