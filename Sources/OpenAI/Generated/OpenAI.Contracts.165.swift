import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Chatkit {
    public struct Thread: Sendable {
        package let contract: OpenAIContracts.API
        package let threadId: String
    }
}

extension OpenAI.Path.Chatkit {
    public func thread(_ threadId: String) -> OpenAI.Path.Chatkit.Thread { .init(contract: contract, threadId: threadId) }
}

extension OpenAI.Path.Chatkit.Thread {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ThreadResource { try await self.contract.chatkit.threads.get(threadId: self.threadId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedThreadResource { try await self.contract.chatkit.threads.delete(threadId: self.threadId) }
}
