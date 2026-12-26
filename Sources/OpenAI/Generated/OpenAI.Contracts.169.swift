public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents {
    public struct Automations: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Agents {
    public var automations: OpenAI.Path.Agents.Automations { .init(contract: contract) }
}

extension OpenAI.Path.Agents.Automations {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Automations.Request.ListQuery.Order? = nil,
        after: String? = nil,
        sessionId: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAIContracts4.Agents.Automations.Reply.List {
        try await self.contract.agents.automations.list(OpenAIContracts4.Agents.Automations.Request.ListQuery(limit: limit, order: order, after: after, sessionId: sessionId))
    }

    public func create(_ request: OpenAI.CreateAutomationParams) async throws(OpenAI.Failure) -> OpenAI.AutomationResource { try await self.contract.agents.automations.create(request) }
}
