import Foundation
import MultivitaminSupport

enum F18E06 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let part0 = #"""
        #!/bin/zsh
        set -eu
        umask 077
        work=$(mktemp -d)
        print -r -- "Lesson files in $work"
        """#
        let part1 = #"""
        fm schema object --name OvertimeSlip --string reason \
          --description "Use lateProof for a corrected impression, pressCleanup for washing or delivery for transport." \
          --integer hours --description "Number of hours from 1 to 24" > "$work/slip.json"
        python3 - "$work/slip.json" <<'PY'
        import json, pathlib, sys
        file = pathlib.Path(sys.argv[1])
        schema = json.loads(file.read_text())
        schema["properties"]["reason"]["enum"] = ["lateProof", "pressCleanup", "delivery"]
        file.write_text(json.dumps(schema))
        PY
        """#
        let part2 = #"""
        fm respond --model system --no-stream --greedy --schema "$work/slip.json" \
          "One hour correcting the quince impression after closing." > "$work/result.json"
        """#
        let part3 = #"""
        python3 - "$work/result.json" <<'PY'
        import json, sys
        with open(sys.argv[1]) as stream:
            slip = json.load(stream)
        if slip.get("reason") != "lateProof" or type(slip.get("hours")) is not int or slip["hours"] != 1:
            raise SystemExit("Review the reason and hours before posting.")
        print("One hour of proofing. The book is unchanged.")
        PY
        """#
        return [part0, part1, part2, part3].joined(separator: "\n") + "\n"
    }
}
