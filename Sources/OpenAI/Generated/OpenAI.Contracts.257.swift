import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Skill {
    public struct Content: Sendable {
        package let contract: OpenAIContracts.API
        package let skillId: String
    }
}

extension OpenAI.Path.Skill {
    public var content: OpenAI.Path.Skill.Content { .init(contract: contract, skillId: skillId) }
}

extension OpenAI.Path.Skill.Content {
    public func get() async throws(OpenAI.Failure) -> String { try await self.contract.skills.content.get(skillId: self.skillId) }
}
