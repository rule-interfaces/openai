public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Chatkit.Thread {
    public struct Items: Sendable {
        package let contract: OpenAIContracts.API
        package let threadId: String
    }
}

extension OpenAI.Path.Chatkit.Thread {
    public var items: OpenAI.Path.Chatkit.Thread.Items { .init(contract: contract, threadId: threadId) }
}

extension OpenAI.Path.Chatkit.Thread.Items {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Chatkit.Threads.Items.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ThreadItemListResource {
        try await self.contract.chatkit.threads.items.list(threadId: self.threadId, OpenAIContracts4.Chatkit.Threads.Items.Request.ListQuery(limit: limit, order: order, after: after, before: before))
    }
}
