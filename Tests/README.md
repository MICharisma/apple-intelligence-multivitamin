# Run the checks

Use the repository root for these commands. The [catalog](../CATALOG.md) identifies each lesson’s host. The following checks exercise different parts of a lesson.

## Catalog and fixture scripts

```sh
python3 scripts/generate_catalog.py --check
python3 scripts/validate_catalog.py
python3 scripts/validate_scaffold.py
python3 Tests/check_recipes.py
```

The first three use the Python 3.10+ standard library. They verify 234 entries, local paths, Swift regions and exact focus text, chapter coverage, generated files, Xcode projects, skill bundles and StoreKit configuration. The last requires zsh and runs all five recipes against a temporary `fm` stub, including both branches of the cloud recipe.

## Packages and apps

Use Xcode 27.3 or later on a Mac. Swift Testing covers the five desks, sample inputs, transfer routes, skill and script parity and model-independent logic.

```sh
for package in Packages/*; do
  swift test --package-path "$package" || exit 1
done

for app in Honorarium Hashpurse Chitbook Deedmark PaintedBench; do
  xcodebuild -workspace AppleIntelligenceMultivitamin.xcworkspace \
    -scheme "$app" -destination 'platform=macOS' CODE_SIGNING_ALLOWED=NO build || exit 1
done
```

In Xcode, select a simulator with iOS 27.3 or newer, choose the scheme and run **Product → Test**. To use the command line, set `SIMULATOR_ID` to a UDID listed by `xcrun simctl list devices available`.

```sh
for app in Honorarium Hashpurse Chitbook Deedmark PaintedBench; do
  xcodebuild -workspace AppleIntelligenceMultivitamin.xcworkspace \
    -scheme "$app" -destination "platform=iOS Simulator,id=$SIMULATOR_ID" \
    -parallel-testing-enabled NO test || exit 1
done
```

- **IntentTests** launches the app, runs a first lesson and exercises the chapter 09 definitions and actions in the installed app. These tests need an app host and a running simulator.
- **HonorariumStoreTests** uses `SKTestSession` and the Portuguese StoreKit file on a test simulator. It clears the local test history at the beginning and end. Use a disposable simulator if you want to keep an existing practice wallet. The tests exercise a tip, purchase, revoked unlock, active lesson and expired membership.
- **Evaluations** runs the chapter 17 metrics and the Painted Bench poster loader. On a Mac, use `-only-testing:PaintedBenchEvaluations` with the matching scheme to isolate a bundle. See the individual lesson source for fixture scores, optional model judges and live switches.
- Select **Honorarium** in the Run action with `Honorarium.storekit` for an interactive checkout. Never enter App Store credentials for these examples. Try F06E01 before and after unlocking Greda molds.

## On-device models

Use an Apple Intelligence Mac with a ready local model. The optional harness draws its own sample cards and supplies only the lesson defaults. It skips the Spotlight, store and cloud paths. No Photos access is needed.

```sh
MV_DEVICE_LESSONS=F13E10 swift test --package-path Tests/ModelWalkthroughs --filter runLocalModelLessons
MV_DEVICE_LESSONS=all swift test --package-path Tests/ModelWalkthroughs --filter runLocalModelLessons
```

A chapter prefix such as `F11` also works. The test exercises each matching runner and checks for a nonempty result. A model can decline, omit a tool or write different prose each time. Inspect the transcript and reported calls before judging the content. For the two review prompts the harness declines by default.

## Terminal to Evaluations

Check `fm license --status` on the Mac. The scripts require the model tools and an accepted license. Run the scripts from [chapter 18](../scripts/fm/) individually, for example `zsh scripts/fm/F18E06.zsh`. They use a private temporary directory and print its location. Keep generated transcripts out of source control.

```sh
zsh scripts/fm/F18E13.zsh
```

Copy the final `MV_POSTER_BATCH` assignment from that run into the current shell. Then pass that path to the macOS test runner.

```sh
TEST_RUNNER_MV_POSTER_BATCH="$MV_POSTER_BATCH" xcodebuild \
  -workspace AppleIntelligenceMultivitamin.xcworkspace -scheme PaintedBench \
  -destination 'platform=macOS' -only-testing:PaintedBenchEvaluations test
```

Look for “Reading the fm poster batch”. Without the variable, [PosterBatch.swift](PosterBatch.swift) runs with its own three labeled rows.

## Optional services

For live cloud examples use a device and signed host with the [managed Private Cloud Compute capability](https://developer.apple.com/private-cloud-compute/). For an app target with appropriate provisioning, set `MULTIVITAMIN_PCC_ENTITLEMENTS` to `../PrivateCloudCompute.entitlements`. Keep it unset for ordinary builds. For model evaluations the **process running the test** also needs the capability. The default standalone test runner makes no live cloud requests. Only opt in with `MV_PCC_EVALS=1` for a configured run of the two Painted Bench comparisons or F18E10. This can send the fictional sample text to Apple.

[Optional local adapters](../ARCHITECTURE.md#optional-models) need compatible weights. Siri AI discovery, live cloud responses and actual camera input require separate checks on a suitable device.
