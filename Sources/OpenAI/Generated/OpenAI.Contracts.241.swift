public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path.Thread {
    public struct Messages: Sendable {
        package let contract: OpenAIContracts.API
        package let threadId: String
    }
}

extension OpenAI.Path.Thread {
    public var messages: OpenAI.Path.Thread.Messages { .init(contract: contract, threadId: threadId) }
}

extension OpenAI.Path.Thread.Messages {
    public func get(
        limit: Int64? = nil,
        order: OpenAIContracts3.Threads.Messages.Request.GetThreadIdQueryQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil,
        runId: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListMessagesResponse {
        try await self.contract.threads.messages.get(
            threadId: self.threadId,
            OpenAIContracts3.Threads.Messages.Request.GetThreadIdQueryQuery(limit: limit, order: order, after: after, before: before, runId: runId)
        )
    }

    public func create(
        role: OpenAIContracts3.Threads.Messages.Request.Create.Role,
        content: OpenAIContracts3.Threads.Messages.Request.Create.Content,
        attachments: [OpenAIContracts3.Threads.Messages.Request.Create.Attachments]? = nil,
        metadata: [String: String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.MessageObject {
        try await self.contract.threads.messages.create(
            threadId: self.threadId,
            OpenAIContracts3.Threads.Messages.Request.Create(role: role, content: content, attachments: attachments, metadata: metadata)
        )
    }
}
