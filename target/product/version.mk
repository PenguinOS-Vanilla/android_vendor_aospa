#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

#
# Handle various build version information.
#
# Guarantees that the following are defined:
#     AOSPA_MAJOR_VERSION
#     AOSPA_MINOR_VERSION
#     AOSPA_BUILD_VARIANT
#

# This is the global AOSPA version flavor that determines the focal point
# behind our releases. This is bundled alongside $(AOSPA_MINOR_VERSION)
# and only changes per major Android releases.
AOSPA_MAJOR_VERSION := celerity

# The PenguinOS release, shown in About phone and the updater and used in package names.
# A build can override it with AOSPA_BUILDVERSION.
AOSPA_MINOR_VERSION := 17.1
ifdef AOSPA_BUILDVERSION
    AOSPA_MINOR_VERSION := $(AOSPA_BUILDVERSION)
endif

# Build Variants
#
# Alpha: Development / Test releases
# Beta: Public releases with CI
# Official: Public releases served by the updater
# Stable: Final Product | No Tagging
ifdef AOSPA_BUILDTYPE
  ifeq ($(AOSPA_BUILDTYPE), ALPHA)
      AOSPA_BUILD_VARIANT := alpha
  else ifeq ($(AOSPA_BUILDTYPE), BETA)
      AOSPA_BUILD_VARIANT := beta
  else ifeq ($(AOSPA_BUILDTYPE), OFFICIAL)
      AOSPA_BUILD_VARIANT := official
  else ifeq ($(AOSPA_BUILDTYPE), STABLE)
      AOSPA_BUILD_VARIANT := stable
  endif
else
  AOSPA_BUILD_VARIANT := unofficial
endif

# Displayed version (ro.aospa.version): the release, tagged unless official or stable.
AOSPA_DISPLAY_VERSION := $(AOSPA_MINOR_VERSION)

ifeq ($(filter official stable,$(AOSPA_BUILD_VARIANT)),)
    AOSPA_DISPLAY_VERSION += $(shell V1=$(AOSPA_BUILD_VARIANT); echo -n $${V1^})
endif

# Package basename. build/tools/package_name.py names the packages from the built
# target-files: PenguinOS-<release>-<build time, UTC>[-gms]-<device>.zip
AOSPA_VERSION := PenguinOS-$(AOSPA_MINOR_VERSION)

# Remove unwanted characters for zip naming
AOSPA_VERSION := $(shell echo -n $(AOSPA_VERSION) | tr -d '[:space:]')
