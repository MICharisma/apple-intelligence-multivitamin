import Foundation
import MultivitaminSupport

enum F18E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: mktemp-1
        // focus: mktemp -d
        let part0 = #"""
        #!/bin/zsh
        set -eu
        umask 077
        work=$(mktemp -d)
        print -r -- "Lesson files in $work"
        """#
        // endregion: mktemp-1
        // region: fm-schema-object-2
        // focus: --array
        let part1 = #"""
        fm schema object --name RadioSplit --string funding --string destinations --array > "$work/rails.json"
        print -r -- "Simulated Lagos radio. Funding lightning. Destinations base, base. Preserve both hosts." > "$work/radio.txt"
        """#
        // endregion: fm-schema-object-2
        // region: fm-respond-3
        // focus: --schema
        let part2 = #"""
        fm respond --model system --no-stream --greedy --schema "$work/rails.json" \
          --save-transcript "$work/radio-session.json" "$(cat "$work/radio.txt")"
        """#
        // endregion: fm-respond-3
        return [part0, part1, part2].joined(separator: "\n") + "\n"
    }
}
