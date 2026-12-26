public import OpenAI_Types_1

extension OpenAI.Path.Safety {
    public struct Alerts: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Safety {
    public var alerts: OpenAI.Path.Safety.Alerts { .init(contract: contract) }
}
