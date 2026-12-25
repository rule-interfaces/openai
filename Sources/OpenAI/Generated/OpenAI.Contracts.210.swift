public import Byte

extension OpenAI.Path {
    public struct File: Sendable {
        let contract: OpenAI.API
        let fileId: String
        public var content: OpenAI.Path.File.Content { .init(contract: contract, fileId: fileId) }
        public func get() async throws(OpenAI.Failure) -> OpenAI.OpenAIFile { try await self.contract.files.get(fileId: self.fileId) }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteFileResponse { try await self.contract.files.delete(fileId: self.fileId) }

        public struct Content: Sendable {
            let contract: OpenAI.API
            let fileId: String
            public func get() async throws(OpenAI.Failure) -> [Byte] { try await self.contract.files.content.get(fileId: self.fileId) }
        }
    }
}
