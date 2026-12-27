#
# Copyright (C) 2023-2026 The Android Open Source Project
# Copyright (C) 2023-2026 The TeamWin Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),m13)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
