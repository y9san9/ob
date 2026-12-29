package build

import "core:os"

PLATFORM :: ODIN_OS_STRING + "-" + ODIN_ARCH_STRING
PLATFORM_DIRECTORY :: ".ob/" + PLATFORM
PLATFORM_LINKER :: "-extra-linker-flags:\"-L" + PLATFORM_DIRECTORY + "\""
