import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Thread {
    public struct Message: Sendable {
        package let contract: OpenAIContracts.API
        package let threadId: String
        package let messageId: String
    }
}

extension OpenAI.Path.Thread {
    public func message(_ messageId: String) -> OpenAI.Path.Thread.Message { .init(contract: contract, threadId: threadId, messageId: messageId) }
}

extension OpenAI.Path.Thread.Message {
    public func get() async throws(OpenAI.Failure) -> OpenAI.MessageObject { try await self.contract.threads.messages.get(threadId: self.threadId, messageId: self.messageId) }

    public func update(metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.MessageObject {
        try await self.contract.threads.messages.update(threadId: self.threadId, messageId: self.messageId, OpenAIContracts3.Threads.Messages.Request.Update(metadata: metadata))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteMessageResponse { try await self.contract.threads.messages.delete(threadId: self.threadId, messageId: self.messageId) }
}
