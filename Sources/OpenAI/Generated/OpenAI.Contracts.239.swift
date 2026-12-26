public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path {
    public struct Thread: Sendable {
        package let contract: OpenAIContracts.API
        package let threadId: String
    }
}

extension OpenAI.Path {
    public func thread(_ threadId: String) -> OpenAI.Path.Thread { .init(contract: contract, threadId: threadId) }
}

extension OpenAI.Path.Thread {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ThreadObject { try await self.contract.threads.get(threadId: self.threadId) }

    public func update(toolResources: OpenAIContracts3.Threads.Request.Update.ToolResources? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.ThreadObject {
        try await self.contract.threads.update(threadId: self.threadId, OpenAIContracts3.Threads.Request.Update(toolResources: toolResources, metadata: metadata))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteThreadResponse { try await self.contract.threads.delete(threadId: self.threadId) }
}
