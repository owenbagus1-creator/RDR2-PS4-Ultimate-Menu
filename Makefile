TARGET      := rdr2_ultimate.prx
SOURCES     := src
INCLUDES    := include

OO_PS4_TOOLCHAIN ?= /usr/local/OpenOrbis/PS4Toolchain

CC          := clang++
LD          := ld.lld
CREATE_FSELF:= $(OO_PS4_TOOLCHAIN)/bin/linux/create-fself

CFLAGS      := -cc1 -triple x86_64-scei-ps4-elf -munwind-tables -I"$(OO_PS4_TOOLCHAIN)/include" -I"$(OO_PS4_TOOLCHAIN)/include/c++/v1" -I$(INCLUDES) -O2 -std=c++17 -D__PS4__ -D__ORBIS__ -fPIC
LDFLAGS     := -m elf_x86_64 -pie --script "$(OO_PS4_TOOLCHAIN)/link.x" --eh-frame-hdr -L"$(OO_PS4_TOOLCHAIN)/lib" -lc -lkernel -lc++

CFILES      := $(wildcard $(SOURCES)/*.cpp)
OBJS        := $(CFILES:.cpp=.o)

all: $(TARGET)

$(TARGET): $(OBJS)
	$(LD) $(OBJS) -o temp.elf $(LDFLAGS)
	$(CREATE_FSELF) -in=temp.elf -out=$(TARGET) --libname="rdr2_ultimate" --paid 0x3800000000000011
	rm -f temp.elf $(OBJS)

%.o: %.cpp
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(TARGET) temp.elf $(OBJS)
