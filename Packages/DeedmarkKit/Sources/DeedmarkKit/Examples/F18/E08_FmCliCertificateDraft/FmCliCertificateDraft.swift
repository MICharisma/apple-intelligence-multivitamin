import Foundation
import MultivitaminSupport

enum F18E08 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        // region: private-files
        // focus: umask 077
        let part0 = #"""
        #!/bin/zsh
        set -eu
        umask 077
        work=$(mktemp -d)
        print -r -- "Lesson files in $work"
        """#
        // endregion: private-files
        // region: fm-schema-object-2
        // focus: evidence.reference
        let part1 = #"""
        fm schema object --name CertificateDraft --string citation \
          --description "One sentence reporting the three cleared culverts." \
          --string evidence.reference --description "Copy A-12 exactly" \
          --string evidence.kind --description "Use agentTaskReport" > "$work/seal.json"
        python3 - "$work/seal.json" <<'PY'
        import json, pathlib, sys
        file = pathlib.Path(sys.argv[1])
        schema = json.loads(file.read_text())
        fields = schema["$defs"]["Evidence"]["properties"]
        fields["reference"]["enum"] = ["A-12"]
        fields["kind"]["enum"] = ["agentTaskReport"]
        file.write_text(json.dumps(schema))
        PY
        print -r -- "Copy the observation from public report A-12. The crew cleared three culverts in Accra." > "$work/accra.txt"
        """#
        // endregion: fm-schema-object-2
        // region: fm-respond-3
        // focus: --save-transcript
        let part2 = #"""
        fm respond --model system --no-stream --greedy --schema "$work/seal.json" \
          --save-transcript "$work/session.json" \
          "$(cat "$work/accra.txt")" > "$work/draft.json"
        cat "$work/draft.json"
        """#
        // endregion: fm-respond-3
        return [part0, part1, part2].joined(separator: "\n") + "\n"
    }
}
