public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Moderations: Moderations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Moderations.Request.Create) async throws(OpenAI.Failure) -> OpenAI.API.Moderations.Reply.Create
        }
    }
}

extension OpenAI.API.Moderations: HTTP.Interface {}

extension OpenAI.API.Moderations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/moderations"
        HTTP.Body.json(OpenAI.API.Moderations.Request.Create.self)
    }
}

extension OpenAI.API.Moderations {
    public enum Request {}
}

extension OpenAI.API.Moderations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.API.Moderations.Request.Create.Input
        public var model: OpenAI.API.Moderations.Request.Create.Model?

        public init(input: OpenAI.API.Moderations.Request.Create.Input, model: OpenAI.API.Moderations.Request.Create.Model? = nil) {
            self.input = input
            self.model = model
        }
    }
}

extension OpenAI.API.Moderations {
    public enum Reply {}
}

extension OpenAI.API.Moderations.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case createModerationResponse(OpenAI.CreateModerationResponse)
        indirect case createCSAMModerationResponse(OpenAI.CreateCSAMModerationResponse)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["model"] == .string("omni-moderation-csam-latest") {
                        return .createCSAMModerationResponse(try OpenAI.CreateCSAMModerationResponse.coder.parse(json: json))
                    }
                    if json.isObject && OpenAI.has(json, ["id", "model", "results"]) { return .createModerationResponse(try OpenAI.CreateModerationResponse.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .createModerationResponse(let value): try OpenAI.CreateModerationResponse.coder.json(value)
                    case .createCSAMModerationResponse(let value): try OpenAI.CreateCSAMModerationResponse.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Moderations.Request.Create.Input.ListValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension OpenAI.API.Moderations.Request.Create.Input.ListValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: OpenAI.API.Moderations.Request.Create.Input.ListValue.Object.ImageUrl

        public init(type: String, imageUrl: OpenAI.API.Moderations.Request.Create.Input.ListValue.Object.ImageUrl) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAI.API.Moderations.Request.Create.Input.ListValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.API.Moderations.Request.Create.Input {
    public enum ListValue: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.API.Moderations.Request.Create.Input.ListValue.Object)
        indirect case objectValue(OpenAI.API.Moderations.Request.Create.Input.ListValue.ObjectValue)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("image_url") { return .object(try OpenAI.API.Moderations.Request.Create.Input.ListValue.Object.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text") { return .objectValue(try OpenAI.API.Moderations.Request.Create.Input.ListValue.ObjectValue.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try OpenAI.API.Moderations.Request.Create.Input.ListValue.Object.coder.json(value)
                    case .objectValue(let value): try OpenAI.API.Moderations.Request.Create.Input.ListValue.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Moderations.Request.Create.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case omniModerationLatest
        case omniModeration20240926
        case omniModerationCsamLatest
        case textModerationLatest
        case textModerationStable
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "omni-moderation-latest": .omniModerationLatest
                case "omni-moderation-2024-09-26": .omniModeration20240926
                case "omni-moderation-csam-latest": .omniModerationCsamLatest
                case "text-moderation-latest": .textModerationLatest
                case "text-moderation-stable": .textModerationStable
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .omniModerationLatest: "omni-moderation-latest"
            case .omniModeration20240926: "omni-moderation-2024-09-26"
            case .omniModerationCsamLatest: "omni-moderation-csam-latest"
            case .textModerationLatest: "text-moderation-latest"
            case .textModerationStable: "text-moderation-stable"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Moderations.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        indirect case listValue([OpenAI.API.Moderations.Request.Create.Input.ListValue])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray {
                        do throws(JSON.Error) { return .list(try JSON.Array(String.coder).parse(json: json)) } catch {}
                    }
                    if json.isArray { return .listValue(try JSON.Array(OpenAI.API.Moderations.Request.Create.Input.ListValue.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .listValue(let value): try JSON.Array(OpenAI.API.Moderations.Request.Create.Input.ListValue.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Moderations.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.API.Moderations.Request.Create.Model.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString
                        && [
                            .string("omni-moderation-latest"), .string("omni-moderation-2024-09-26"), .string("omni-moderation-csam-latest"), .string("text-moderation-latest"),
                            .string("text-moderation-stable"),
                        ].contains(json)
                    {
                        return .choice(try OpenAI.API.Moderations.Request.Create.Model.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.API.Moderations.Request.Create.Model.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
