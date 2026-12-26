import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Safety.Alerts {
    public struct Item: Sendable {
        package let contract: OpenAIContracts.API
        package let id: String
    }
}

extension OpenAI.Path.Safety.Alerts {
    public func callAsFunction(_ id: String) -> OpenAI.Path.Safety.Alerts.Item { .init(contract: contract, id: id) }
}

extension OpenAI.Path.Safety.Alerts.Item {
    public func get() async throws(OpenAI.Failure) -> OpenAI.SafetyAlertResource { try await self.contract.safety.alerts.get(id: self.id) }
}
