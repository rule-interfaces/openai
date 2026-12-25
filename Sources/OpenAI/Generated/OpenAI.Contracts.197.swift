extension OpenAI.Path {
    public struct Skills: Sendable {
        let contract: OpenAI.API
        public func list(limit: Int64? = nil, order: OpenAI.API.Skills.Request.ListQuery.Order? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.SkillListResource {
            try await self.contract.skills.list(OpenAI.API.Skills.Request.ListQuery(limit: limit, order: order, after: after))
        }
        public func create(files: OpenAI.API.Skills.Request.Create.Files) async throws(OpenAI.Failure) -> OpenAI.SkillResource {
            try await self.contract.skills.create(OpenAI.API.Skills.Request.Create(files: files))
        }
    }
}
