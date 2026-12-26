public import OpenAI_Types_1

extension OpenAI.Path.Safety {
    public struct Cases: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Safety {
    public var cases: OpenAI.Path.Safety.Cases { .init(contract: contract) }
}
