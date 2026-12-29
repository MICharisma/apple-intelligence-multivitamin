#!/usr/bin/env python3
"""Generate multivitamin.json, CATALOG.md, and feature README stubs from the roster."""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

MEGA_APPS = {
    "honorarium": "Honorarium",
    "hashpurse": "Hashpurse",
    "chitbook": "Chitbook",
    "deedmark": "Deedmark",
    "painted-bench": "Painted Bench",
}

FEATURES: list[dict] = [
    {
        "id": "01-app-intent-actions",
        "title": "App Intent actions, parameters, and return values",
        "summary": "Core AppIntent perform(), @Parameter, and IntentResult shapes.",
        "covers": [
            "AppIntent",
            "@Parameter",
            "IntentResult",
            "OpensIntent",
            "ReturnsValue",
            "ProvidesDialog",
        ],
    },
    {
        "id": "02-dialogs-confirmations-snippets",
        "title": "Dialogs, confirmations, and SwiftUI result snippets",
        "summary": "RequestConfirmation, dialog strings, and SnippetIntent / SwiftUI results.",
        "covers": [
            "requestConfirmation",
            "IntentDialog",
            "ShowsSnippetIntent",
            "SnippetIntent",
            "SwiftUI result views",
        ],
    },
    {
        "id": "03-app-entities-and-queries",
        "title": "AppEntity modeling and EntityQuery variants",
        "summary": "AppEntity, EntityQuery, EntityStringQuery, EnumerableEntityQuery.",
        "covers": [
            "AppEntity",
            "EntityQuery",
            "EntityStringQuery",
            "EnumerableEntityQuery",
            "EntityProperty",
        ],
    },
    {
        "id": "04-app-shortcuts-spotlight-action-button",
        "title": "AppShortcutsProvider, phrases, Spotlight, and Action Button",
        "summary": "App Shortcuts phrases, Spotlight invocation, Action Button intents.",
        "covers": [
            "AppShortcutsProvider",
            "AppShortcut",
            "phrases",
            "Spotlight",
            "Action Button",
        ],
    },
    {
        "id": "05-spotlight-semantic-indexing",
        "title": "Spotlight semantic indexing and onscreen awareness",
        "summary": "IndexedEntity, semantic search, and onscreen content awareness.",
        "covers": [
            "IndexedEntity",
            "CSSearchableItem",
            "onscreen awareness",
            "AssistantSchemas",
        ],
    },
    {
        "id": "06-app-schemas-content-transfer",
        "title": "App Schemas and cross-app content transfer",
        "summary": "Typed App Schemas and transferring content between mega-apps.",
        "covers": [
            "AppEnum schemas",
            "AssistantSchema",
            "content transfer",
            "OpenURLIntent bridges",
        ],
    },
    {
        "id": "07-siri-ai-tool-intents",
        "title": "Siri AI tool intents and generable / transient entities",
        "summary": "@AppIntent(.tool), visibility, @AppEntity(.generable), TransientAppEntity.",
        "covers": [
            "@AppIntent(.tool)",
            "visibility: .internal",
            "@AppEntity(.generable)",
            "TransientAppEntity",
            "ToolIntent metadata",
        ],
    },
    {
        "id": "08-app-skills",
        "title": "App Skills for multi-step Siri orchestration",
        "summary": "Skills.skillsbundle with SKILL.md guiding multi-tool workflows.",
        "covers": [
            "Skills.skillsbundle",
            "SKILL.md",
            "frontmatter name/description",
            "multi-step orchestration guidance",
        ],
    },
    {
        "id": "09-app-intents-testing",
        "title": "AppIntentsTesting for intents and queries",
        "summary": "Out-of-process AppIntentsTesting scaffolding for agents (not product UI).",
        "covers": [
            "AppIntentsTesting",
            "XCUITest bundle",
            "intent-by-name APIs",
            "entity query tests",
        ],
    },
    {
        "id": "10-system-language-model",
        "title": "SystemLanguageModel sessions, instructions, and availability",
        "summary": "On-device LanguageModelSession, instructions, and availability checks.",
        "covers": [
            "SystemLanguageModel",
            "LanguageModelSession",
            "Instructions",
            "availability",
            "transcript",
        ],
    },
    {
        "id": "11-generable-and-guide",
        "title": "@Generable and @Guide structured output and streaming partials",
        "summary": "Structured generation with guides and streaming partially generated values.",
        "covers": [
            "@Generable",
            "@Guide",
            "respond(to:generating:)",
            "streamResponse",
            "PartiallyGenerated",
        ],
    },
    {
        "id": "12-tool-calling-system-tools",
        "title": "Tool calling and system tools (Vision and Spotlight)",
        "summary": "Tool protocol, custom tools, and system Vision / Spotlight tools.",
        "covers": [
            "Tool",
            "LanguageModelSession tools:",
            "Vision system tool",
            "Spotlight system tool",
        ],
    },
    {
        "id": "13-image-understanding",
        "title": "Image understanding with the on-device model",
        "summary": "Feeding images into on-device sessions for evidence and critique.",
        "covers": [
            "image prompts",
            "Vision framework handoff",
            "multimodal session inputs",
        ],
    },
    {
        "id": "14-private-cloud-compute",
        "title": "PrivateCloudComputeLanguageModel",
        "summary": "32K context, reasoning levels, quotas, and on-device fallbacks.",
        "covers": [
            "PrivateCloudComputeLanguageModel",
            "contextOptions.reasoningLevel",
            "32K context",
            "daily quotas",
            "on-device fallback",
        ],
    },
    {
        "id": "15-agentic-flows",
        "title": "Agentic flows, DynamicProfile, and context management",
        "summary": "Combining on-device and PCC models with DynamicProfile and context budgets.",
        "covers": [
            "DynamicProfile",
            "multi-model sessions",
            "context size APIs",
            "agent loops",
        ],
    },
    {
        "id": "16-model-abstraction-partners",
        "title": "Model abstraction layer and partner model integrations",
        "summary": "LanguageModel protocol, partner models, Core ML / MLX-style backends.",
        "covers": [
            "LanguageModel protocol",
            "partner model adapters",
            "CoreAILanguageModel",
            "MLXLanguageModel",
        ],
    },
    {
        "id": "17-evaluations-framework",
        "title": "Evaluations framework",
        "summary": "Datasets, rubrics, and comparing on-device vs PCC and reasoning levels.",
        "covers": [
            "Evaluations",
            "datasets",
            "rubrics / evaluators",
            "Swift Testing integration",
            "on-device vs PCC comparison",
        ],
    },
    {
        "id": "18-debugging-profiling-fm-cli",
        "title": "Debugging, token/latency profiling, and the fm CLI",
        "summary": "Instrumentation, token counts, latency, and macOS fm CLI recipes.",
        "covers": [
            "token counting APIs",
            "latency profiling",
            "transcript inspection",
            "fm CLI",
        ],
    },
]

