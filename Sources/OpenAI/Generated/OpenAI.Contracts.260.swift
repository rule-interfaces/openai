import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Skill.Version {
    public struct Content: Sendable {
        package let contract: OpenAIContracts.API
        package let skillId: String
        package let version: String
    }
}

extension OpenAI.Path.Skill.Version {
    public var content: OpenAI.Path.Skill.Version.Content { .init(contract: contract, skillId: skillId, version: version) }
}

extension OpenAI.Path.Skill.Version.Content {
    public func get() async throws(OpenAI.Failure) -> String { try await self.contract.skills.versions.content.get(skillId: self.skillId, version: self.version) }
}
