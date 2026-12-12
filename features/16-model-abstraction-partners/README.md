# Model abstraction layer and partner model integrations

LanguageModel protocol, partner models, Core ML / MLX-style backends.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **LanguageModel protocol tip desk** — planned · host `Honorarium` · `01-language-model-protocol-tip`
02. **StoreKit partner reroute** — planned · host `Honorarium` · `02-storekit-partner-reroute`
03. **MLX multi-chain bounty memo** — planned · host `Hashpurse` · `03-mlx-bounty-local`
04. **CoreAI cross-chain split helper** — planned · host `Hashpurse` · `04-coreai-split-helper`
05. **Chit protocol swap** — planned · host `Chitbook` · `05-chit-protocol-swap`
06. **Partner off by default** — planned · host `Chitbook` · `06-partner-off-default`
07. **Deedmark protocol draft** — planned · host `Deedmark` · `07-deedmark-protocol-draft`
08. **Partner evidence summarizer** — planned · host `Deedmark` · `08-partner-evidence-summarizer`
09. **Bench backend matrix** — planned · host `Painted Bench` · `09-bench-backend-matrix`
10. **Partner rubric fine-tune note** — planned · host `Painted Bench` · `10-partner-rubric-finetune-note`
11. **Honorarium model registry** — planned · host `Honorarium` · `11-honorarium-registry`
12. **Chitbook mock model** — planned · host `Chitbook` · `12-chitbook-mock-model`
13. **Hashpurse partner fee-tone adapter** — planned · host `Hashpurse` · `13-hashpurse-remote-partner`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | generic SessionFactory<M: LanguageModel> |
| 02 | Honorarium | adapter boundary documentation + code |
| 03 | Hashpurse | MLXLanguageModel generating multi-chain ChainMemo |
| 04 | Hashpurse | CoreAILanguageModel → Generable SplitPlan |
| 05 | Chitbook | dependency-injected LanguageModel |
| 06 | Chitbook | flag-gated model registry |
| 07 | Deedmark | any LanguageModel vs generic |
| 08 | Deedmark | two-model pipeline with trust boundary |
| 09 | Painted Bench | ModelBackend enum → LanguageModel |
| 10 | Painted Bench | adapter returning same @Generable types |
| 11 | Honorarium | actor ModelRegistry: Sendable |
| 12 | Chitbook | fake LanguageModel for previews/tests |
| 13 | Hashpurse | URLSession LanguageModel conformer, simulated chains only |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
