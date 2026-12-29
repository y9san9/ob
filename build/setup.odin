/*
   Clean build intermediate artifacts that are required to be built by
   dependencies and store them in .ob folder. Checking native library artifacts
   makes it too easy to inject random code there.
*/
package build

import "core:os"
import "core:fmt"
import "core:flags"

Setup_Options :: struct {
    // Omit to setup all targets, or provide a specific list
    overflow: [dynamic]Setup_Target `usage:"Empty means all"`,
}

Setup_Target :: enum {
    // Add targets here
}

setup :: proc() {
    _ = os.make_directory_all(PLATFORM_DIRECTORY)
    if len(Setup_Target) == 0 {
        fmt.println("No setup action for this project")
    }
    options: Setup_Options
    flags.parse_or_exit(&options, os.args[1:], .Unix)
    for target in Setup_Target {
        switch target {
            // Targets that have a setup logic go here
        }
    }
}

setup_has_target :: proc(options: Setup_Options, target: Setup_Target) -> bool {
    if len(options.overflow) == 0 do return true
    for option_target in options.overflow {
        if option_target == target do return true
    }
    return false
}
