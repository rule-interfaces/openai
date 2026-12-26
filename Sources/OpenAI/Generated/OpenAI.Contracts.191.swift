public import OpenAI_Types_1

extension OpenAI.Path.Agents.Session {
    public struct Outcomes: Sendable {
        package let contract: OpenAIContracts.API
        package let sessionId: String
    }
}

extension OpenAI.Path.Agents.Session {
    public var outcomes: OpenAI.Path.Agents.Session.Outcomes { .init(contract: contract, sessionId: sessionId) }
}
