TARGET := iphone:clang:9.3:9.0
ARCHS = armv7

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = iPodBatteryToggles

iPodBatteryToggles_FILES = Tweak.xm
iPodBatteryToggles_CFLAGS = -fobjc-arc
iPodBatteryToggles_USE_MODULES = 0
iPodBatteryToggles_LDFLAGS = -Wl,-undefined,dynamic_lookup

include $(THEOS_MAKE_PATH)/tweak.mk
