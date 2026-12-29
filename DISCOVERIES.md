# Discoveries

Each note below points to a reproduction in this workspace. The reference runs used Xcode 27.3 on a Mac with iOS 27.3 Simulator and macOS 27.3.

## Shortcut phrases need a visible provider

The first workspace build compiled the intents in the kits but the app’s extracted `autoShortcuts` array was empty. Registering the providers in the five app targets produced 13 shortcuts across the five apps. [F04E01](features/04-app-shortcuts-spotlight-action-button/) highlights both the registration and the action used by the lesson.

Build a scheme and inspect the built app’s `Metadata.appintents/extract.actionsdata`. On macOS look in `Contents/Resources`. The skill bundle also transforms into `Metadata.appintents/Skills.skillsc`. The [chapter 08 lessons](features/08-app-skills/) show the corresponding uncompiled Markdown. A successful extraction does not verify a spoken invocation.

## Local StoreKit needs an app host

The standalone test process had no local checkout environment. The [hosted test](Tests/StoreTests.swift) loads `Honorarium.storekit` and obtains the product list before checking the signed app transaction. The venue desk checks for Xcode’s environment again before purchase. Running the test exercises the €3 consumable, the Greda molds proof and its revocation, the advanced lesson and the membership expiry. The test waits for the wallet to reflect each change.

## Images and tool calls are separate observations

In [the plate-label exercise](features/12-tool-calling-system-tools/09-vision-work-bench-tool/), the Mac model sometimes requested the print rubric without calling OCR. The lesson checks the actual tool outputs and requests manual verification if one is missing. The iPhone simulator SDK also lacked the Foundation Models `OCRTool` overlay available to the Mac and device builds. The [simulator adapter](Packages/MultivitaminSupport/Sources/MultivitaminSupport/SimulatorTextReader.swift) uses Vision to read the same selected image.

## A model may decline a short welcome

The [listening room](features/16-model-abstraction-partners/11-honorarium-registry/) observed both a generated welcome and a declined response on separate runs. The host can choose the prepared line by typing `rehearsal`. To exercise the on-device path, run the [model suite](Tests/README.md#on-device-models) with `MV_DEVICE_LESSONS=F16E11`.

## Inspect the generated record

The [quince proof](scripts/fm/F18E06.zsh) constrains a reason to the three allowed values. It then checks the value and the type of the hour count before printing the result. A live run returned `lateProof` and integer `1`. The [Palermo recipe](scripts/fm/F18E13.zsh) also ran locally and its output passed through the actual [poster dataset loader](Tests/PosterBatch.swift). The offline recipe checks use a fixture command for repeatability.
