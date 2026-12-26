public import Byte
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAIContracts4.Agents.Sessions.Artifacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(sessionId: String, artifactId: String) async throws(OpenAI.Failure) -> [Byte]
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Artifacts.Content: HTTP.Interface {}

extension OpenAIContracts4.Agents.Sessions.Artifacts.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "artifacts"
        \.artifactId
        "content"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, OpenAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: OpenAI.Failure.refusal)
    }
}
