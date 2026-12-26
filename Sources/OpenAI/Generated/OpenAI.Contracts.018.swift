import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path.Chat {
    public struct Completion: Sendable {
        package let contract: OpenAIContracts.API
        package let completionId: String
    }
}

extension OpenAI.Path.Chat {
    public func completion(_ completionId: String) -> OpenAI.Path.Chat.Completion { .init(contract: contract, completionId: completionId) }
}

extension OpenAI.Path.Chat.Completion {
    public func get() async throws(OpenAI.Failure) -> OpenAI.CreateChatCompletionResponse { try await self.contract.chat.completions.get(completionId: self.completionId) }

    public func update(metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.CreateChatCompletionResponse {
        try await self.contract.chat.completions.update(completionId: self.completionId, OpenAIContracts2.Chat.Completions.Request.Update(metadata: metadata))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.ChatCompletionDeleted { try await self.contract.chat.completions.delete(completionId: self.completionId) }
}
