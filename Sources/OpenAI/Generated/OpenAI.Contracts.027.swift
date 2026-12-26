public import OpenAI_Types_1

extension OpenAI.Path.FineTuning.Alpha {
    public struct Graders: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.FineTuning.Alpha {
    public var graders: OpenAI.Path.FineTuning.Alpha.Graders { .init(contract: contract) }
}
