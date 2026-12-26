import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path {
    public struct Model: Sendable {
        package let contract: OpenAIContracts.API
        package let model: String
    }
}

extension OpenAI.Path {
    public func model(_ model: String) -> OpenAI.Path.Model { .init(contract: contract, model: model) }
}

extension OpenAI.Path.Model {
    public func get() async throws(OpenAI.Failure) -> OpenAI.Model { try await self.contract.models.get(model: self.model) }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteModelResponse { try await self.contract.models.delete(model: self.model) }
}
