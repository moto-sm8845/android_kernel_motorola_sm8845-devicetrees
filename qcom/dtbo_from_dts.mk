# SPDX-License-Identifier: GPL-2.0-only
# Techpack overlay sources use .dts rather than Linux 6.12's .dtso convention.
$(obj)/%.dtbo: $(src)/%.dts $(DTC) FORCE
	$(call if_changed_dep,dtc)
