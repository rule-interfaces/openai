import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Skill {
    public struct Version: Sendable {
        package let contract: OpenAIContracts.API
        package let skillId: String
        package let version: String
    }
}

extension OpenAI.Path.Skill {
    public func version(_ version: String) -> OpenAI.Path.Skill.Version { .init(contract: contract, skillId: skillId, version: version) }
}

extension OpenAI.Path.Skill.Version {
    public func get() async throws(OpenAI.Failure) -> OpenAI.SkillVersionResource { try await self.contract.skills.versions.get(skillId: self.skillId, version: self.version) }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedSkillVersionResource { try await self.contract.skills.versions.delete(skillId: self.skillId, version: self.version) }
}