# Each feature: list of 13 dicts with id, title, megaApp, setting, scenario, idiom
# fmt: off
EXAMPLES: dict[str, list[dict]] = {
    "01-app-intent-actions": [
        {"id": "01-lisbon-belem-tip-jar", "title": "Lisbon Belém tip jar", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "Inês Carvalho tips the Christmas counter €3 via a TipBelémJar intent that takes a Decimal @Parameter and returns ProvidesDialog.", "idiom": "struct TipBelémJar: AppIntent with Decimal @Parameter and .result(dialog:)"},
        {"id": "02-kyoto-koto-unlock-pack", "title": "Kyoto koto unlock pack", "megaApp": "honorarium", "setting": "Koto Workshop, Kyoto", "scenario": "Haruto Mori unlocks the advanced fingering pack; perform() throws a typed StoreKit error mapped to IntentError.", "idiom": "async throws perform() mapping Product.PurchaseError into IntentError.message"},
        {"id": "03-reykjavik-turbine-bounty-post", "title": "Reykjavík Base bounty post", "megaApp": "hashpurse", "setting": "Hellisheiði Turbine Desk, Reykjavík", "scenario": "Sigríður Jónsdóttir posts a blade-repair bounty funded on simulated Base; @Parameter includes ChainID and returns OpensIntent to the bounty detail.", "idiom": "AppIntent with ChainID AppEnum @Parameter + OpensIntent"},
        {"id": "04-seoul-webtoon-split-plan", "title": "Seoul cross-chain split plan", "megaApp": "hashpurse", "setting": "Mapo Webtoon Bench, Seoul", "scenario": "Ji-woo Park creates a three-way panel-cleanup split with SplitLeg entities paying Solana, Lightning, and Base addresses.", "idiom": "@Parameter var legs: [SplitLegEntity] each carrying ChainAddress"},
        {"id": "05-fabriano-damp-pack-credit", "title": "Fabriano damp-pack credit", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Chiara Fioravanti issues a shift credit in sheets; returns ReturnsValue<Int> for the new balance.", "idiom": "IntentResult & ReturnsValue<Int>"},
        {"id": "06-tbilisi-quince-iou", "title": "Tbilisi quince IOU", "megaApp": "chitbook", "setting": "Vera District Print Room, Tbilisi", "scenario": "Nino Beridze records an IOU to Oliwia Wróbel with an optional note parameter defaulting to empty.", "idiom": "@Parameter(default:) optional String plus Entity parameter"},
        {"id": "07-kiyomizu-dawn-seal", "title": "Kiyomizu dawn seal", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Aiko Tanaka mints a dawn-sweep certificate from an EvidenceBundle entity and returns a dialog + value.", "idiom": "combined ProvidesDialog & ReturnsValue<CertificateEntity>"},
        {"id": "08-accra-silt-report-cert", "title": "Accra silt-report certificate", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "Kwame Mensah certifies an agent-filed silt report using an enum @Parameter for seal grade.", "idiom": "AppEnum-backed @Parameter for SealGrade"},
        {"id": "09-albertina-impression-assay", "title": "Albertina impression assay", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Elif Berger starts an assay on impression ALB-441 with a perform that returns a ContinuableIntent-style follow-up stub description.", "idiom": "perform() returning .result(value:) of a draft ScoreCard id"},
        {"id": "10-cape-town-arrangement-score", "title": "Cape Town arrangement score", "megaApp": "painted-bench", "setting": "District Six Listening Room, Cape Town", "scenario": "Thandiwe Nkosi scores a highlife arrangement; uses @Parameter(title:description:) richly for Siri.", "idiom": "heavy parameter metadata titles/descriptions without tool trait yet"},
        {"id": "11-bergen-boatwright-tip-hour", "title": "Bergen boatwright tip-hour", "megaApp": "honorarium", "setting": "Bergen Boatwright Shed", "scenario": "Lars Haugen tips for an extra lofting hour using a Measurement-backed parameter wrapper encoded as Double minutes.", "idiom": "custom @Parameter constrained(to: .greaterThan(0))"},
        {"id": "12-lucanas-second-card-settle", "title": "Lucanas second-card settle", "megaApp": "chitbook", "setting": "Lucanas Shearing Nail, Peru", "scenario": "Marisol Quispe settles two IOUs in one intent via a PairSettlement parameter struct that is Codable/Transferable-flavored as AppEntity.", "idiom": "nested entity parameter representing a pair of chit ids"},
        {"id": "13-wellington-ferry-payout", "title": "Wellington Lightning tip-out", "megaApp": "hashpurse", "setting": "Wellington Ferry Co-op", "scenario": "Aroha Tamati releases a crew tip-out as simulated Lightning invoices with BTC on-chain fallback; @MainActor updates an observable multi-chain purse.", "idiom": "@MainActor AppIntent mutating @Observable MultiChainWalletStore"},
    ],
    "02-dialogs-confirmations-snippets": [
        {"id": "01-oaxaca-mold-unlock-confirm", "title": "Oaxaca mold unlock confirm", "megaApp": "honorarium", "setting": "Oaxaca Clay Guild shopfront", "scenario": "Yaretzi Morales confirms a non-consumable mold unlock with requestConfirmation before StoreKit purchase.", "idiom": "perform() calls requestConfirmation(resultActionName:dialog:)"},
        {"id": "02-lyon-family-seat-dialog", "title": "Lyon family seat dialog", "megaApp": "honorarium", "setting": "Lyon Marionette Coop", "scenario": "Camille Dupont restores a shared family entitlement and shows a localized IntentDialog with interpolations.", "idiom": "IntentDialog(stringLiteral:) with \\(member.name) interpolation"},
        {"id": "03-buenos-aires-festival-split-confirm", "title": "Buenos Aires Ethereum/Base split confirm", "megaApp": "hashpurse", "setting": "Palermo Print Collective, Buenos Aires", "scenario": "Lucía Fernández confirms a five-way festival tip-out that escrows on Ethereum and pays legs on Base before simulated release.", "idiom": "NeedsConfirmation summarizing per-leg chain + fee"},
        {"id": "04-lagos-radio-tip-snippet", "title": "Lagos Lightning tip snippet", "megaApp": "hashpurse", "setting": "Lagos Market Radio", "scenario": "Adaeze Okonkwo tips via a simulated Lightning invoice and shows a SwiftUI snippet of host splits settling to Base wallets.", "idiom": "SnippetIntent showing LightningInvoice + Base ChainAddress legs"},
        {"id": "05-haarlem-bite-tally-dialog", "title": "Haarlem bite tally dialog", "megaApp": "chitbook", "setting": "Haarlem Bite Bench", "scenario": "Bram Visser hears a spoken dialog summarizing acid-bath favor tallies for the morning.", "idiom": "ProvidesDialog only, no UI snippet"},
        {"id": "06-arequipa-kilo-credit-snippet", "title": "Arequipa kilo-credit snippet", "megaApp": "chitbook", "setting": "Arequipa Scour Shed", "scenario": "Sofía Huamán displays a SwiftUI kilo balance chip as the intent result.", "idiom": "result(value:snippetIntent:)"},
        {"id": "07-lyon-repair-thread-confirm", "title": "Lyon repair-thread confirm", "megaApp": "deedmark", "setting": "Lyon Marionette Coop", "scenario": "Émile Renaud confirms sealing a certificate from a message thread after previewing attendees.", "idiom": "confirmation dialog listing entity display representations"},
        {"id": "08-accra-revoke-seal-dialog", "title": "Accra revoke-seal dialog", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "Ama Boateng revokes a silt certificate with a stern dialog and RequiresConfirmation habit.", "idiom": "static let isDiscoverable + confirmation for destructive intent"},
        {"id": "09-mapo-panel-score-snippet", "title": "Mapo panel score snippet", "megaApp": "painted-bench", "setting": "Mapo Concept Lab, Seoul", "scenario": "Min-jun Lee returns a ScoreCard snippet with rubric meters after assay.", "idiom": "SwiftUI Chart-free meter strip inside SnippetIntent view"},
        {"id": "10-vienna-impression-dialog", "title": "Vienna impression dialog", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Greta Lang dialog-only announces plate wear before offering a follow-up assay.", "idiom": "dialog then OpensIntent to StartBenchCritiqueIntent"},
        {"id": "11-tallinn-fiddle-tip-confirm", "title": "Tallinn fiddle tip confirm", "megaApp": "honorarium", "setting": "Tallinn Fiddle Atelier", "scenario": "Liis Kask confirms a consumable extra-hour tip with a custom confirm label in Estonian/English.", "idiom": "LocalizedStringResource confirmation action name"},
        {"id": "12-qamsar-still-settle-snippet", "title": "Qamsar still settle snippet", "megaApp": "chitbook", "setting": "Qamsar Still House, Iran", "scenario": "Parisa Karimi settles cook chits and shows a two-column before/after snippet.", "idiom": "SnippetIntent with side-by-side Text rows"},
        {"id": "13-chiang-mai-escrow-confirm", "title": "Chiang Mai Solana escrow confirm", "megaApp": "hashpurse", "setting": "Chiang Mai Loom Lab", "scenario": "Siriwan Chaiyasit confirms releasing loom-bounty escrow on simulated Solana with prioritization-fee quote in the dialog.", "idiom": "dialog ParameterSummary including FeeQuote + ConfirmationPolicy"},
    ],
    "03-app-entities-and-queries": [
        {"id": "01-lisbon-offering-entity", "title": "Lisbon offering entity", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "SeasonalOfferingEntity with @Property display and a default Query finding Christmas packs.", "idiom": "AppEntity + EntityQuery defaultQuery results"},
        {"id": "02-cape-town-patron-string-query", "title": "Cape Town patron string query", "megaApp": "honorarium", "setting": "District Six Listening Room, Cape Town", "scenario": "PatronMemberEntity resolved by fuzzy stage-name via EntityStringQuery.", "idiom": "EntityStringQuery entities(matching:)"},
        {"id": "03-reykjavik-wallet-enumerable", "title": "Reykjavík multi-chain wallet enumerable", "megaApp": "hashpurse", "setting": "Hellisheiði Turbine Desk, Reykjavík", "scenario": "WalletEntity enumerable lists Hellisheiði purses; each wallet exposes ChainAddress children for Base and Ethereum.", "idiom": "EnumerableEntityQuery over WalletEntity with nested ChainAddress"},
        {"id": "04-seoul-bounty-property-query", "title": "Seoul bounty-by-chain property query", "megaApp": "hashpurse", "setting": "Mapo Webtoon Bench, Seoul", "scenario": "BountyBriefEntity filtered with EntityPropertyQuery on status, funding ChainID, and lamports/wei minor units.", "idiom": "EntityPropertyQuery comparing chainID + minorUnitAmount"},
        {"id": "05-fabriano-chit-entity", "title": "Fabriano chit entity", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "ChitEntity with TypeDisplayRepresentation and custom DisplayRepresentation images.", "idiom": "displayRepresentation computed from domain state"},
        {"id": "06-tbilisi-counterparty-string", "title": "Tbilisi counterparty string query", "megaApp": "chitbook", "setting": "Vera District Print Room, Tbilisi", "scenario": "CounterpartyEntity matched by Georgian transliteration strings.", "idiom": "EntityStringQuery with normalized folding"},
        {"id": "07-kiyomizu-certificate-query", "title": "Kiyomizu certificate query", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "CertificateEntity query by seal date range using suggestedEntities.", "idiom": "suggestedEntities() for recents"},
        {"id": "08-wellington-evidence-enumerable", "title": "Wellington evidence enumerable", "megaApp": "deedmark", "setting": "Wellington Ferry Co-op", "scenario": "EvidenceKind as AppEnum plus EvidenceBundleEntity enumerable for the day’s attestations.", "idiom": "AppEnum + EnumerableEntityQuery together"},
        {"id": "09-albertina-work-entity", "title": "Albertina work entity", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "WorkOnBenchEntity with IdentifierMode and stable IDs across launches.", "idiom": "defaultQuery entities(for: [ID])"},
        {"id": "10-buenos-aires-rubric-query", "title": "Buenos Aires rubric query", "megaApp": "painted-bench", "setting": "Palermo Poster Atelier, Buenos Aires", "scenario": "RubricEntity string query across Spanish titles for poster series.", "idiom": "EntityStringQuery returning ranked matches"},
        {"id": "11-bergen-entitlement-property", "title": "Bergen entitlement property query", "megaApp": "honorarium", "setting": "Bergen Boatwright Shed", "scenario": "EntitlementReceiptEntity filtered by product id property.", "idiom": "EntityPropertyQuery equality on productID"},
        {"id": "12-la-paz-tally-enumerable", "title": "La Paz tally enumerable", "megaApp": "chitbook", "setting": "La Paz Shawl Counter", "scenario": "TallyMarkEntity enumerable for the handful of open spoken-markup IOUs.", "idiom": "small-N EnumerableEntityQuery"},
        {"id": "13-tallinn-signer-string", "title": "Tallinn signer + chain string query", "megaApp": "hashpurse", "setting": "Tallinn Open Firmware Desk", "scenario": "SignerEntity resolved from git-author strings; query also accepts chain-scoped address fragments (0x… / sol:…).", "idiom": "EntityStringQuery matching signer name or ChainAddress display"},
    ],
    "04-app-shortcuts-spotlight-action-button": [
        {"id": "01-lisbon-tip-phrases", "title": "Lisbon tip phrases", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "AppShortcutsProvider phrases for tipping Belém in Portuguese and English.", "idiom": "AppShortcut phrases: \"Tip \\(.applicationName) Belém jar\""},
        {"id": "02-kyoto-unlock-spotlight", "title": "Kyoto unlock Spotlight", "megaApp": "honorarium", "setting": "Koto Workshop, Kyoto", "scenario": "Unlock pack intent indexed for Spotlight with shortTitle.", "idiom": "shortTitle + systemImageName on AppShortcut"},
        {"id": "03-reykjavik-action-button-bounty", "title": "Reykjavík Action Button Base bounty", "megaApp": "hashpurse", "setting": "Hellisheiði Turbine Desk, Reykjavík", "scenario": "Action Button runs PostTurbineBounty with a default simulated Base ChainID and no interactive prompts.", "idiom": "Action Button intent with default ChainID parameter value"},
        {"id": "04-lagos-split-phrases", "title": "Lagos multi-chain split phrases", "megaApp": "hashpurse", "setting": "Lagos Market Radio", "scenario": "App Shortcut phrases embed host entities and optional chain (tip \\($host) on Lightning).", "idiom": "phrases with \\($host) and \\($chain) tokens"},
        {"id": "05-fabriano-credit-shortcut", "title": "Fabriano credit shortcut", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "One-tap shortcut to issue a standard damp-pack credit.", "idiom": "AppShortcut with fixed parameter values via init"},
        {"id": "06-lucanas-settle-spotlight", "title": "Lucanas settle Spotlight", "megaApp": "chitbook", "setting": "Lucanas Shearing Nail, Peru", "scenario": "Settle intent discoverable in Spotlight with Spanish synonyms in phrases.", "idiom": "multiple phrase localizations"},
        {"id": "07-kiyomizu-seal-phrases", "title": "Kiyomizu seal phrases", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Seal-dawn-sweep phrases including applicationName token.", "idiom": "\\(.applicationName) required phrase pattern"},
        {"id": "08-accra-agent-report-button", "title": "Accra agent-report Action Button", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "Action Button files “certify latest agent report” with suggested entities.", "idiom": "Action Button + suggestedEntities prefill"},
        {"id": "09-albertina-bench-phrases", "title": "Albertina bench phrases", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Start-critique phrases parameterized by WorkOnBenchEntity.", "idiom": "typed entity in phrase"},
        {"id": "10-cape-town-listening-spotlight", "title": "Cape Town listening Spotlight", "megaApp": "painted-bench", "setting": "District Six Listening Room, Cape Town", "scenario": "Arrangement assay appears under Spotlight with custom keywords.", "idiom": "keywords on AppShortcut"},
        {"id": "11-oaxaca-tip-action-button", "title": "Oaxaca tip Action Button", "megaApp": "honorarium", "setting": "Oaxaca Clay Guild shopfront", "scenario": "Hardware Action Button tips the guild jar a fixed amount.", "idiom": "parameterSummary + Action Button fixed tip"},
        {"id": "12-haarlem-tally-phrases", "title": "Haarlem tally phrases", "megaApp": "chitbook", "setting": "Haarlem Bite Bench", "scenario": "Dutch/English phrases to read the morning tally aloud.", "idiom": "AppShortcutsProvider in a framework target"},
        {"id": "13-chiang-mai-escrow-spotlight", "title": "Chiang Mai Solana escrow Spotlight", "megaApp": "hashpurse", "setting": "Chiang Mai Loom Lab", "scenario": "Release-escrow intent titled for Spotlight clarity, naming Solana fee and confirmation depth in the shortTitle.", "idiom": "human title including chain noun vs internal type name"},
    ],
    "05-spotlight-semantic-indexing": [
        {"id": "01-lisbon-pack-indexed-entity", "title": "Lisbon pack IndexedEntity", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "UnlockPackEntity conforms to IndexedEntity with attribute sets for seasonal packs.", "idiom": "IndexedEntity attributeSet customization"},
        {"id": "02-cape-town-entitlement-index", "title": "Cape Town entitlement index", "megaApp": "honorarium", "setting": "District Six Listening Room, Cape Town", "scenario": "Entitlements reindexed after purchase so Spotlight finds member seats.", "idiom": "index() / deleteFromIndex() lifecycle"},
        {"id": "03-seoul-bounty-semantic", "title": "Seoul multi-chain bounty index", "megaApp": "hashpurse", "setting": "Mapo Webtoon Bench, Seoul", "scenario": "Bounty briefs indexed with semantic content that includes funding chain and destination-leg chains.", "idiom": "IndexedEntity contentDescription mentioning ChainIDs"},
        {"id": "04-wellington-wallet-index", "title": "Wellington chain-address index", "megaApp": "hashpurse", "setting": "Wellington Ferry Co-op", "scenario": "Wallet entities indexed sparingly — public nicknames plus chain family labels, never full seed material.", "idiom": "IndexedEntity omits secrets; indexes ChainFamily only"},
        {"id": "05-fabriano-chit-index", "title": "Fabriano chit index", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Open chits indexed for on-device Spotlight with desk names.", "idiom": "IndexedEntity on ledger rows"},
        {"id": "06-tbilisi-iou-reindex", "title": "Tbilisi IOU reindex", "megaApp": "chitbook", "setting": "Vera District Print Room, Tbilisi", "scenario": "Batch reindex after settling quince IOUs overnight.", "idiom": "bulk CSSearchableIndex bridge via IndexedEntity"},
        {"id": "07-kiyomizu-certificate-index", "title": "Kiyomizu certificate index", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Certificates as IndexedEntity so Siri finds dawn seals by path name.", "idiom": "IndexedEntity + AppEntity dual conformance"},
        {"id": "08-kiyomizu-onscreen-photo", "title": "Kiyomizu onscreen photo awareness", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Onscreen awareness of a Photos sweep image while drafting a seal.", "idiom": "onscreen content / Transferable handoff notes"},
        {"id": "09-albertina-work-index", "title": "Albertina work index", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Works under assay indexed with plate numbers and medium tags.", "idiom": "semantic keywords for medium"},
        {"id": "10-mapo-scorecard-index", "title": "Mapo scorecard index", "megaApp": "painted-bench", "setting": "Mapo Concept Lab, Seoul", "scenario": "Score cards indexed so prior critiques surface in Spotlight.", "idiom": "indexing derived summary strings"},
        {"id": "11-lyon-offering-onscreen", "title": "Lyon offering onscreen", "megaApp": "honorarium", "setting": "Lyon Marionette Coop", "scenario": "Onscreen awareness of an unlock pack detail screen for Siri tip follow-ups.", "idiom": "assistant schemas / onscreen entity publish"},
        {"id": "12-accra-evidence-index", "title": "Accra evidence index", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "Agent reports indexed with street segment names for semantic recall.", "idiom": "IndexedEntity on EvidenceBundle"},
        {"id": "13-palermo-poster-onscreen", "title": "Palermo poster onscreen", "megaApp": "painted-bench", "setting": "Palermo Poster Atelier, Buenos Aires", "scenario": "Onscreen poster PDF informs StartBenchCritique without re-picking the work.", "idiom": "onscreen WorkOnBenchEntity resolution"},
    ],
    "06-app-schemas-content-transfer": [
        {"id": "01-honorarium-to-deedmark-entitlement", "title": "Honorarium→Deedmark entitlement proof", "megaApp": "honorarium", "setting": "Oaxaca Clay Guild shopfront", "scenario": "Transfer an entitlement receipt schema so Deedmark can gate a kiln-favor seal.", "idiom": "App Schema export of EntitlementReceipt"},
        {"id": "02-belem-pack-schema", "title": "Belém pack schema", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "Seasonal offering described with AssistantSchema-style typed content for Shortcuts.", "idiom": "typed schema payload for UnlockPack"},
        {"id": "03-hashpurse-to-chitbook-bridge", "title": "Hashpurse→Chitbook cross-chain remainder", "megaApp": "hashpurse", "setting": "Palermo Print Collective, Buenos Aires", "scenario": "Export a pending Base↔Lightning split remainder as a chit schema until the simulated chains settle.", "idiom": "Transferable DTO carrying ChainID + minor units"},
        {"id": "04-bounty-brief-schema", "title": "Multi-chain bounty brief schema", "megaApp": "hashpurse", "setting": "Tallinn Open Firmware Desk", "scenario": "OSS bounty brief schema opened from mail into Hashpurse with funding chain Ethereum and payout legs on Base.", "idiom": "App Schema import including Chain + SplitLeg graph"},
        {"id": "05-chitbook-settlement-schema", "title": "Chitbook settlement schema", "megaApp": "chitbook", "setting": "Champagnole Spruce Yard", "scenario": "Settlement entry schema shared to a Mac Numbers-style handoff (typed pasteboard).", "idiom": "exportable SettlementEntry schema"},
        {"id": "06-fabriano-credit-transfer", "title": "Fabriano credit transfer", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Move a credit between two Chitbook desks via schema without retyping amounts.", "idiom": "intra-app schema transfer between desks"},
        {"id": "07-deedmark-to-hashpurse-seal", "title": "Deedmark→Hashpurse multi-chain seal", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "Certificate schema becomes multi-chain escrow-release evidence in Hashpurse (funding chain + payout legs).", "idiom": "certificate → multi-chain bounty evidence schema"},
        {"id": "08-evidence-bundle-schema", "title": "Evidence bundle schema", "megaApp": "deedmark", "setting": "Lyon Marionette Coop", "scenario": "Message-thread evidence packaged as a schema for another volunteer’s phone.", "idiom": "EvidenceBundle Assistive schema"},
        {"id": "09-painted-bench-to-deedmark-score", "title": "Painted Bench→Deedmark score card", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Score card above threshold transfers into Deedmark as seal grounds.", "idiom": "ScoreCard schema import on Deedmark"},
        {"id": "10-rubric-pack-transfer", "title": "Rubric pack transfer", "megaApp": "painted-bench", "setting": "Lyon Design Coop", "scenario": "Rubric transferred into Honorarium to gate a concept-unlock pack.", "idiom": "Painted Bench → Honorarium schema bridge"},
        {"id": "11-patron-member-schema", "title": "Patron member schema", "megaApp": "honorarium", "setting": "District Six Listening Room, Cape Town", "scenario": "PatronMember schema opened from a QR at the door into Honorarium.", "idiom": "QR/URL payload → entity creation"},
        {"id": "12-iou-note-schema", "title": "IOU note schema", "megaApp": "chitbook", "setting": "La Paz Shawl Counter", "scenario": "Spoken-markup IOU captured as schema from Dictation result.", "idiom": "text drop → IOUNote schema"},
        {"id": "13-comparison-set-schema", "title": "Comparison set schema", "megaApp": "painted-bench", "setting": "Wellington Civic Gallery", "scenario": "ComparisonSet of three public-art briefs transferred between curators.", "idiom": "multi-entity schema graph"},
    ],
    "07-siri-ai-tool-intents": [
        {"id": "01-belem-tip-tool", "title": "Belém tip as tool", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "@AppIntent(.tool) tips the jar when Siri hears a pastry-desk request.", "idiom": "@AppIntent(.tool) with rich IntentDescription"},
        {"id": "02-kyoto-entitlement-internal", "title": "Kyoto entitlement internal tool", "megaApp": "honorarium", "setting": "Koto Workshop, Kyoto", "scenario": "Internal-only entitlement probe with visibility: .internal for Siri drafting.", "idiom": "static var visibility: .internal"},
        {"id": "03-turbine-release-tool", "title": "Turbine multi-leg release tool", "megaApp": "hashpurse", "setting": "Hellisheiði Turbine Desk, Reykjavík", "scenario": "Sigríður resolves ChainAddress records for one Ethereum and two Solana payees before releasing the simulated Base escrow.", "idiom": "@AppIntent(.tool) with ChainAddress entity parameters"},
        {"id": "04-split-preview-transient", "title": "Cross-chain split preview transient", "megaApp": "hashpurse", "setting": "Mapo Webtoon Bench, Seoul", "scenario": "TransientAppEntity preview of a SplitPlan with per-leg chains/fees before committing the simulated wallets.", "idiom": "TransientAppEntity draft SplitPlan with [SplitLeg]"},
        {"id": "05-chit-balance-tool", "title": "Chit balance tool", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Tool returns balance without UI; Siri narrates sheets owed.", "idiom": "tool intent ReturnsValue without OpensIntent"},
        {"id": "06-iou-draft-generable-entity", "title": "IOU draft generable entity", "megaApp": "chitbook", "setting": "Vera District Print Room, Tbilisi", "scenario": "@AppEntity(.generable) drafts an IOU shape Siri can refine.", "idiom": "@AppEntity(.generable) on IOUDraftEntity"},
        {"id": "07-dawn-seal-tool", "title": "Dawn seal tool", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Tool mints a seal when evidence entities are already in context.", "idiom": "@AppIntent(.tool) preferring foreground app context"},
        {"id": "08-draft-certificate-transient", "title": "Draft certificate transient", "megaApp": "deedmark", "setting": "Georgian National Museum Works on Paper, Tbilisi", "scenario": "TransientAppEntity certificate draft never persisted until confirm tool.", "idiom": "TransientAppEntity + separate commit tool"},
        {"id": "09-start-bench-critique-tool", "title": "Start bench critique tool", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Siri tool starts a Painted Bench critique with WorkOnBenchEntity from search.", "idiom": "@AppIntent(.tool) metadata titles for parameters"},
        {"id": "10-score-partial-generable-entity", "title": "Score partial generable entity", "megaApp": "painted-bench", "setting": "Mapo Concept Lab, Seoul", "scenario": "@AppEntity(.generable) ScoreSketch entity for mid-conversation scoring.", "idiom": "@AppEntity(.generable) nested properties"},
        {"id": "11-restore-purchases-internal", "title": "Restore purchases internal", "megaApp": "honorarium", "setting": "Tallinn Fiddle Atelier", "scenario": "visibility: .internal restore tool used by Skills, not offered as a verb to users.", "idiom": "internal tool omitted from App Shortcuts"},
        {"id": "12-settle-pair-tool", "title": "Settle pair tool", "megaApp": "chitbook", "setting": "Lucanas Shearing Nail, Peru", "scenario": "Tool settles a pair when Siri already holds two ChitEntities.", "idiom": "two-entity tool parameters"},
        {"id": "13-payout-memo-generable", "title": "Multi-chain payout memo generable", "megaApp": "hashpurse", "setting": "Bergen Dockside Hack Night", "scenario": "Generable ChainMemo drafts payout prose that names each leg’s chain, fee, and confirmation policy for a tool to attach.", "idiom": "@AppEntity(.generable) with guided ChainID fields"},
    ],
    "08-app-skills": [
        {"id": "01-belem-christmas-fulfillment", "title": "Belém Christmas fulfillment skill", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "SKILL.md guides tip → unlock Christmas pack → confirm entitlement.", "idiom": "Skills/belem-christmas-fulfillment/SKILL.md frontmatter"},
        {"id": "02-kyoto-lesson-tier-skill", "title": "Kyoto lesson-tier skill", "megaApp": "honorarium", "setting": "Koto Workshop, Kyoto", "scenario": "Skill prefers upgrade-tier tool over tip tool when user asks for advanced pieces.", "idiom": "skill guidance on tool preference"},
        {"id": "03-turbine-bounty-lifecycle", "title": "Turbine multi-chain bounty skill", "megaApp": "hashpurse", "setting": "Hellisheiði Turbine Desk, Reykjavík", "scenario": "Skill orchestrates post on Base → escrow → evidence → multi-leg release without claiming deterministic order.", "idiom": "SKILL.md guidance for chain pick + fee confirm tools"},
        {"id": "04-festival-tip-out-skill", "title": "Festival cross-chain tip-out skill", "megaApp": "hashpurse", "setting": "Palermo Print Collective, Buenos Aires", "scenario": "Skill warns Siri not to release Ethereum escrow before every Base/Solana leg is confirmed in the simulator.", "idiom": "avoidance guidance for partial multi-chain release"},
        {"id": "05-fabriano-shift-close", "title": "Fabriano shift-close skill", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Skill walks issue credits → read tallies → settle pairs at shift end.", "idiom": "domain knowledge paragraphs in Markdown"},
        {"id": "06-quince-overtime-skill", "title": "Quince overtime skill", "megaApp": "chitbook", "setting": "Vera District Print Room, Tbilisi", "scenario": "Skill clarifies when to create IOU vs credit for overtime impressions.", "idiom": "clarification prompts guidance"},
        {"id": "07-dawn-sweep-certification", "title": "Dawn-sweep certification skill", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Skill sequences photo evidence → draft → confirm → seal.", "idiom": "conversation-flow guidance for parameters"},
        {"id": "08-accra-agent-report-skill", "title": "Accra agent-report skill", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "Skill tells Siri how agent reports relate to certificate grades.", "idiom": "domain vocabulary in SKILL.md"},
        {"id": "09-albertina-bench-to-seal", "title": "Albertina bench-to-seal skill", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Skill bridges Painted Bench critique tools toward Deedmark transfer when score clears threshold.", "idiom": "cross-app mention inside skill prose"},
        {"id": "10-poster-series-critique-skill", "title": "Poster series critique skill", "megaApp": "painted-bench", "setting": "Palermo Poster Atelier, Buenos Aires", "scenario": "Skill prefers comparison-set tools before single-work scores.", "idiom": "tool preference ordering"},
        {"id": "11-family-seat-onboarding", "title": "Family seat onboarding skill", "megaApp": "honorarium", "setting": "Lyon Marionette Coop", "scenario": "Skill onboards shared entitlements without charging twice.", "idiom": "guardrail prose against duplicate purchases"},
        {"id": "12-neighbor-iou-skill", "title": "Neighbor IOU skill", "megaApp": "chitbook", "setting": "Lucanas Shearing Nail, Peru", "scenario": "Skill keeps settlements pairwise and refuses silent third-party transfers.", "idiom": "avoidance + preferred tool"},
        {"id": "13-loom-bounty-skill", "title": "Loom Solana bounty skill", "megaApp": "hashpurse", "setting": "Chiang Mai Loom Lab", "scenario": "Skill explains Solana escrow holds and prioritization fees in weaver-friendly language for Siri dialogs.", "idiom": "dialog tone + chain vocabulary in SKILL.md"},
    ],
    "09-app-intents-testing": [
        {"id": "01-tip-intent-by-name", "title": "Tip intent by name", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "XCUITest uses AppIntentsTesting to run TipBelémJar by type name with bundle id.", "idiom": "intent(named:in:) style out-of-process perform"},
        {"id": "02-unlock-parameter-injection", "title": "Unlock parameter injection", "megaApp": "honorarium", "setting": "Koto Workshop, Kyoto", "scenario": "Test sets pack entity parameter via type-erased APIs without importing HonorariumKit.", "idiom": "setParameter type-erased entity id"},
        {"id": "03-bounty-query-test", "title": "Bounty query by chain test", "megaApp": "hashpurse", "setting": "Hellisheiði Turbine Desk, Reykjavík", "scenario": "AppIntentsTesting runs EntityStringQuery for turbine bounties filtered to simulated Base.", "idiom": "harness query with chain-scoped matching string"},
        {"id": "04-split-confirmation-path", "title": "Cross-chain split confirmation path", "megaApp": "hashpurse", "setting": "Lagos Market Radio", "scenario": "Test drives confirmation accept/reject for a Lightning→Base tip-out intent.", "idiom": "confirmation injection for multi-leg ParameterSummary"},
        {"id": "05-chit-enumerable-test", "title": "Chit enumerable test", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Asserts EnumerableEntityQuery allEntities count for open damp-pack chits.", "idiom": "enumerable query assertion"},
        {"id": "06-iou-return-value-test", "title": "IOU return value test", "megaApp": "chitbook", "setting": "Vera District Print Room, Tbilisi", "scenario": "Reads ReturnsValue payload from RecordQuinceIOU without app UI.", "idiom": "result value decoding in test"},
        {"id": "07-certificate-intent-test", "title": "Certificate intent test", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Performs seal intent with fixture evidence ids.", "idiom": "fixture entity identifiers in test plist"},
        {"id": "08-revoke-dialog-test", "title": "Revoke dialog test", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "Captures dialog string from revoke intent for localization snapshots.", "idiom": "dialog snapshot assertion"},
        {"id": "09-bench-critique-intent-smoke", "title": "Bench critique intent smoke", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Smoke-runs StartBenchCritique through AppIntentsTesting in CI Mac agents.", "idiom": "smoke perform expect success"},
        {"id": "10-rubric-query-miss", "title": "Rubric query miss", "megaApp": "painted-bench", "setting": "Lyon Design Coop", "scenario": "Asserts empty string-query misses return [] not errors.", "idiom": "negative query test"},
        {"id": "11-entitlement-gate-test", "title": "Entitlement gate test", "megaApp": "honorarium", "setting": "District Six Listening Room, Cape Town", "scenario": "Ensures gated tool fails closed without entitlement — scaffolding for agents.", "idiom": "expect throw / failure result"},
        {"id": "12-settlement-pair-test", "title": "Settlement pair test", "megaApp": "chitbook", "setting": "Champagnole Spruce Yard", "scenario": "Two-parameter settle intent verified out-of-process.", "idiom": "multi-parameter set before perform"},
        {"id": "13-wallet-enumerable-stable-ids", "title": "Multi-chain wallet stable ids", "megaApp": "hashpurse", "setting": "Wellington Ferry Co-op", "scenario": "Enumerable wallets and their ChainAddress children keep stable IDs across launches in testing.", "idiom": "id stability for WalletEntity + ChainAddressEntity"},
    ],
    "10-system-language-model": [
        {"id": "01-belem-tip-copy-session", "title": "Belém tip-copy session", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "SystemLanguageModel session drafts tip-jar microcopy with pastry-desk instructions.", "idiom": "LanguageModelSession(model: .default) + Instructions"},
        {"id": "02-kyoto-availability-guard", "title": "Kyoto availability guard", "megaApp": "honorarium", "setting": "Koto Workshop, Kyoto", "scenario": "Checks SystemLanguageModel availability before offering AI unlock blurbs.", "idiom": "SystemLanguageModel.default.availability switch"},
        {"id": "03-bounty-brief-instructions", "title": "Multi-chain bounty brief instructions", "megaApp": "hashpurse", "setting": "Hellisheiði Turbine Desk, Reykjavík", "scenario": "Session instructions constrain bounty briefs to name funding chain, destination chains, and safety scope.", "idiom": "Instructions requiring ChainID fields in prose"},
        {"id": "04-lagos-transcript-resume", "title": "Lagos Lightning transcript resume", "megaApp": "hashpurse", "setting": "Lagos Market Radio", "scenario": "Resumes a Lightning tip-split drafting session from a stored transcript that already pinned ChainIDs.", "idiom": "LanguageModelSession(model:transcript:) preserving chain context"},
        {"id": "05-fabriano-spoken-tally", "title": "Fabriano spoken tally", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "On-device model turns spoken tally prose into a plain-text chit summary.", "idiom": "session.respond(to:) String"},
        {"id": "06-tbilisi-guardrail-note", "title": "Tbilisi guardrail note", "megaApp": "chitbook", "setting": "Vera District Print Room, Tbilisi", "scenario": "Handles guardrail errors when overtime notes get too personal.", "idiom": "catch LanguageModelSession.GenerationError"},
        {"id": "07-dawn-seal-citation-style", "title": "Dawn seal citation style", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Instructions force certificate prose into a temple-volunteer citation style.", "idiom": "long Instructions block, still on-device"},
        {"id": "08-accra-availability-unavailable-ui", "title": "Accra availability unavailable UI", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "Graceful UI when Apple Intelligence unavailable on a loaner phone.", "idiom": "availability == .unavailable branching"},
        {"id": "09-albertina-medium-instructions", "title": "Albertina medium instructions", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Per-medium instruction packs for intaglio vs watercolor assays.", "idiom": "factory building Instructions from Rubric"},
        {"id": "10-mapo-prewarm", "title": "Mapo session prewarm", "megaApp": "painted-bench", "setting": "Mapo Concept Lab, Seoul", "scenario": "Prewarms the on-device session while a panel loads.", "idiom": "session.prewarm() / prefetch patterns"},
        {"id": "11-bergen-tip-thanks", "title": "Bergen tip thanks", "megaApp": "honorarium", "setting": "Bergen Boatwright Shed", "scenario": "Generates thank-you lines for mechanical tips with temperature-ish creativity via prompt design only.", "idiom": "single-turn respond with style constraints in prompt"},
        {"id": "12-la-paz-iou-rewrite", "title": "La Paz IOU rewrite", "megaApp": "chitbook", "setting": "La Paz Shawl Counter", "scenario": "Rewrites spoken-markup IOUs into clear ledger sentences.", "idiom": "multi-turn session.append + respond"},
        {"id": "13-chiang-mai-context-budget", "title": "Chiang Mai fee-table context budget", "megaApp": "hashpurse", "setting": "Chiang Mai Loom Lab", "scenario": "Uses context-size APIs before stuffing Solana fee tables and loom notes into instructions.", "idiom": "token/context check before large FeeQuote tables"},
    ],
    "11-generable-and-guide": [
        {"id": "01-receipt-generable", "title": "Tip receipt @Generable", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "@Generable TipReceipt with @Guide on amount ranges in euros.", "idiom": "@Generable struct + @Guide(Regex/description)"},
        {"id": "02-unlock-blurb-stream", "title": "Unlock blurb stream", "megaApp": "honorarium", "setting": "Koto Workshop, Kyoto", "scenario": "Streams PartiallyGenerated unlock marketing blurbs into SwiftUI.", "idiom": "streamResponse(generating:) for await partials"},
        {"id": "03-split-plan-generable", "title": "Cross-chain SplitPlan @Generable", "megaApp": "hashpurse", "setting": "Mapo Webtoon Bench, Seoul", "scenario": "Generable SplitPlan with guided signer count 2…6 and each leg’s ChainID + address format.", "idiom": "@Guide on legs array + nested ChainID enum"},
        {"id": "04-bounty-risk-partial", "title": "Cross-chain bounty risk partial", "megaApp": "hashpurse", "setting": "Tallinn Open Firmware Desk", "scenario": "Streams risk notes while generating a bounty brief that may fund on Ethereum and pay on Base.", "idiom": "PartiallyGenerated optional ChainID fields"},
        {"id": "05-settlement-proposal", "title": "Settlement proposal", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "@Generable SettlementProposal pairing chits with guided non-negative sheets.", "idiom": "@Guide(.range) on numeric fields"},
        {"id": "06-iou-enum-guide", "title": "IOU enum guide", "megaApp": "chitbook", "setting": "Lucanas Shearing Nail, Peru", "scenario": "Generable IOU with AppEnum-like guided reason cases.", "idiom": "@Guide on enum cases with descriptions"},
        {"id": "07-certificate-draft-generable", "title": "Certificate draft @Generable", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Generable CertificateDraft from evidence summaries.", "idiom": "@Generable with nested EvidenceRef"},
        {"id": "08-seal-grade-stream", "title": "Seal grade stream", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "Streams seal grade recommendation partials before commit.", "idiom": "UI binding to partial.grade?"},
        {"id": "09-scorecard-generable", "title": "ScoreCard @Generable", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "ScoreCard with @Guide ranges 0…10 per rubric axis.", "idiom": "multiple @Guide numeric fields"},
        {"id": "10-critique-paragraph-stream", "title": "Critique paragraph stream", "megaApp": "painted-bench", "setting": "District Six Listening Room, Cape Town", "scenario": "Streams critique paragraphs as PartiallyGenerated strings.", "idiom": "generating: String.self stream (or generable wrapper)"},
        {"id": "11-patron-tier-suggest", "title": "Patron tier suggest", "megaApp": "honorarium", "setting": "Lyon Marionette Coop", "scenario": "Generable TierSuggestion guiding family vs individual seats.", "idiom": "@Guide description disambiguating cases"},
        {"id": "12-tally-rewrite-generable", "title": "Tally rewrite @Generable", "megaApp": "chitbook", "setting": "Haarlem Bite Bench", "scenario": "Generable TallyRewrite keeping original mark ids untouched.", "idiom": "@Guide instructing id passthrough"},
        {"id": "13-comparison-set-generable", "title": "Comparison set @Generable", "megaApp": "painted-bench", "setting": "Wellington Civic Gallery", "scenario": "Generable ComparisonSet ranking three briefs with guided unique ranks.", "idiom": "nested @Generable arrays"},
    ],
    "12-tool-calling-system-tools": [
        {"id": "01-entitlement-lookup-tool", "title": "Entitlement lookup tool", "megaApp": "honorarium", "setting": "District Six Listening Room, Cape Town", "scenario": "Custom Tool looks up StoreKit entitlements mid-session.", "idiom": "struct EntitlementLookup: Tool"},
        {"id": "02-product-catalog-tool", "title": "Product catalog tool", "megaApp": "honorarium", "setting": "Oaxaca Clay Guild shopfront", "scenario": "Tool lists unlock packs the model may recommend.", "idiom": "Tool arguments @Generable"},
        {"id": "03-wallet-balance-tool", "title": "Per-chain wallet balance tool", "megaApp": "hashpurse", "setting": "Wellington Ferry Co-op", "scenario": "Tool returns simulated balances keyed by ChainID for split reasoning.", "idiom": "Tool.call returning Generable [ChainBalance]"},
        {"id": "04-spotlight-bounty-search", "title": "Spotlight bounty-by-chain search", "megaApp": "hashpurse", "setting": "Tallinn Open Firmware Desk", "scenario": "System Spotlight tool finds indexed bounty briefs filtered by chain keywords in the session.", "idiom": "Spotlight tool query including chain noun"},
        {"id": "05-chit-find-tool", "title": "Chit find tool", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Custom tool finds open chits by counterparty name.", "idiom": "Tool with string argument"},
        {"id": "06-settlement-apply-tool", "title": "Settlement apply tool", "megaApp": "chitbook", "setting": "Champagnole Spruce Yard", "scenario": "Tool applies a Generable settlement proposal to the ledger.", "idiom": "mutating tool with confirmation elsewhere"},
        {"id": "07-vision-evidence-tool", "title": "Vision evidence tool", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "System Vision tool describes a sweep photo for sealing.", "idiom": "system Vision tool enabled on session"},
        {"id": "08-spotlight-certificate-tool", "title": "Spotlight certificate tool", "megaApp": "deedmark", "setting": "Georgian National Museum Works on Paper, Tbilisi", "scenario": "Spotlight system tool retrieves prior seals for duplicate checks.", "idiom": "Spotlight + custom revoke tool together"},
        {"id": "09-vision-work-bench-tool", "title": "Vision work bench tool", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Vision system tool feeds plate imagery into Painted Bench critique tools.", "idiom": "Vision tool + custom RubricTool"},
        {"id": "10-rubric-fetch-tool", "title": "Rubric fetch tool", "megaApp": "painted-bench", "setting": "Lyon Design Coop", "scenario": "Custom tool fetches rubric axes for a concept brief.", "idiom": "Tool name/description tuned for model selection"},
        {"id": "11-tip-jar-tool-parallel", "title": "Tip jar tool parallel calls", "megaApp": "honorarium", "setting": "Bergen Boatwright Shed", "scenario": "Session allows parallel tool calls to tip jar and entitlement lookup.", "idiom": "multiple tools; model may call more than one"},
        {"id": "12-iou-spotlight-hybrid", "title": "IOU Spotlight hybrid", "megaApp": "chitbook", "setting": "La Paz Shawl Counter", "scenario": "Spotlight finds tallies; custom tool rewrites them.", "idiom": "system + app tools in one session"},
        {"id": "13-escrow-status-tool", "title": "Per-chain escrow status tool", "megaApp": "hashpurse", "setting": "Chiang Mai Loom Lab", "scenario": "Tool reports escrow state machine per funding chain for loom bounties (simulated Solana).", "idiom": "Tool returning Generable status + ChainID"},
    ],
    "13-image-understanding": [
        {"id": "01-guild-shelf-photo-unlock", "title": "Guild shelf photo unlock", "megaApp": "honorarium", "setting": "Oaxaca Clay Guild shopfront", "scenario": "On-device model reads a shelf photo to recommend which mold pack to unlock.", "idiom": "session prompt with image attachment"},
        {"id": "02-fiddle-atelier-receipt", "title": "Fiddle atelier receipt scan", "megaApp": "honorarium", "setting": "Tallinn Fiddle Atelier", "scenario": "Understands a handwritten tip ledger photo to suggest StoreKit tip amounts.", "idiom": "image + text dual prompt"},
        {"id": "03-turbine-blade-photo-bounty", "title": "Turbine photo → Base bounty", "megaApp": "hashpurse", "setting": "Hellisheiði Turbine Desk, Reykjavík", "scenario": "Image understanding drafts a bounty brief from a blade crack photo and proposes simulated Base as funding chain.", "idiom": "image → Generable BountyBrief with ChainID"},
        {"id": "04-webtoon-panel-purse", "title": "Webtoon panel multi-chain purse", "megaApp": "hashpurse", "setting": "Mapo Webtoon Bench, Seoul", "scenario": "Reads a panel screenshot to estimate cleanup bounty sizing across Solana lamports vs Lightning sats.", "idiom": "image understanding before multi-chain Tool.call"},
        {"id": "05-fabriano-sheet-stack", "title": "Fabriano sheet stack", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Counts damp-pack stacks from a photo into credit suggestions.", "idiom": "image → numeric Generable"},
        {"id": "06-shearing-mark-card", "title": "Shearing mark card", "megaApp": "chitbook", "setting": "Lucanas Shearing Nail, Peru", "scenario": "Reads a second-card photo to reconcile IOU marks.", "idiom": "image compared against entity fields"},
        {"id": "07-dawn-path-photo-seal", "title": "Dawn path photo seal", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Understands stone-path sweep photo as primary seal evidence.", "idiom": "image-centric CertificateDraft generation"},
        {"id": "08-marionette-repair-photo", "title": "Marionette repair photo", "megaApp": "deedmark", "setting": "Lyon Marionette Coop", "scenario": "Photo of repaired joint paired with message-thread evidence.", "idiom": "multi-image prompt"},
        {"id": "09-albertina-impression-read", "title": "Albertina impression read", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "On-device image understanding of an intaglio impression for assay axes.", "idiom": "image → ScoreCard Generable"},
        {"id": "10-poster-series-triptych", "title": "Poster series triptych", "megaApp": "painted-bench", "setting": "Palermo Poster Atelier, Buenos Aires", "scenario": "Three poster images ranked in one ComparisonSet.", "idiom": "multi-image ComparisonSet"},
        {"id": "11-listening-room-setlist", "title": "Listening room setlist photo", "megaApp": "honorarium", "setting": "District Six Listening Room, Cape Town", "scenario": "Reads a photographed setlist to pitch a member unlock.", "idiom": "OCR-ish understanding via model, not VisionKit API alone"},
        {"id": "12-still-house-chalk", "title": "Still-house chalk tally", "megaApp": "chitbook", "setting": "Qamsar Still House, Iran", "scenario": "Chalk wall photo becomes TallyRewrite candidates.", "idiom": "image → [TallyMarkDraft]"},
        {"id": "13-civic-maquette-photo", "title": "Civic maquette photo", "megaApp": "painted-bench", "setting": "Wellington Civic Gallery", "scenario": "Maquette photo assayed against a public-art rubric.", "idiom": "image + rubric instructions together"},
    ],
    "14-private-cloud-compute": [
        {"id": "01-deep-unlock-copy", "title": "Deep unlock copy on PCC", "megaApp": "honorarium", "setting": "Koto Workshop, Kyoto", "scenario": "PrivateCloudComputeLanguageModel drafts long-form unlock essays with deep reasoning.", "idiom": "PrivateCloudComputeLanguageModel() + reasoningLevel: .deep"},
        {"id": "02-quota-fallback-tip", "title": "Quota fallback tip copy", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "Falls back to SystemLanguageModel when PCC daily quota exhausted.", "idiom": "catch quota → on-device session"},
        {"id": "03-contested-split-moderate", "title": "Contested cross-chain split reasoning", "megaApp": "hashpurse", "setting": "Palermo Print Collective, Buenos Aires", "scenario": "Moderate PCC reasoning reconciles a contested five-way tip-out with Ethereum escrow and Base/Solana legs.", "idiom": "reasoningLevel .moderate over multi-chain SplitPlan"},
        {"id": "04-32k-bounty-dossier", "title": "32K multi-chain bounty dossier", "megaApp": "hashpurse", "setting": "Hellisheiði Turbine Desk, Reykjavík", "scenario": "Feeds a long repair dossier plus fee tables for Base and Ethereum into 32K PCC context for bounty scoping.", "idiom": "32K context with multi-chain FeeQuote appendix"},
        {"id": "05-light-settle-prose", "title": "Light settle prose", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Light reasoning polishes settlement prose without deep spend.", "idiom": "reasoningLevel: .light"},
        {"id": "06-offline-fallback-chit", "title": "Offline fallback chit", "megaApp": "chitbook", "setting": "Vera District Print Room, Tbilisi", "scenario": "No network → skip PCC, use on-device for IOU rewrites.", "idiom": "availability + connectivity gated model pick"},
        {"id": "07-certificate-legalish-pcc", "title": "Certificate legalish PCC", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "PCC drafts careful certificate language for municipal seals.", "idiom": "PCC session + Generable CertificateDraft"},
        {"id": "08-quota-ui-deedmark", "title": "Quota UI Deedmark", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Surfaces remaining PCC budget before sealing ceremonies.", "idiom": "quota introspection API usage (as available)"},
        {"id": "09-deep-critique-pcc", "title": "Deep critique on PCC", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Deep reasoning critique of an impression with long rubric context.", "idiom": ".deep reasoning + 32K rubric pack"},
        {"id": "10-compare-reasoning-levels", "title": "Compare reasoning levels", "megaApp": "painted-bench", "setting": "Mapo Concept Lab, Seoul", "scenario": "Same panel scored at light vs moderate vs deep for later evals.", "idiom": "three PCC sessions, identical prompt"},
        {"id": "11-icloud-plus-note", "title": "iCloud+ quota note", "megaApp": "honorarium", "setting": "Lyon Marionette Coop", "scenario": "Documents higher PCC limits for iCloud+ patrons in UI copy (no private API).", "idiom": "user-facing quota messaging"},
        {"id": "12-chitbook-batch-pcc", "title": "Chitbook batch PCC", "megaApp": "chitbook", "setting": "Haarlem Bite Bench", "scenario": "Batch-summarizes a week of tallies in one PCC call.", "idiom": "single respond with large input list"},
        {"id": "13-hashpurse-watch-note", "title": "Hashpurse watchOS multi-chain note", "megaApp": "hashpurse", "setting": "Bergen Dockside Hack Night", "scenario": "Notes PCC-on-watchOS 27 path for multi-chain bounty status summaries (catalog scenario on iOS/macOS host).", "idiom": "cross-platform availability + ChainID summary code"},
    ],
    "15-agentic-flows": [
        {"id": "01-dynamic-profile-unlock", "title": "DynamicProfile unlock agent", "megaApp": "honorarium", "setting": "Koto Workshop, Kyoto", "scenario": "Agent starts on-device for routing, switches DynamicProfile to PCC for long unlock essays.", "idiom": "DynamicProfile swap mid LanguageModelSession"},
        {"id": "02-tip-then-entitle-agent", "title": "Tip-then-entitle agent", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "Agent loop: draft tip copy → tool tip → verify entitlement.", "idiom": "tool-calling loop with stop condition"},
        {"id": "03-bounty-evidence-agent", "title": "Bounty evidence multi-chain agent", "megaApp": "hashpurse", "setting": "Hellisheiði Turbine Desk, Reykjavík", "scenario": "Agent gathers Vision evidence, then PCC reasons which simulated chains should receive release legs.", "idiom": "on-device tools → PCC handoff choosing ChainIDs"},
        {"id": "04-split-negotiation-agent", "title": "Cross-chain split negotiation agent", "megaApp": "hashpurse", "setting": "Lagos Market Radio", "scenario": "DynamicProfile toggles models while negotiating host splits across Lightning invoices and Base wallets.", "idiom": "profile per phase: route chains vs draft fees"},
        {"id": "05-shift-close-agent", "title": "Shift-close agent", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Agent closes a shift: find chits → propose settlements → apply tool.", "idiom": "multi-tool agent with context trimming"},
        {"id": "06-context-budget-agent", "title": "Context budget agent", "megaApp": "chitbook", "setting": "Vera District Print Room, Tbilisi", "scenario": "Agent monitors context size APIs and summarizes tallies before continuing.", "idiom": "context size check + summarize-then-continue"},
        {"id": "07-seal-ceremony-agent", "title": "Seal ceremony agent", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Agent orchestrates photo understand → draft → confirm tool → seal tool.", "idiom": "human confirmation gate inside agent loop"},
        {"id": "08-duplicate-seal-guard-agent", "title": "Duplicate seal guard agent", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "Agent uses Spotlight tool to avoid duplicate municipal seals.", "idiom": "retrieval before write tools"},
        {"id": "09-bench-release-agent", "title": "Bench release agent", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Agent critiques on-device, escalates to PCC if score confidence low, then schema-transfers to Deedmark.", "idiom": "confidence-gated DynamicProfile"},
        {"id": "10-comparison-agent", "title": "Comparison agent", "megaApp": "painted-bench", "setting": "Wellington Civic Gallery", "scenario": "Agent compares three briefs with shared context management across turns.", "idiom": "transcript compaction strategy"},
        {"id": "11-family-seat-agent", "title": "Family seat agent", "megaApp": "honorarium", "setting": "Lyon Marionette Coop", "scenario": "Agent prevents double charges while onboarding family seats.", "idiom": "guardrail tool + model instructions"},
        {"id": "12-iou-bridge-agent", "title": "IOU bridge agent", "megaApp": "chitbook", "setting": "La Paz Shawl Counter", "scenario": "Agent drafts IOU then offers Hashpurse bridge when amount exceeds chit norms.", "idiom": "cross-app suggestion without kit import"},
        {"id": "13-loom-escrow-agent", "title": "Loom Solana escrow agent", "megaApp": "hashpurse", "setting": "Chiang Mai Loom Lab", "scenario": "Agent manages Solana escrow lifecycle with DynamicProfile for dispute reasoning about fees and slots.", "idiom": "state machine keyed by ChainID + DynamicProfile"},
    ],
    "16-model-abstraction-partners": [
        {"id": "01-language-model-protocol-tip", "title": "LanguageModel protocol tip desk", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "Tip-copy pipeline coded against LanguageModel protocol, not a concrete type.", "idiom": "generic SessionFactory<M: LanguageModel>"},
        {"id": "02-storekit-partner-reroute", "title": "StoreKit partner reroute", "megaApp": "honorarium", "setting": "Tallinn Fiddle Atelier", "scenario": "Partner model adapter used only for non-purchase creative copy; purchases stay Apple.", "idiom": "adapter boundary documentation + code"},
        {"id": "03-mlx-bounty-local", "title": "MLX multi-chain bounty memo", "megaApp": "hashpurse", "setting": "Bergen Dockside Hack Night", "scenario": "MLXLanguageModel-style local backend drafts bounty memos that list chain legs offline on Mac.", "idiom": "MLXLanguageModel generating multi-chain ChainMemo"},
        {"id": "04-coreai-split-helper", "title": "CoreAI cross-chain split helper", "megaApp": "hashpurse", "setting": "Mapo Webtoon Bench, Seoul", "scenario": "CoreAILanguageModel helper suggests split ratios and destination chains on the Neural Engine.", "idiom": "CoreAILanguageModel → Generable SplitPlan"},
        {"id": "05-chit-protocol-swap", "title": "Chit protocol swap", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Same settlement UI swaps SystemLanguageModel vs PCC via protocol.", "idiom": "dependency-injected LanguageModel"},
        {"id": "06-partner-off-default", "title": "Partner off by default", "megaApp": "chitbook", "setting": "Haarlem Bite Bench", "scenario": "Partner adapters disabled unless a FeatureFlag entity enables them.", "idiom": "flag-gated model registry"},
        {"id": "07-deedmark-protocol-draft", "title": "Deedmark protocol draft", "megaApp": "deedmark", "setting": "Lyon Marionette Coop", "scenario": "Certificate drafting uses LanguageModel existential/any patterns carefully under Swift 6.", "idiom": "any LanguageModel vs generic"},
        {"id": "08-partner-evidence-summarizer", "title": "Partner evidence summarizer", "megaApp": "deedmark", "setting": "Georgian National Museum Works on Paper, Tbilisi", "scenario": "Optional partner model summarizes long agent reports; seals still on-device/PCC.", "idiom": "two-model pipeline with trust boundary"},
        {"id": "09-bench-backend-matrix", "title": "Bench backend matrix", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Matrix runs ScoreCard generation across System, PCC, CoreAI, MLX adapters.", "idiom": "ModelBackend enum → LanguageModel"},
        {"id": "10-partner-rubric-finetune-note", "title": "Partner rubric fine-tune note", "megaApp": "painted-bench", "setting": "Lyon Design Coop", "scenario": "Documents how a partner fine-tuned critic could conform without breaking Generable.", "idiom": "adapter returning same @Generable types"},
        {"id": "11-honorarium-registry", "title": "Honorarium model registry", "megaApp": "honorarium", "setting": "District Six Listening Room, Cape Town", "scenario": "Central ModelRegistry actor picks backends per feature flag and availability.", "idiom": "actor ModelRegistry: Sendable"},
        {"id": "12-chitbook-mock-model", "title": "Chitbook mock model", "megaApp": "chitbook", "setting": "Champagnole Spruce Yard", "scenario": "Deterministic mock LanguageModel for agent tests (scaffolding).", "idiom": "fake LanguageModel for previews/tests"},
        {"id": "13-hashpurse-remote-partner", "title": "Hashpurse partner fee-tone adapter", "megaApp": "hashpurse", "setting": "Tallinn Open Firmware Desk", "scenario": "Remote partner adapter for specialized vulnerability-bounty tone that still emits ChainID-aware Generable types (no live chain I/O).", "idiom": "URLSession LanguageModel conformer, simulated chains only"},
    ],
    "17-evaluations-framework": [
        {"id": "01-tip-copy-dataset", "title": "Tip-copy dataset", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "Evaluations dataset of tip microcopy prompts with rubric for warmth vs clarity.", "idiom": "Evaluation dataset + samples"},
        {"id": "02-unlock-blurb-metric", "title": "Unlock blurb metric", "megaApp": "honorarium", "setting": "Koto Workshop, Kyoto", "scenario": "Metric scores unlock blurbs for forbidden price hallucinations.", "idiom": "custom evaluator / rubric"},
        {"id": "03-split-fairness-eval", "title": "Cross-chain split fairness eval", "megaApp": "hashpurse", "setting": "Palermo Print Collective, Buenos Aires", "scenario": "Eval compares split plans for remainder handling when legs span Base and Lightning across models.", "idiom": "Evaluations dataset with multi-chain gold legs"},
        {"id": "04-bounty-scope-rubric", "title": "Multi-chain bounty scope rubric", "megaApp": "hashpurse", "setting": "Hellisheiði Turbine Desk, Reykjavík", "scenario": "Rubric grades bounty briefs for safety scope creep and missing destination-chain fields.", "idiom": "Swift Testing + Evaluations requiring ChainID presence"},
        {"id": "05-settlement-accuracy-eval", "title": "Settlement accuracy eval", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Dataset where expected settlement pairs are known; measure exact match rate.", "idiom": "exact-match evaluator on Generable"},
        {"id": "06-iou-rewrite-judge", "title": "IOU rewrite judge", "megaApp": "chitbook", "setting": "La Paz Shawl Counter", "scenario": "LLM-as-judge style evaluator (framework-supported) for rewrite fidelity.", "idiom": "model-backed evaluator"},
        {"id": "07-seal-prose-eval", "title": "Seal prose eval", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Eval certificate prose for required fields present.", "idiom": "structural rubric on Generable CertificateDraft"},
        {"id": "08-duplicate-seal-rate", "title": "Duplicate seal rate", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "Measures how often agents propose duplicate seals on fixture corpora.", "idiom": "agent-path evaluation metric"},
        {"id": "09-scorecard-calibration", "title": "ScoreCard calibration", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Compares ScoreCards across reasoning levels against curator gold labels.", "idiom": "reasoningLevel sweep in Evaluations"},
        {"id": "10-critique-safety-eval", "title": "Critique safety eval", "megaApp": "painted-bench", "setting": "Mapo Concept Lab, Seoul", "scenario": "Safety eval for critiques that must not invent biographical claims.", "idiom": "safety evaluator suite"},
        {"id": "11-entitlement-copy-regression", "title": "Entitlement copy regression", "megaApp": "honorarium", "setting": "Lyon Marionette Coop", "scenario": "Regression eval set run in Mac CI for tip/entitlement copy.", "idiom": "CI-friendly evaluation target"},
        {"id": "12-chit-summary-variance", "title": "Chit summary variance", "megaApp": "chitbook", "setting": "Haarlem Bite Bench", "scenario": "Tracks variance of summaries across repeated runs (nondeterminism).", "idiom": "repeat-N evaluation reporting"},
        {"id": "13-bench-onddevice-vs-pcc", "title": "Bench on-device vs PCC", "megaApp": "painted-bench", "setting": "Wellington Civic Gallery", "scenario": "Head-to-head dataset comparing on-device vs PCC score agreement.", "idiom": "paired model comparison report"},
    ],
    "18-debugging-profiling-fm-cli": [
        {"id": "01-tip-token-count", "title": "Tip token count", "megaApp": "honorarium", "setting": "Pastelaria Belém, Lisbon", "scenario": "Counts tokens in tip-copy instructions vs prompt before calling the model.", "idiom": "token counting API on instructions/prompt"},
        {"id": "02-unlock-latency-span", "title": "Unlock latency span", "megaApp": "honorarium", "setting": "Koto Workshop, Kyoto", "scenario": "Instruments TimeProfiler-style spans around unlock-blurb generation.", "idiom": "os.signpost / continuous clock latency log"},
        {"id": "03-bounty-transcript-dump", "title": "Multi-chain bounty transcript dump", "megaApp": "hashpurse", "setting": "Hellisheiði Turbine Desk, Reykjavík", "scenario": "Debug dump of transcript entries after a failed cross-chain escrow reasoning turn (Base→Ethereum leg).", "idiom": "transcript inspection highlighting ChainID tool calls"},
        {"id": "04-fm-cli-split-repro", "title": "fm CLI cross-chain split repro", "megaApp": "hashpurse", "setting": "Lagos Market Radio", "scenario": "Repro a Lightning→Base split-plan prompt in macOS `fm` CLI matching the in-app session.", "idiom": "fm recipe with multi-chain schema/prompt file"},
        {"id": "05-chit-token-budget-log", "title": "Chit token budget log", "megaApp": "chitbook", "setting": "Fabriano Mill Desk, Italy", "scenario": "Logs token budgets when summarizing a week of tallies.", "idiom": "structured debug log of token counts"},
        {"id": "06-fm-cli-iou-schema", "title": "fm CLI IOU schema", "megaApp": "chitbook", "setting": "Vera District Print Room, Tbilisi", "scenario": "Uses `fm` structured/schema mode to generate IOU JSON for parity checks.", "idiom": "fm CLI --schema / structured output"},
        {"id": "07-seal-latency-breakdown", "title": "Seal latency breakdown", "megaApp": "deedmark", "setting": "Kiyomizu Dawn Sweep Network, Kyoto", "scenario": "Breaks out Vision tool time vs generation time for seal drafts.", "idiom": "per-phase latency profiling"},
        {"id": "08-fm-cli-certificate-draft", "title": "fm CLI certificate draft", "megaApp": "deedmark", "setting": "Accra Drainage Desk", "scenario": "fm CLI recipe drafts CertificateDraft for offline curator review.", "idiom": "fm CLI with saved prompt file"},
        {"id": "09-bench-token-vs-quality", "title": "Bench token vs quality", "megaApp": "painted-bench", "setting": "Albertina Bench, Vienna", "scenario": "Profiles whether longer rubric instructions improve ScoreCard stability.", "idiom": "token count correlated with eval score"},
        {"id": "10-fm-cli-reasoning-trace", "title": "fm CLI reasoning trace", "megaApp": "painted-bench", "setting": "Mapo Concept Lab, Seoul", "scenario": "Uses fm against PCC reasoning levels and captures traces for DISCOVERIES.", "idiom": "fm + reasoningLevel flags if exposed"},
        {"id": "11-honorarium-debug-menu", "title": "Honorarium debug menu", "megaApp": "honorarium", "setting": "Bergen Boatwright Shed", "scenario": "Hidden debug menu shows last session token/latency for tip flows (DEBUG only).", "idiom": "#if DEBUG profiling overlay"},
        {"id": "12-chitbook-transcript-diff", "title": "Chitbook transcript diff", "megaApp": "chitbook", "setting": "Champagnole Spruce Yard", "scenario": "Diffs two transcripts when settlement proposals diverge.", "idiom": "transcript diff utility"},
        {"id": "13-bench-fm-batch", "title": "Bench fm batch", "megaApp": "painted-bench", "setting": "Palermo Poster Atelier, Buenos Aires", "scenario": "Batch `fm` invocations over poster prompts for eval dataset seeding.", "idiom": "shell loop calling fm; results ingested by Evaluations"},
    ],
}
# fmt: on


def validate() -> None:
    assert len(FEATURES) == 18
    for feature in FEATURES:
        examples = EXAMPLES[feature["id"]]
        assert len(examples) == 13, feature["id"]
        ids = [e["id"] for e in examples]
        assert len(ids) == len(set(ids)), feature["id"]
        for e in examples:
            assert e["megaApp"] in MEGA_APPS, e
            for key in ("title", "setting", "scenario", "idiom"):
                assert e[key].strip(), e


def build_multivitamin_json() -> dict:
    examples_out = []
    for feature in FEATURES:
        for index, example in enumerate(EXAMPLES[feature["id"]], start=1):
            examples_out.append(
                {
                    "feature": feature["id"],
                    "slot": index,
                    "id": example["id"],
                    "title": example["title"],
                    "megaApp": example["megaApp"],
                    "setting": example["setting"],
                    "scenario": example["scenario"],
                    "idiom": example["idiom"],
                    "status": "planned",
                    "kitPath": kit_path(example["megaApp"], feature["id"], index, example["id"]),
                }
            )
    return {
        "name": "apple-intelligence",
        "title": "Apple Intelligence Multivitamin",
        "language": "swift",
        "grammar": "swift",
        "repo": "MICharisma/apple-intelligence-multivitamin",
        "theme": "compensation",
        "sdk": {
            "swift": "6.4",
            "ios": "27.0",
            "macOS": "27.0",
            "xcode": "27",
            "siriAIPreview": "27.3",
        },
        "megaApps": [
            {"id": key, "name": value}
            for key, value in MEGA_APPS.items()
        ],
        "features": [
            {
                "id": f["id"],
                "title": f["title"],
                "summary": f["summary"],
                "covers": f["covers"],
                "built": 0,
                "total": 13,
            }
            for f in FEATURES
        ],
        "examples": examples_out,
        "stats": {
            "features": 18,
            "examplesPerFeature": 13,
            "examplesTotal": 234,
            "bottled": 0,
        },
    }


def kit_module(mega_app: str) -> str:
    return {
        "honorarium": "HonorariumKit",
        "hashpurse": "HashpurseKit",
        "chitbook": "ChitbookKit",
        "deedmark": "DeedmarkKit",
        "painted-bench": "PaintedBenchKit",
    }[mega_app]


def kit_path(mega_app: str, feature_id: str, slot: int, example_id: str) -> str:
    feature_num = feature_id.split("-", 1)[0]
    module = kit_module(mega_app)
    leaf = f"E{slot:02d}_" + "".join(
        part.capitalize() for part in example_id.split("-")[1:]
    )
    return (
        f"Packages/{module}/Sources/{module}/Examples/"
        f"F{feature_num}/{leaf}/"
    )


def write_catalog_md(data: dict) -> str:
    lines: list[str] = []
    lines.append("# Catalog")
    lines.append("")
    lines.append(
        "Planned roster for Apple Intelligence Multivitamin: **18 features × 13 examples = 234**. "
        "All slots are `planned` in PR #1 — no implementation code yet."
    )
    lines.append("")
    lines.append("Hosts: **Honorarium** · **Hashpurse** · **Chitbook** · **Deedmark** · **Painted Bench**. See [APPS.md](APPS.md).")
    lines.append("")
    lines.append("Machine-readable twin: [`multivitamin.json`](multivitamin.json).")
    lines.append("")

    by_feature: dict[str, list[dict]] = {}
    for example in data["examples"]:
        by_feature.setdefault(example["feature"], []).append(example)

    for feature in data["features"]:
        lines.append(f"## {feature['id'][:2]}. {feature['title']}")
        lines.append("")
        lines.append(feature["summary"])
        lines.append("")
        lines.append("Covers: " + ", ".join(f"`{c}`" for c in feature["covers"]))
        lines.append("")
        lines.append("| Slot | Example | Host | Setting | Swift / API idiom |")
        lines.append("| --- | --- | --- | --- | --- |")
        for example in by_feature[feature["id"]]:
            host = MEGA_APPS[example["megaApp"]]
            lines.append(
                f"| {example['slot']:02d} | **{example['title']}** (`{example['id']}`) | {host} | {example['setting']} | {example['idiom']} |"
            )
        lines.append("")
        lines.append("<details>")
        lines.append(f"<summary>Scenario blurbs ({feature['id']})</summary>")
        lines.append("")
        for example in by_feature[feature["id"]]:
            lines.append(f"- **{example['slot']:02d}. {example['title']}** — {example['scenario']}")
        lines.append("")
        lines.append("</details>")
        lines.append("")

    # Host distribution
    lines.append("## Host distribution")
    lines.append("")
    counts = {k: 0 for k in MEGA_APPS}
    for example in data["examples"]:
        counts[example["megaApp"]] += 1
    lines.append("| Mega-app | Planned examples |")
    lines.append("| --- | ---: |")
    for key, name in MEGA_APPS.items():
        lines.append(f"| {name} (`{key}`) | {counts[key]} |")
    lines.append(f"| **Total** | **{sum(counts.values())}** |")
    lines.append("")
    return "\n".join(lines)


def write_feature_readme(feature: dict, examples: list[dict]) -> str:
    lines = [
        f"# {feature['title']}",
        "",
        feature["summary"],
        "",
        f"Status: **0 of 13 bottled** (catalog spec only).",
        "",
        "Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).",
        "",
        "## Examples (0 of 13 bottled)",
        "",
    ]
    for index, example in enumerate(examples, start=1):
        host = MEGA_APPS[example["megaApp"]]
        lines.append(
            f"{index:02d}. **{example['title']}** — planned · host `{host}` · `{example['id']}`"
        )
    lines.append("")
    lines.append("## What each scenario adds")
    lines.append("")
    lines.append("| Slot | Host | Idiom focus |")
    lines.append("| --- | --- | --- |")
    for index, example in enumerate(examples, start=1):
        lines.append(
            f"| {index:02d} | {MEGA_APPS[example['megaApp']]} | {example['idiom']} |"
        )
    lines.append("")
    lines.append("Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).")
    lines.append("")
    return "\n".join(lines)


def main() -> None:
    validate()
    data = build_multivitamin_json()

    (ROOT / "multivitamin.json").write_text(
        json.dumps(data, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
    )
    (ROOT / "CATALOG.md").write_text(write_catalog_md(data), encoding="utf-8")

    for feature in FEATURES:
        folder = ROOT / "features" / feature["id"]
        folder.mkdir(parents=True, exist_ok=True)
        examples = EXAMPLES[feature["id"]]
        (folder / "README.md").write_text(
            write_feature_readme(feature, examples), encoding="utf-8"
        )
        feature_json = {
            "id": feature["id"],
            "title": feature["title"],
            "summary": feature["summary"],
            "covers": feature["covers"],
            "built": 0,
            "total": 13,
            "examples": [
                {
                    "slot": i,
                    "id": e["id"],
                    "title": e["title"],
                    "megaApp": e["megaApp"],
                    "status": "planned",
                }
                for i, e in enumerate(examples, start=1)
            ],
        }
        (folder / "feature.json").write_text(
            json.dumps(feature_json, indent=2, ensure_ascii=False) + "\n",
            encoding="utf-8",
        )

    print(f"Wrote multivitamin.json with {len(data['examples'])} examples")
    print(f"Wrote CATALOG.md and {len(FEATURES)} feature stubs")


if __name__ == "__main__":
    main()
