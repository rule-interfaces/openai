public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension OpenAI.Path {
    public struct Upload: Sendable {
        let contract: OpenAI.API
        let uploadId: String
        public func cancel() async throws(OpenAI.Failure) -> OpenAI.Upload { try await self.contract.uploads.cancel(uploadId: self.uploadId) }
        public func complete(partIds: [String], md5: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Upload {
            try await self.contract.uploads.complete(uploadId: self.uploadId, OpenAI.API.Uploads.Request.Complete(partIds: partIds, md5: md5))
        }
        public func parts(data: HTTP.Body.Multipart.File) async throws(OpenAI.Failure) -> OpenAI.UploadPart {
            try await self.contract.uploads.parts(uploadId: self.uploadId, OpenAI.API.Uploads.Request.Parts(data: data))
        }
    }
}
