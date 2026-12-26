import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Conversation: Sendable {
        package let contract: OpenAIContracts.API
        package let conversationId: String
    }
}

extension OpenAI.Path {
    public func conversation(_ conversationId: String) -> OpenAI.Path.Conversation { .init(contract: contract, conversationId: conversationId) }
}

extension OpenAI.Path.Conversation {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ConversationResource { try await self.contract.conversations.get(conversationId: self.conversationId) }

    public func update(metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.ConversationResource {
        try await self.contract.conversations.update(conversationId: self.conversationId, OpenAIContracts2.Conversations.Request.Update(metadata: metadata))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedConversationResource { try await self.contract.conversations.delete(conversationId: self.conversationId) }
}
