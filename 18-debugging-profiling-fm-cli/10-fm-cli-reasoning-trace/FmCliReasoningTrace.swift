import Foundation
import MultivitaminSupport

enum F18E10 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let part0 = #"""
        #!/bin/zsh
        set -eu
        umask 077
        work=$(mktemp -d)
        print -r -- "Lesson files in $work"
        """#
        let part1 = #"""
        prompt="Review the pause on the empty stair in Mapo panel seven. Two sentences."
        fm count-tokens "$prompt"
        """#
        let part2 = #"""
        if [[ "${MV_PCC_EVALS:-0}" != 1 ]]; then
          print -r -- "Cloud step skipped. Set MV_PCC_EVALS=1 to run the PCC example."
          exit 0
        fi
        fm respond --model pcc --no-stream --save-transcript "$work/panel.json" "$prompt"
        """#
        let part3 = #"""
        fm count-tokens --transcript "$work/panel.json"
        """#
        return [part0, part1, part2, part3].joined(separator: "\n") + "\n"
    }
}
