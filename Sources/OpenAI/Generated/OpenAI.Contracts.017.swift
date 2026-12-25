public import Byte
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension OpenAI.API.Containers.Files {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(containerId: String, fileId: String) async throws(OpenAI.Failure) -> [Byte]
        }
    }
}

extension OpenAI.API.Containers.Files.Content: HTTP.Interface {}

extension OpenAI.API.Containers.Files.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/containers"
        \.containerId
        "files"
        \.fileId
        "content"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, OpenAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: OpenAI.Failure.refusal)
    }
}
