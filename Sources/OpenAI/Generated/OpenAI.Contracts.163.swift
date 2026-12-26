public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Chatkit {
    public struct Threads: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Chatkit {
    public var threads: OpenAI.Path.Chatkit.Threads { .init(contract: contract) }
}

extension OpenAI.Path.Chatkit.Threads {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Chatkit.Threads.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil,
        user: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ThreadListResource {
        try await self.contract.chatkit.threads.list(OpenAIContracts4.Chatkit.Threads.Request.ListQuery(limit: limit, order: order, after: after, before: before, user: user))
    }
}
