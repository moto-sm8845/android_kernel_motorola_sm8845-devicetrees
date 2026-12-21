# SPDX-License-Identifier: GPL-2.0
vendor := $(src)

ifeq ($(CONFIG_ARCH_CANOE),y)
DTC_INCLUDE += \
	$(srctree)/../vendor/motorola/sm8845-modules/qcom/opensource/audio-kernel/include \
	$(srctree)/../vendor/motorola/sm8845-modules/qcom/opensource/camera-kernel \
	$(srctree)/../vendor/motorola/sm8845-modules/qcom/opensource/synx-kernel
export DTC_INCLUDE
endif


ifneq "$(wildcard $(vendor)/qcom)" ""
	subdir-y += qcom
endif

# Silence all DTC warnings by default
DTC_FLAGS += -q
