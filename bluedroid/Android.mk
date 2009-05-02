ifeq ($(BOARD_HAVE_BLUETOOTH),true)

#
# libbluedroid
#

LOCAL_PATH:= $(call my-dir)

include $(CLEAR_VARS)

LOCAL_SRC_FILES := \
	bluetooth.c

LOCAL_C_INCLUDES := \
	$(call include-path-for, bluez-libs) \
        $(LOCAL_PATH)/include \
	system/bluetooth/bluez-clean-headers

ifneq (, $(filter qsd8250_surf qsd8250_ffa msm7201a_surf msm7201a_ffa, $(TARGET_PRODUCT)))
LOCAL_CFLAGS := -DQC_BT
endif

LOCAL_SHARED_LIBRARIES := \
	libcutils

LOCAL_MODULE := libbluedroid

include $(BUILD_SHARED_LIBRARY)


#
# bttest
#

include $(CLEAR_VARS)

LOCAL_SRC_FILES := bttest.c

LOCAL_C_INCLUDES := $(LOCAL_PATH)/include

LOCAL_SHARED_LIBRARIES := libbluedroid

LOCAL_MODULE_PATH := $(TARGET_OUT_OPTIONAL_EXECUTABLES)
LOCAL_MODULE_TAGS := eng
LOCAL_MODULE := bttest

include $(BUILD_EXECUTABLE)

endif
