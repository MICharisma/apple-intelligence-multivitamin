# Multi-chain bounty transcript dump

The inspector reports a delayed leg on blade 19. Trace whether the session actually asked for its status. Keep the route and tool names visible while leaving private text out of the log.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/18-debugging-profiling-fm-cli/03-bounty-transcript-dump) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F18/E03_BountyTranscriptDump/BountyTranscriptDump.swift) · [Host](HOST.md)

## F18E03 · Hashpurse

Pattern-match tool calls and outputs from a session transcript

Use a device with the local Apple Intelligence model ready. Wording may vary.

1. Walk the actual events, omitting private prompt and response text · `Transcript`
2. Show the tool names without logging their arguments · `Transcript.ToolCalls`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
