/*
   Example for darwin-arm64 and openssl build

   * .ob
   |
   |---* darmin-arm64-build (PLATFORM_BUILD_DIRECTORY)
   |   |
   |   *--- openssl: result of ./configure, some makefiles
   |
   |---* darwin-arm64 (PLATFORM_DIRECTORY)
   |   |
   |   *--- libssl.3.a
   |   *--- libcrypto.3.a
   |
   |   Dependencies that you need to link against
*/
package build

import "core:os"

PLATFORM :: ODIN_OS_STRING + "-" + ODIN_ARCH_STRING
PLATFORM_DIRECTORY :: ".ob/" + PLATFORM
PLATFORM_BUILD_DIRECTORY :: ".ob/" + PLATFORM + "-build"
PLATFORM_LINKER :: "-extra-linker-flags:\"-L" + PLATFORM_DIRECTORY + "\""
