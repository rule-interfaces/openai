extension OpenAI.Path {
    public struct Conversation: Sendable {
        let contract: OpenAI.API
        let conversationId: String
        public var items: OpenAI.Path.Conversation.Items { .init(contract: contract, conversationId: conversationId) }
        public func item(_ itemId: String) -> OpenAI.Path.Conversation.Item { .init(contract: contract, conversationId: conversationId, itemId: itemId) }
        public func get() async throws(OpenAI.Failure) -> OpenAI.ConversationResource { try await self.contract.conversations.get(conversationId: self.conversationId) }
        public func update(metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.ConversationResource {
            try await self.contract.conversations.update(conversationId: self.conversationId, OpenAI.API.Conversations.Request.Update(metadata: metadata))
        }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedConversationResource { try await self.contract.conversations.delete(conversationId: self.conversationId) }

        public struct Items: Sendable {
            let contract: OpenAI.API
            let conversationId: String
            public func list(
                limit: Int64? = nil,
                order: OpenAI.API.Conversations.Items.Request.ListQuery.Order? = nil,
                after: String? = nil,
                include: [OpenAI.API.Conversations.Items.Request.ListQuery.Include]? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ConversationItemList {
                try await self.contract.conversations.items.list(
                    conversationId: self.conversationId,
                    OpenAI.API.Conversations.Items.Request.ListQuery(limit: limit, order: order, after: after, include: include)
                )
            }
            public func create(
                _ query: OpenAI.API.Conversations.Items.Request.CreateQuery,
                _ request: OpenAI.API.Conversations.Items.Request.Create
            ) async throws(OpenAI.Failure) -> OpenAI.ConversationItemList { try await self.contract.conversations.items.create(conversationId: self.conversationId, query, request) }
        }

        public struct Item: Sendable {
            let contract: OpenAI.API
            let conversationId: String
            let itemId: String
            public func get(include: [OpenAI.API.Conversations.Items.Request.GetQuery.Include]? = nil) async throws(OpenAI.Failure) -> OpenAI.ConversationItem {
                try await self.contract.conversations.items.get(conversationId: self.conversationId, itemId: self.itemId, OpenAI.API.Conversations.Items.Request.GetQuery(include: include))
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.ConversationResource {
                try await self.contract.conversations.items.delete(conversationId: self.conversationId, itemId: self.itemId)
            }
        }
    }
}
