public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Conversation {
    public struct Item: Sendable {
        package let contract: OpenAIContracts.API
        package let conversationId: String
        package let itemId: String
    }
}

extension OpenAI.Path.Conversation {
    public func item(_ itemId: String) -> OpenAI.Path.Conversation.Item { .init(contract: contract, conversationId: conversationId, itemId: itemId) }
}

extension OpenAI.Path.Conversation.Item {
    public func get(include: [OpenAIContracts2.Conversations.Items.Request.GetQuery.Include]? = nil) async throws(OpenAI.Failure) -> OpenAI.ConversationItem {
        try await self.contract.conversations.items.get(conversationId: self.conversationId, itemId: self.itemId, OpenAIContracts2.Conversations.Items.Request.GetQuery(include: include))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.ConversationResource { try await self.contract.conversations.items.delete(conversationId: self.conversationId, itemId: self.itemId) }
}
