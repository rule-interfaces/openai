public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.VectorStores.Files {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(vectorStoreId: String, fileId: String) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileContentResponse
        }
    }
}

extension OpenAI.API.VectorStores.Files.Content: HTTP.Interface {}

extension OpenAI.API.VectorStores.Files.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vector_stores"
        \.vectorStoreId
        "files"
        \.fileId
        "content"
    }
}
