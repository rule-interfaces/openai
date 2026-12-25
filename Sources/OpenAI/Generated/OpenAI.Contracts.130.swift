public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Videos {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Extensions: Extensions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Videos.Extensions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VideoResource
        }
    }
}

extension OpenAI.API.Videos.Extensions: HTTP.Interface {}

extension OpenAI.API.Videos.Extensions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/videos/extensions"
        HTTP.Body.json(OpenAI.API.Videos.Extensions.Request.Create.self)
    }
}

extension OpenAI.API.Videos.Extensions {
    public enum Request {}
}

extension OpenAI.API.Videos.Extensions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var video: OpenAI.VideoReferenceInputParam
        public var prompt: String
        public var seconds: OpenAI.API.Videos.Extensions.Request.Create.Seconds

        public init(video: OpenAI.VideoReferenceInputParam, prompt: String, seconds: OpenAI.API.Videos.Extensions.Request.Create.Seconds) {
            self.video = video
            self.prompt = prompt
            self.seconds = seconds
        }
    }
}

extension OpenAI.API.Videos.Extensions.Request.Create {
    public enum Seconds: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case _4
        case _8
        case _12
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "4": ._4
                case "8": ._8
                case "12": ._12
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case ._4: "4"
            case ._8: "8"
            case ._12: "12"
            case .other(let value): value
            }
        }
    }
}
