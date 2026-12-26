public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI.Path {
    public struct Threads: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var threads: OpenAI.Path.Threads { .init(contract: contract) }
}

extension OpenAI.Path.Threads {
    public func create(
        messages: [OpenAI.CreateMessageRequest]? = nil,
        toolResources: OpenAIContracts3.Threads.Request.Create.ToolResources? = nil,
        metadata: [String: String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ThreadObject {
        try await self.contract.threads.create(OpenAIContracts3.Threads.Request.Create(messages: messages, toolResources: toolResources, metadata: metadata))
    }
}
