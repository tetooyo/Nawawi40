ARCHS = armv7
TARGET = iphone:clang:latest:7.0

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = Nawawi40
Nawawi40_FILES = main.m NawawiApp.m
Nawawi40_FRAMEWORKS = UIKit Foundation CoreGraphics
Nawawi40_CFLAGS = -fobjc-arc
Nawawi40_LDFLAGS = -lSystem -Wl,-undefined,dynamic_lookup

include $(THEOS_MAKE_PATH)/application.mk