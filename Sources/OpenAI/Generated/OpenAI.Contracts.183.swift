import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Agents.Automation {
    public struct Invocation: Sendable {
        package let contract: OpenAIContracts.API
        package let automationId: String
        package let invocationId: String
    }
}

extension OpenAI.Path.Agents.Automation {
    public func invocation(_ invocationId: String) -> OpenAI.Path.Agents.Automation.Invocation { .init(contract: contract, automationId: automationId, invocationId: invocationId) }
}

extension OpenAI.Path.Agents.Automation.Invocation {
    public func get() async throws(OpenAI.Failure) -> OpenAI.AutomationInvocationResource {
        try await self.contract.agents.automations.invocations.get(automationId: self.automationId, invocationId: self.invocationId)
    }
}
