public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAIContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Moderations: Moderations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts3.Moderations.Request.Create) async throws(OpenAI.Failure) -> OpenAIContracts3.Moderations.Reply.Create
        }
    }
}

extension OpenAIContracts3.Moderations: HTTP.Interface {}

extension OpenAIContracts3.Moderations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/moderations"
        HTTP.Body.json(OpenAIContracts3.Moderations.Request.Create.self)
    }
}

extension OpenAIContracts3.Moderations {
    public enum Request {}
}

extension OpenAIContracts3.Moderations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var input: OpenAIContracts3.Moderations.Request.Create.Input
        public var model: OpenAIContracts3.Moderations.Request.Create.Model?

        public init(input: OpenAIContracts3.Moderations.Request.Create.Input, model: OpenAIContracts3.Moderations.Request.Create.Model? = nil) {
            self.input = input
            self.model = model
        }
    }
}

extension OpenAIContracts3.Moderations {
    public enum Reply {}
}

extension OpenAIContracts3.Moderations.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case createModerationResponse(OpenAI.CreateModerationResponse)
        indirect case createCsamModerationResponse(OpenAI.CreateCSAMModerationResponse)
        case other(JSON)
    }
}

extension OpenAIContracts3.Moderations.Request.Create.Input.ListValue.Object.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Moderations.Request.Create.Input.ListValue.Object {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension OpenAIContracts3.Moderations.Request.Create.Input.ListValue.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.url = url
        }
    }
}

extension OpenAIContracts3.Moderations.Request.Create.Input.ListValue.ObjectValue.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Moderations.Request.Create.Input.ListValue.ObjectValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension OpenAIContracts3.Moderations.Request.Create.Input.ListValue {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_url") { return .object(try OpenAIContracts3.Moderations.Request.Create.Input.ListValue.Object.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .objectValue(try OpenAIContracts3.Moderations.Request.Create.Input.ListValue.ObjectValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try OpenAIContracts3.Moderations.Request.Create.Input.ListValue.Object.coder.json(value)
                case .objectValue(let value): try OpenAIContracts3.Moderations.Request.Create.Input.ListValue.ObjectValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Moderations.Request.Create.Input.ListValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let type: OpenAIContracts3.Moderations.Request.Create.Input.ListValue.Object.TypeValue
        public var imageUrl: OpenAIContracts3.Moderations.Request.Create.Input.ListValue.Object.ImageUrl

        public init(imageUrl: OpenAIContracts3.Moderations.Request.Create.Input.ListValue.Object.ImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(type: OpenAIContracts3.Moderations.Request.Create.Input.ListValue.Object.TypeValue, imageUrl: OpenAIContracts3.Moderations.Request.Create.Input.ListValue.Object.ImageUrl) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAIContracts3.Moderations.Request.Create.Input.ListValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public let type: OpenAIContracts3.Moderations.Request.Create.Input.ListValue.ObjectValue.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: OpenAIContracts3.Moderations.Request.Create.Input.ListValue.ObjectValue.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAIContracts3.Moderations.Request.Create.Input {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .anyList(try JSON.Array(OpenAIContracts3.Moderations.Request.Create.Input.ListValue.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .anyList(let value): try JSON.Array(OpenAIContracts3.Moderations.Request.Create.Input.ListValue.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Moderations.Request.Create.Input {
    public enum ListValue: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAIContracts3.Moderations.Request.Create.Input.ListValue.Object)
        indirect case objectValue(OpenAIContracts3.Moderations.Request.Create.Input.ListValue.ObjectValue)
        case other(JSON)
    }
}

extension OpenAIContracts3.Moderations.Request.Create.Model.Choice {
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

    public var rawValue: String { description }

    public var description: String {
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

extension OpenAIContracts3.Moderations.Request.Create.Model {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("omni-moderation-latest"),
                        .string("omni-moderation-2024-09-26"),
                        .string("omni-moderation-csam-latest"),
                        .string("text-moderation-latest"),
                        .string("text-moderation-stable"),
                    ].contains(json)
                {
                    return .choice(try OpenAIContracts3.Moderations.Request.Create.Model.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAIContracts3.Moderations.Request.Create.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Moderations.Request.Create.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case omniModerationLatest
        case omniModeration20240926
        case omniModerationCsamLatest
        case textModerationLatest
        case textModerationStable
        case other(String)
    }
}

extension OpenAIContracts3.Moderations.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textList([String])
        indirect case anyList([OpenAIContracts3.Moderations.Request.Create.Input.ListValue])
        case other(JSON)
    }
}

extension OpenAIContracts3.Moderations.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAIContracts3.Moderations.Request.Create.Model.Choice)
        case other(JSON)
    }
}

extension OpenAIContracts3.Moderations.Reply.Create {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["model"] == .string("omni-moderation-csam-latest") { return .createCsamModerationResponse(try OpenAI.CreateCSAMModerationResponse.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["id", "model", "results"]) { return .createModerationResponse(try OpenAI.CreateModerationResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createModerationResponse(let value): try OpenAI.CreateModerationResponse.coder.json(value)
                case .createCsamModerationResponse(let value): try OpenAI.CreateCSAMModerationResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
