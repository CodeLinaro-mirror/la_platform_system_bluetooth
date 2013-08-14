
LOCAL_PATH:= $(call my-dir)

ifeq ($(BOARD_HAVE_BLUETOOTH_BLUEZ), true)

include $(CLEAR_VARS)

LOCAL_MODULE       := stack.conf
LOCAL_MODULE_TAGS  := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_MODULE_PATH  := $(TARGET_OUT_ETC)/bluetooth
LOCAL_SRC_FILES    := stack.conf

include $(BUILD_PREBUILT)

endif #BOARD_HAVE_BLUETOOTH_BLUEZ
