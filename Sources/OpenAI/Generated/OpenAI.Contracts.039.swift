public import Byte
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            var edits: OpenAI.API.Images.Edits { get }
            var generations: OpenAI.API.Images.Generations { get }
            var variations: OpenAI.API.Images.Variations { get }
        }
    }
}

extension OpenAI.API.Images: HTTP.Interface {}

extension OpenAI.API.Live.Sessions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(sessionId: String) async throws(OpenAI.Failure) -> [Byte]
        }
    }
}

extension OpenAI.API.Live.Sessions.Content: HTTP.Interface {}

extension OpenAI.API.Live.Sessions.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/live/sessions"
        \.sessionId
        "content"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/wav"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, OpenAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "audio", subtype: "wav"), or: OpenAI.Failure.refusal)
    }
}
