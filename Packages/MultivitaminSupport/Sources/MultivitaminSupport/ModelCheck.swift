import FoundationModels

public enum ModelCheck {
    /// This never promotes a request to another model or a remote service.
    public static func local() throws -> SystemLanguageModel {
        let model = SystemLanguageModel.default
        switch model.availability {
        case .available:
            return model
        case .unavailable(.appleIntelligenceNotEnabled):
            throw DeskError("Apple Intelligence is off. You can still use the desk and read the source.")
        case .unavailable(.deviceNotEligible):
            throw DeskError("This device cannot run the system model. The desk works without it.")
        case .unavailable(.modelNotReady):
            throw DeskError("The on-device model is still getting ready. Try this example later.")
        case .unavailable:
            throw DeskError("The on-device model is currently unavailable.")
        }
    }
}

extension ModelCheck {
    public static func visual() throws -> SystemLanguageModel {
        let model = try local()
        guard model.capabilities.contains(.vision) else {
            throw DeskError("The installed model has no image support. Keep the photo for manual review.")
        }
        return model
    }

    /// Display the observed tools without printing tool arguments or private records.
    public static func trace(_ session: LanguageModelSession) -> String {
        let names = session.transcript.flatMap { entry -> [String] in
            guard case .toolCalls(let calls) = entry else { return [] }
            return calls.map(\.toolName)
        }
        return names.isEmpty ? "No tool called" : "Called · " + names.joined(separator: ", ")
    }
}

extension ModelCheck {
    /// Call only from the explicit cloud action. No prompt is sent by this check.
    public static func cloud() throws -> PrivateCloudComputeLanguageModel {
        let model = PrivateCloudComputeLanguageModel()
        guard model.isAvailable else {
            throw DeskError("Private Cloud Compute is unavailable. Check the app’s entitlement and device settings.")
        }
        guard !model.quotaUsage.isLimitReached else {
            let quota = model.quotaUsage
            throw PrivateCloudComputeLanguageModel.Error.quotaLimitReached(.init(
                limitIncreaseSuggestion: quota.limitIncreaseSuggestion,
                resetDate: quota.resetDate, debugDescription: "Daily limit reached."
            ))
        }
        return model
    }
}
