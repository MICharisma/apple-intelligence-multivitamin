import CoreAILanguageModels
import Foundation
import FoundationModels
import MLXFoundationModels
import MLXHuggingFace
import MLXLLM
import MLXLMCommon
import MultivitaminSupport
import Tokenizers

@MainActor public enum DeskAdapters {
    public static func install() {
        if let directory = Bundle.main.url(forResource: "WorkshopMLX", withExtension: nil) {
            WorkshopModels.mlx = {
                MLXLanguageModel(
                    configuration: ModelConfiguration(directory: directory),
                    capabilities: [.guidedGeneration],
                    weightsLocation: { _ in directory },
                    load: { _, _ in
                        try await loadModelContainer(from: directory, using: #huggingFaceTokenizerLoader())
                    }
                )
            }
        }
        if let directory = Bundle.main.url(forResource: "WorkshopCoreAI", withExtension: nil) {
            WorkshopModels.coreAI = { try await CoreAILanguageModel(resourcesAt: directory) }
        }
    }
}
