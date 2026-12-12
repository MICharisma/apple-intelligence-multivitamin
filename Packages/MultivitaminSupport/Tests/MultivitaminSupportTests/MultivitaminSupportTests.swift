import Testing
@testable import MultivitaminSupport

@Test func scaffoldRootViewStoresIdentity() {
    let view = ScaffoldRootView(appName: "Honorarium", tagline: "tips")
    #expect(view.appName == "Honorarium")
    #expect(view.tagline == "tips")
}
