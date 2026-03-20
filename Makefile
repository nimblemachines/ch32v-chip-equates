# We need the c2forth.lua script from stm32-chip-equates!
c2forth_lua=	$(HOME)/stm32-chip-equates/c2forth.lua

ch32v003_url=	https://raw.githubusercontent.com/openwch/ch32v003/refs/heads/main/EVT/EXAM/SRC/Peripheral/inc/ch32v00x.h
ch32v203_url=	https://raw.githubusercontent.com/openwch/ch32v20x/refs/heads/main/EVT/EXAM/SRC/Peripheral/inc/ch32v20x.h

core003_url=	https://raw.githubusercontent.com/openwch/ch32v003/refs/heads/main/EVT/EXAM/SRC/Core/core_riscv.h
core203_url=	https://raw.githubusercontent.com/openwch/ch32v20x/refs/heads/main/EVT/EXAM/SRC/Core/core_riscv.h

mu4_files=	ch32v003.mu4 ch32v203.mu4

all : $(mu4_files)

$(mu4_files) : Makefile

.PHONY : fetch clean

fetch :
	curl -o ch32v003.h -L $(ch32v003_url)
	curl -o ch32v203.h -L $(ch32v203_url)
	curl -o core_003.h -L $(core003_url)
	curl -o core_203.h -L $(core203_url)

%.mu4 : %.h
	lua $(c2forth_lua) $< $($*_url) riscv | \
		sed -e "s/stm32-chip-equates/ch32v-chip-equates/" > $@

clean :
	rm -f $(mu4_files)
