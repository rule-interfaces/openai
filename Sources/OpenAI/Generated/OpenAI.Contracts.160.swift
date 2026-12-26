public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path {
    public struct Skills: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var skills: OpenAI.Path.Skills { .init(contract: contract) }
}

extension OpenAI.Path.Skills {
    public func list(limit: Int64? = nil, order: OpenAIContracts4.Skills.Request.ListQuery.Order? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.SkillListResource {
        try await self.contract.skills.list(OpenAIContracts4.Skills.Request.ListQuery(limit: limit, order: order, after: after))
    }

    public func create(files: OpenAIContracts4.Skills.Request.Create.Files) async throws(OpenAI.Failure) -> OpenAI.SkillResource {
        try await self.contract.skills.create(OpenAIContracts4.Skills.Request.Create(files: files))
    }
}
