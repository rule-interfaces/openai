public import OpenAI_Types

extension OpenAI.Path.FineTuning {
    public struct Checkpoints: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.FineTuning {
    public var checkpoints: OpenAI.Path.FineTuning.Checkpoints { .init(contract: contract) }
}
