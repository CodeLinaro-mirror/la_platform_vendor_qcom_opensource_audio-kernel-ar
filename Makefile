M?=$(PWD)
ifeq ($(TARGET_SUPPORT), pebble)
AUDIO_ROOT=$(M)
else
AUDIO_ROOT=$(KERNEL_SRC)/$(M)
endif

KBUILD_OPTIONS+=  AUDIO_ROOT=$(AUDIO_ROOT)

all: modules

%:
	$(MAKE) -C $(KERNEL_SRC) M=$(M) $@ $(KBUILD_OPTIONS)

clean:
	$(MAKE) -C $(KERNEL_SRC) M=$(M) clean

