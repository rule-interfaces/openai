public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents.Automation {
    public struct Invocations: Sendable {
        package let contract: OpenAIContracts.API
        package let automationId: String
    }
}

extension OpenAI.Path.Agents.Automation {
    public var invocations: OpenAI.Path.Agents.Automation.Invocations { .init(contract: contract, automationId: automationId) }
}

extension OpenAI.Path.Agents.Automation.Invocations {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Agents.Automations.Invocations.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAIContracts4.Agents.Automations.Invocations.Reply.List {
        try await self.contract.agents.automations.invocations.list(
            automationId: self.automationId,
            OpenAIContracts4.Agents.Automations.Invocations.Request.ListQuery(limit: limit, order: order, after: after)
        )
    }

    public func create() async throws(OpenAI.Failure) -> OpenAI.AutomationInvocationResource { try await self.contract.agents.automations.invocations.create(automationId: self.automationId) }
}
