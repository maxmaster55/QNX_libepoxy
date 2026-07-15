# QNX aarch64le build wrapper for libepoxy (QNX-ported fork).
# STAGE / MESON_CROSS are normally passed in by the parent repo's build-deps.sh,
# but default to sane relative values for a standalone build.
BUILD_DIR   = build-qnx
STAGE       ?= stage
MESON_CROSS ?= qnx-aarch64le.ini

.PHONY: all clean

all: $(BUILD_DIR)/src/libepoxy.so

$(BUILD_DIR)/src/libepoxy.so: $(BUILD_DIR)/build.ninja
	ninja -C $(BUILD_DIR)

$(BUILD_DIR)/build.ninja:
	export PKG_CONFIG_LIBDIR=$(STAGE)/lib/pkgconfig && \
	meson setup $(BUILD_DIR) --cross-file $(MESON_CROSS) \
	  --default-library shared \
	  -Degl=yes -Dglx=no -Dx11=false

clean:
	rm -rf $(BUILD_DIR)
