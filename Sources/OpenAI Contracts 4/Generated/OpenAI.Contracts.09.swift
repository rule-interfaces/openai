public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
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

extension OpenAIContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Videos: Videos.Interface, Sendable {
        public protocol Interface {
            var characters: OpenAIContracts4.Videos.Characters { get }
            var edits: OpenAIContracts4.Videos.Edits { get }
            var extensions: OpenAIContracts4.Videos.Extensions { get }
            var content: OpenAIContracts4.Videos.Content { get }
            func list(_ query: OpenAIContracts4.Videos.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.VideoListResource
            func create(_ request: OpenAIContracts4.Videos.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VideoResource
            func get(videoId: String) async throws(OpenAI.Failure) -> OpenAI.VideoResource
            func delete(videoId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedVideoResource
            func remix(videoId: String, _ request: OpenAIContracts4.Videos.Request.Remix) async throws(OpenAI.Failure) -> OpenAI.VideoResource
        }
    }
}

extension OpenAIContracts4.Videos: HTTP.Interface {}

extension OpenAIContracts4.Videos.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/videos"
        HTTP.Query.form(OpenAIContracts4.Videos.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Videos.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/videos"
        HTTP.Body.json(OpenAIContracts4.Videos.Request.Create.self)
    }
}

extension OpenAIContracts4.Videos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/videos"
        \.videoId
    }
}

extension OpenAIContracts4.Videos.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/videos"
        \.videoId
    }
}

extension OpenAIContracts4.Videos.Remix: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/videos"
        \.videoId
        "remix"
        HTTP.Body.json(OpenAIContracts4.Videos.Request.Remix.self)
    }
}

extension OpenAIContracts4.Videos {
    public enum Request {}
}

extension OpenAIContracts4.Videos.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Videos.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAIContracts4.Videos.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAIContracts4.Videos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public var model: OpenAI.VideoModel?
        public var inputReference: OpenAI.ImageRefParam2?
        public var seconds: OpenAIContracts4.Videos.Request.Create.Seconds?
        public var size: OpenAIContracts4.Videos.Request.Create.Size?

        public init(
            prompt: String,
            model: OpenAI.VideoModel? = nil,
            inputReference: OpenAI.ImageRefParam2? = nil,
            seconds: OpenAIContracts4.Videos.Request.Create.Seconds? = nil,
            size: OpenAIContracts4.Videos.Request.Create.Size? = nil
        ) {
            self.prompt = prompt
            self.model = model
            self.inputReference = inputReference
            self.seconds = seconds
            self.size = size
        }
    }
}

extension OpenAIContracts4.Videos.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remix: Hashable, Sendable, JSON.Coded {
        public var prompt: String

        public init(prompt: String) {
            self.prompt = prompt
        }
    }
}

extension OpenAIContracts4.Videos.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Videos.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts4.Videos.Request.Create.Seconds {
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

extension OpenAIContracts4.Videos.Request.Create.Size {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "720x1280": ._720X1280
            case "1280x720": ._1280X720
            case "1024x1792": ._1024X1792
            case "1792x1024": ._1792X1024
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._720X1280: "720x1280"
        case ._1280X720: "1280x720"
        case ._1024X1792: "1024x1792"
        case ._1792X1024: "1792x1024"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts4.Videos.Request.Create {
    public enum Seconds: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _4
        case _8
        case _12
        case other(String)
    }
}

extension OpenAIContracts4.Videos.Request.Create {
    public enum Size: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _720X1280
        case _1280X720
        case _1024X1792
        case _1792X1024
        case other(String)
    }
}
