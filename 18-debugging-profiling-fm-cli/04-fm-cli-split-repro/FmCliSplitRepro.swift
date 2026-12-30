import Foundation
import MultivitaminSupport

enum F18E04 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let part0 = #"""
        #!/bin/zsh
        set -eu
        umask 077
        work=$(mktemp -d)
        print -r -- "Lesson files in $work"
        """#
        let part1 = #"""
        fm schema object --name RadioSplit --string funding --string destinations --array > "$work/rails.json"
        print -r -- "Simulated Lagos radio. Funding lightning. Destinations base, base. Preserve both hosts." > "$work/radio.txt"
        """#
        let part2 = #"""
        fm respond --model system --no-stream --greedy --schema "$work/rails.json" \
          --save-transcript "$work/radio-session.json" "$(cat "$work/radio.txt")"
        """#
        return [part0, part1, part2].joined(separator: "\n") + "\n"
    }
}
