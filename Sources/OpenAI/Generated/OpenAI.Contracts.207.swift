public import Byte

extension OpenAI.Path {
    public struct Container: Sendable {
        let contract: OpenAI.API
        let containerId: String
        public var files: OpenAI.Path.Container.Files { .init(contract: contract, containerId: containerId) }
        public func file(_ fileId: String) -> OpenAI.Path.Container.File { .init(contract: contract, containerId: containerId, fileId: fileId) }
        public func get() async throws(OpenAI.Failure) -> OpenAI.ContainerResource { try await self.contract.containers.get(containerId: self.containerId) }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.API.Containers.Reply.Delete { try await self.contract.containers.delete(containerId: self.containerId) }

        public struct Files: Sendable {
            let contract: OpenAI.API
            let containerId: String
            public func list(
                limit: Int64? = nil,
                order: OpenAI.API.Containers.Files.Request.ListQuery.Order? = nil,
                after: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ContainerFileListResource {
                try await self.contract.containers.files.list(containerId: self.containerId, OpenAI.API.Containers.Files.Request.ListQuery(limit: limit, order: order, after: after))
            }
            public func create(fileId: String? = nil, file: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ContainerFileResource {
                try await self.contract.containers.files.create(containerId: self.containerId, OpenAI.API.Containers.Files.Request.Create(fileId: fileId, file: file))
            }
        }

        public struct File: Sendable {
            let contract: OpenAI.API
            let containerId: String
            let fileId: String
            public var content: OpenAI.Path.Container.File.Content { .init(contract: contract, containerId: containerId, fileId: fileId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.ContainerFileResource { try await self.contract.containers.files.get(containerId: self.containerId, fileId: self.fileId) }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.API.Containers.Files.Reply.Delete {
                try await self.contract.containers.files.delete(containerId: self.containerId, fileId: self.fileId)
            }

            public struct Content: Sendable {
                let contract: OpenAI.API
                let containerId: String
                let fileId: String
                public func get() async throws(OpenAI.Failure) -> [Byte] { try await self.contract.containers.files.content.get(containerId: self.containerId, fileId: self.fileId) }
            }
        }
    }
}
