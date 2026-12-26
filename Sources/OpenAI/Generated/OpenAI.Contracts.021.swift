public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path {
    public struct Containers: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var containers: OpenAI.Path.Containers { .init(contract: contract) }
}

extension OpenAI.Path.Containers {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts2.Containers.Request.ListQuery.Order? = nil,
        after: String? = nil,
        name: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ContainerListResource {
        try await self.contract.containers.list(OpenAIContracts2.Containers.Request.ListQuery(limit: limit, order: order, after: after, name: name))
    }

    public func create(
        name: String,
        fileIds: [String]? = nil,
        expiresAfter: OpenAIContracts2.Containers.Request.Create.ExpiresAfter? = nil,
        skills: [OpenAIContracts2.Containers.Request.Create.Skills]? = nil,
        memoryLimit: OpenAIContracts2.Containers.Request.Create.MemoryLimit? = nil,
        networkPolicy: OpenAIContracts2.Containers.Request.Create.NetworkPolicy? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ContainerResource {
        try await self.contract.containers.create(
            OpenAIContracts2.Containers.Request.Create(name: name, fileIds: fileIds, expiresAfter: expiresAfter, skills: skills, memoryLimit: memoryLimit, networkPolicy: networkPolicy)
        )
    }
}
