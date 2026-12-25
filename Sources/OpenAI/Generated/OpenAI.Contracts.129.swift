public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Videos {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Edits: Edits.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Videos.Edits.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VideoResource
        }
    }
}

extension OpenAI.API.Videos.Edits: HTTP.Interface {}

extension OpenAI.API.Videos.Edits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/videos/edits"
        HTTP.Body.json(OpenAI.API.Videos.Edits.Request.Create.self)
    }
}

extension OpenAI.API.Videos.Edits {
    public enum Request {}
}

extension OpenAI.API.Videos.Edits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var video: OpenAI.VideoReferenceInputParam
        public var prompt: String

        public init(video: OpenAI.VideoReferenceInputParam, prompt: String) {
            self.video = video
            self.prompt = prompt
        }
    }
}
