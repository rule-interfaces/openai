public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Projects: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var projects: OpenAI.Path.Projects { .init(contract: contract) }
}
