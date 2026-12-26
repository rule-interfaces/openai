import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Safety.Cases {
    public struct Item: Sendable {
        package let contract: OpenAIContracts.API
        package let id: String
    }
}

extension OpenAI.Path.Safety.Cases {
    public func callAsFunction(_ id: String) -> OpenAI.Path.Safety.Cases.Item { .init(contract: contract, id: id) }
}

extension OpenAI.Path.Safety.Cases.Item {
    public func get() async throws(OpenAI.Failure) -> OpenAI.SafetyCaseResource { try await self.contract.safety.casesValue.get(id: self.id) }
}
