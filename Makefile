c2forth_lua=	$(HOME)/stm32-chip-equates/c2forth.lua

ch32v003_url=	https://raw.githubusercontent.com/openwch/ch32v003/refs/heads/main/EVT/EXAM/SRC/Peripheral/inc/ch32v00x.h
ch32v203_url=	https://raw.githubusercontent.com/openwch/ch32v20x/refs/heads/main/EVT/EXAM/SRC/Peripheral/inc/ch32v20x.h

core003_url=	https://raw.githubusercontent.com/openwch/ch32v003/refs/heads/main/EVT/EXAM/SRC/Core/core_riscv.h
core203_url=	https://raw.githubusercontent.com/openwch/ch32v20x/refs/heads/main/EVT/EXAM/SRC/Core/core_riscv.h

all : process

.PHONY : fetch fixup process

fetch :
	curl -o ch32v003.h -L $(ch32v003_url)
	curl -o ch32v203.h -L $(ch32v203_url)
	curl -o core_003.h -L $(core003_url)
	curl -o core_203.h -L $(core203_url)

fixup :
	lua fixup.lua < core_003.h > core_fixed_003.h
	lua fixup.lua < core_203.h > core_fixed_203.h

process :
	lua $(c2forth_lua) ch32v003.h $(ch32v003_url) riscv > ch32v003.mu4
	lua $(c2forth_lua) ch32v203.h $(ch32v203_url) riscv > ch32v203.mu4
