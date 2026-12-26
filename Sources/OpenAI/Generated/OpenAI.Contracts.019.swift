public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Chat.Completion {
    public struct Messages: Sendable {
        package let contract: OpenAIContracts.API
        package let completionId: String
    }
}

extension OpenAI.Path.Chat.Completion {
    public var messages: OpenAI.Path.Chat.Completion.Messages { .init(contract: contract, completionId: completionId) }
}

extension OpenAI.Path.Chat.Completion.Messages {
    public func list(
        after: String? = nil,
        limit: Int64? = nil,
        order: OpenAIContracts2.Chat.Completions.Messages.Request.ListQuery.Order? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ChatCompletionMessageList {
        try await self.contract.chat.completions.messages.list(completionId: self.completionId, OpenAIContracts2.Chat.Completions.Messages.Request.ListQuery(after: after, limit: limit, order: order))
    }
}
