import SwiftUI

/// Minimal shared shell used by empty mega-app targets before feature bottling.
public struct ScaffoldRootView: View {
    public let appName: String
    public let tagline: String

    public init(appName: String, tagline: String) {
        self.appName = appName
        self.tagline = tagline
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(appName)
                .font(.largeTitle.weight(.semibold))
            Text(tagline)
                .font(.body)
                .foregroundStyle(.secondary)
            Text("Empty Multivitamin scaffold — no examples bottled yet.")
                .font(.footnote)
                .foregroundStyle(.tertiary)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}
