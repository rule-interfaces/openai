extension OpenAI.Path {
    public struct Skill: Sendable {
        let contract: OpenAI.API
        let skillId: String
        public var content: OpenAI.Path.Skill.Content { .init(contract: contract, skillId: skillId) }
        public var versions: OpenAI.Path.Skill.Versions { .init(contract: contract, skillId: skillId) }
        public func version(_ version: String) -> OpenAI.Path.Skill.Version { .init(contract: contract, skillId: skillId, version: version) }
        public func get() async throws(OpenAI.Failure) -> OpenAI.SkillResource { try await self.contract.skills.get(skillId: self.skillId) }
        public func update(defaultVersion: String) async throws(OpenAI.Failure) -> OpenAI.SkillResource {
            try await self.contract.skills.update(skillId: self.skillId, OpenAI.API.Skills.Request.Update(defaultVersion: defaultVersion))
        }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedSkillResource { try await self.contract.skills.delete(skillId: self.skillId) }

        public struct Content: Sendable {
            let contract: OpenAI.API
            let skillId: String
            public func get() async throws(OpenAI.Failure) -> String { try await self.contract.skills.content.get(skillId: self.skillId) }
        }

        public struct Versions: Sendable {
            let contract: OpenAI.API
            let skillId: String
            public func list(
                limit: Int64? = nil,
                order: OpenAI.API.Skills.Versions.Request.ListQuery.Order? = nil,
                after: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.SkillVersionListResource {
                try await self.contract.skills.versions.list(skillId: self.skillId, OpenAI.API.Skills.Versions.Request.ListQuery(limit: limit, order: order, after: after))
            }
            public func create(files: OpenAI.API.Skills.Versions.Request.Create.Files, default: Bool? = nil) async throws(OpenAI.Failure) -> OpenAI.SkillVersionResource {
                try await self.contract.skills.versions.create(skillId: self.skillId, OpenAI.API.Skills.Versions.Request.Create(files: files, default: `default`))
            }
        }

        public struct Version: Sendable {
            let contract: OpenAI.API
            let skillId: String
            let version: String
            public var content: OpenAI.Path.Skill.Version.Content { .init(contract: contract, skillId: skillId, version: version) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.SkillVersionResource { try await self.contract.skills.versions.get(skillId: self.skillId, version: self.version) }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedSkillVersionResource { try await self.contract.skills.versions.delete(skillId: self.skillId, version: self.version) }

            public struct Content: Sendable {
                let contract: OpenAI.API
                let skillId: String
                let version: String
                public func get() async throws(OpenAI.Failure) -> String { try await self.contract.skills.versions.content.get(skillId: self.skillId, version: self.version) }
            }
        }
    }
}
