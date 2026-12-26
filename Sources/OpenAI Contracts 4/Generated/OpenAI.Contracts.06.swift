public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAIContracts4.Videos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Edits: Edits.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts4.Videos.Edits.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VideoResource
        }
    }
}

extension OpenAIContracts4.Videos.Edits: HTTP.Interface {}

extension OpenAIContracts4.Videos.Edits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/videos/edits"
        HTTP.Body.json(OpenAIContracts4.Videos.Edits.Request.Create.self)
    }
}

extension OpenAIContracts4.Videos.Edits {
    public enum Request {}
}

extension OpenAIContracts4.Videos.Edits.Request {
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
