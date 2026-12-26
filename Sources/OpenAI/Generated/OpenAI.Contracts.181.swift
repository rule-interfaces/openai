import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents {
    public struct Automation: Sendable {
        package let contract: OpenAIContracts.API
        package let automationId: String
    }
}

extension OpenAI.Path.Agents {
    public func automation(_ automationId: String) -> OpenAI.Path.Agents.Automation { .init(contract: contract, automationId: automationId) }
}

extension OpenAI.Path.Agents.Automation {
    public func get() async throws(OpenAI.Failure) -> OpenAI.AutomationResource { try await self.contract.agents.automations.get(automationId: self.automationId) }

    public func update(
        name: String? = nil,
        target: OpenAI.AutomationTargetParam? = nil,
        metadata: [String: String]? = nil,
        expression: String? = nil,
        timezone: String? = nil,
        runAt: Int64? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.AutomationResource {
        try await self.contract.agents.automations.update(
            automationId: self.automationId,
            OpenAIContracts4.Agents.Automations.Request.Update(name: name, target: target, metadata: metadata, expression: expression, timezone: timezone, runAt: runAt)
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedAutomationResource { try await self.contract.agents.automations.delete(automationId: self.automationId) }

    public func pause() async throws(OpenAI.Failure) -> OpenAI.AutomationResource { try await self.contract.agents.automations.pause(automationId: self.automationId) }

    public func resume() async throws(OpenAI.Failure) -> OpenAI.AutomationResource { try await self.contract.agents.automations.resume(automationId: self.automationId) }
}
