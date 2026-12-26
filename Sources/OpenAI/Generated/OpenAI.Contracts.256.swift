import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path {
    public struct Skill: Sendable {
        package let contract: OpenAIContracts.API
        package let skillId: String
    }
}

extension OpenAI.Path {
    public func skill(_ skillId: String) -> OpenAI.Path.Skill { .init(contract: contract, skillId: skillId) }
}

extension OpenAI.Path.Skill {
    public func get() async throws(OpenAI.Failure) -> OpenAI.SkillResource { try await self.contract.skills.get(skillId: self.skillId) }

    public func update(defaultVersion: String) async throws(OpenAI.Failure) -> OpenAI.SkillResource {
        try await self.contract.skills.update(skillId: self.skillId, OpenAIContracts4.Skills.Request.Update(defaultVersion: defaultVersion))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedSkillResource { try await self.contract.skills.delete(skillId: self.skillId) }
}
