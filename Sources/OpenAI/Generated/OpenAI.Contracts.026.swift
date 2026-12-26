public import OpenAI_Types_1

extension OpenAI.Path {
    public struct FineTuning: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var fineTuning: OpenAI.Path.FineTuning { .init(contract: contract) }
}

extension OpenAI.Path.FineTuning {
    public struct Alpha: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.FineTuning {
    public var alpha: OpenAI.Path.FineTuning.Alpha { .init(contract: contract) }
}
