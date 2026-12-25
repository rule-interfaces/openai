extension OpenAI.Path {
    public struct Uploads: Sendable {
        let contract: OpenAI.API
        public func create(
            filename: String,
            purpose: OpenAI.API.Uploads.Request.Create.Purpose,
            bytes: Int64,
            mimeType: String,
            expiresAfter: OpenAI.FileExpirationAfter? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.Upload {
            try await self.contract.uploads.create(OpenAI.API.Uploads.Request.Create(filename: filename, purpose: purpose, bytes: bytes, mimeType: mimeType, expiresAfter: expiresAfter))
        }
    }
}
