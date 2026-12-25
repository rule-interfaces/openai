extension OpenAI.Path {
    public struct Conversations: Sendable {
        let contract: OpenAI.API
        public func create(metadata: [String: String]? = nil, safetyIdentifier: String? = nil, items: [OpenAI.ConversationInputItem]? = nil) async throws(OpenAI.Failure) -> OpenAI.ConversationResource
        { try await self.contract.conversations.create(OpenAI.API.Conversations.Request.Create(metadata: metadata, safetyIdentifier: safetyIdentifier, items: items)) }
    }
}
