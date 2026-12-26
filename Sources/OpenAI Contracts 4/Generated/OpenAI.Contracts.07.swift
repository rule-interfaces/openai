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
    public struct Extensions: Extensions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts4.Videos.Extensions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VideoResource
        }
    }
}

extension OpenAIContracts4.Videos.Extensions: HTTP.Interface {}

extension OpenAIContracts4.Videos.Extensions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/videos/extensions"
        HTTP.Body.json(OpenAIContracts4.Videos.Extensions.Request.Create.self)
    }
}

extension OpenAIContracts4.Videos.Extensions {
    public enum Request {}
}

extension OpenAIContracts4.Videos.Extensions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var video: OpenAI.VideoReferenceInputParam
        public var prompt: String
        public var seconds: OpenAIContracts4.Videos.Extensions.Request.Create.Seconds

        public init(video: OpenAI.VideoReferenceInputParam, prompt: String, seconds: OpenAIContracts4.Videos.Extensions.Request.Create.Seconds) {
            self.video = video
            self.prompt = prompt
            self.seconds = seconds
        }
    }
}

extension OpenAIContracts4.Videos.Extensions.Request.Create.Seconds {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "4": ._4
            case "8": ._8
            case "12": ._12
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._4: "4"
        case ._8: "8"
        case ._12: "12"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts4.Videos.Extensions.Request.Create {
    public enum Seconds: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _4
        case _8
        case _12
        case other(String)
    }
}
