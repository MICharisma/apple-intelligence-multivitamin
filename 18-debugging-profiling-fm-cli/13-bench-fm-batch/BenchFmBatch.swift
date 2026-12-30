import Foundation
import MultivitaminSupport

enum F18E13 {
    @MainActor static func run(_ input: LessonInput) async throws -> String {
        let part0 = #"""
        #!/bin/zsh
        set -eu
        umask 077
        work=$(mktemp -d)
        print -r -- "Lesson files in $work"
        """#
        let part1 = #"""
        for panel in left center right; do
          fm respond --model system --no-stream \
            "Give one short contrast note about the $panel Palermo poster. Two inks, reversed curl." \
            > "$work/$panel.txt"
        done
        """#
        let part2 = #"""
        python3 - "$work" <<'PY'
        import json, pathlib, sys
        folder = pathlib.Path(sys.argv[1])
        rows = [{"input": (folder / (name + ".txt")).read_text().strip(), "expected": name}
                for name in ("left", "center", "right")]
        if not all(row["input"] for row in rows):
            raise SystemExit("One panel returned an empty note.")
        with (folder / "posters.json").open("w") as stream:
            json.dump(rows, stream, ensure_ascii=False, indent=2)
        print("MV_POSTER_BATCH=" + str(folder / "posters.json"))
        PY
        """#
        return [part0, part1, part2].joined(separator: "\n") + "\n"
    }
}
