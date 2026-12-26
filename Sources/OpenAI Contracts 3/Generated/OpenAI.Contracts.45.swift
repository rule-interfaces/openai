public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAIContracts3.VectorStores.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(vectorStoreId: String, fileId: String) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileContentResponse
        }
    }
}

extension OpenAIContracts3.VectorStores.Files.Content: HTTP.Interface {}

extension OpenAIContracts3.VectorStores.Files.Content.Get: HTTP.Operation {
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
