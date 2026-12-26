public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Moderations: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var moderations: OpenAI.Path.Moderations { .init(contract: contract) }
}

extension OpenAI.Path.Moderations {
    public func create(
        input: OpenAIContracts3.Moderations.Request.Create.Input,
        model: OpenAIContracts3.Moderations.Request.Create.Model? = nil
    ) async throws(OpenAI.Failure) -> OpenAIContracts3.Moderations.Reply.Create {
        try await self.contract.moderations.create(OpenAIContracts3.Moderations.Request.Create(input: input, model: model))
    }
}
