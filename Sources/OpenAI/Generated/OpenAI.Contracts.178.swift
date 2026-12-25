extension OpenAI.Path {
    public struct Containers: Sendable {
        let contract: OpenAI.API
        public func list(
            limit: Int64? = nil,
            order: OpenAI.API.Containers.Request.ListQuery.Order? = nil,
            after: String? = nil,
            name: String? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.ContainerListResource {
            try await self.contract.containers.list(OpenAI.API.Containers.Request.ListQuery(limit: limit, order: order, after: after, name: name))
        }
        public func create(
            name: String,
            fileIds: [String]? = nil,
            expiresAfter: OpenAI.API.Containers.Request.Create.ExpiresAfter? = nil,
            skills: [OpenAI.API.Containers.Request.Create.Skills]? = nil,
            memoryLimit: OpenAI.API.Containers.Request.Create.MemoryLimit? = nil,
            networkPolicy: OpenAI.API.Containers.Request.Create.NetworkPolicy? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.ContainerResource {
            try await self.contract.containers.create(
                OpenAI.API.Containers.Request.Create(name: name, fileIds: fileIds, expiresAfter: expiresAfter, skills: skills, memoryLimit: memoryLimit, networkPolicy: networkPolicy)
            )
        }
    }
}
