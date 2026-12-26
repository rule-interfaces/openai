import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Conversations: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var conversations: OpenAI.Path.Conversations { .init(contract: contract) }
}

extension OpenAI.Path.Conversations {
    public func create(metadata: [String: String]? = nil, safetyIdentifier: String? = nil, items: [OpenAI.ConversationInputItem]? = nil) async throws(OpenAI.Failure) -> OpenAI.ConversationResource {
        try await self.contract.conversations.create(OpenAIContracts2.Conversations.Request.Create(metadata: metadata, safetyIdentifier: safetyIdentifier, items: items))
    }
}
