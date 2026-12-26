public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Skill {
    public struct Versions: Sendable {
        package let contract: OpenAIContracts.API
        package let skillId: String
    }
}

extension OpenAI.Path.Skill {
    public var versions: OpenAI.Path.Skill.Versions { .init(contract: contract, skillId: skillId) }
}

extension OpenAI.Path.Skill.Versions {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts4.Skills.Versions.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.SkillVersionListResource {
        try await self.contract.skills.versions.list(skillId: self.skillId, OpenAIContracts4.Skills.Versions.Request.ListQuery(limit: limit, order: order, after: after))
    }

    public func create(files: OpenAIContracts4.Skills.Versions.Request.Create.Files, default: Bool? = nil) async throws(OpenAI.Failure) -> OpenAI.SkillVersionResource {
        try await self.contract.skills.versions.create(skillId: self.skillId, OpenAIContracts4.Skills.Versions.Request.Create(files: files, default: `default`))
    }
}
