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

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Containers: Containers.Interface, Sendable {
        public protocol Interface {
            var files: OpenAI.API.Containers.Files { get }
            func list(_ query: OpenAI.API.Containers.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ContainerListResource
            func create(_ request: OpenAI.API.Containers.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ContainerResource
            func get(containerId: String) async throws(OpenAI.Failure) -> OpenAI.ContainerResource
            func delete(containerId: String) async throws(OpenAI.Failure) -> OpenAI.API.Containers.Reply.Delete
        }
    }
}

extension OpenAI.API.Containers: HTTP.Interface {}

extension OpenAI.API.Containers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/containers"
        HTTP.Query.form(OpenAI.API.Containers.Request.ListQuery.self)
    }
}

extension OpenAI.API.Containers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/containers"
        HTTP.Body.json(OpenAI.API.Containers.Request.Create.self)
    }
}

extension OpenAI.API.Containers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/containers"
        \.containerId
    }
}

extension OpenAI.API.Containers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/containers"
        \.containerId
    }
}

extension OpenAI.API.Containers {
    public enum Request {}
}

extension OpenAI.API.Containers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Containers.Request.ListQuery.Order?
        public var after: String?
        public var name: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Containers.Request.ListQuery.Order? = nil, after: String? = nil, name: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.name = name
        }
    }
}

extension OpenAI.API.Containers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var fileIds: [String]?
        public var expiresAfter: OpenAI.API.Containers.Request.Create.ExpiresAfter?
        public var skills: [OpenAI.API.Containers.Request.Create.Skills]?
        public var memoryLimit: OpenAI.API.Containers.Request.Create.MemoryLimit?
        public var networkPolicy: OpenAI.API.Containers.Request.Create.NetworkPolicy?

        public init(
            name: String,
            fileIds: [String]? = nil,
            expiresAfter: OpenAI.API.Containers.Request.Create.ExpiresAfter? = nil,
            skills: [OpenAI.API.Containers.Request.Create.Skills]? = nil,
            memoryLimit: OpenAI.API.Containers.Request.Create.MemoryLimit? = nil,
            networkPolicy: OpenAI.API.Containers.Request.Create.NetworkPolicy? = nil
        ) {
            self.name = name
            self.fileIds = fileIds
            self.expiresAfter = expiresAfter
            self.skills = skills
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
        }
    }
}

extension OpenAI.API.Containers {
    public enum Reply {}
}

extension OpenAI.API.Containers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var deleted: Bool
        public var id: String

        public init(object: String, deleted: Bool, id: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
        }
    }
}

extension OpenAI.API.Containers.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Containers.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAfter: Hashable, Sendable, JSON.Coded {
        public var anchor: String
        public var minutes: Int64

        public init(anchor: String, minutes: Int64) {
            self.anchor = anchor
            self.minutes = minutes
        }
    }
}

extension OpenAI.API.Containers.Request.Create {
    public enum Skills: Hashable, Sendable, JSON.Coded {
        indirect case skillReferenceParam(OpenAI.SkillReferenceParam)
        indirect case inlineSkillParam(OpenAI.InlineSkillParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("inline") { return .inlineSkillParam(try OpenAI.InlineSkillParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("skill_reference") { return .skillReferenceParam(try OpenAI.SkillReferenceParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .skillReferenceParam(let value): try OpenAI.SkillReferenceParam.coder.json(value)
                    case .inlineSkillParam(let value): try OpenAI.InlineSkillParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Containers.Request.Create {
    public enum MemoryLimit: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case _1G
        case _4G
        case _16G
        case _64G
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "1g": ._1G
                case "4g": ._4G
                case "16g": ._16G
                case "64g": ._64G
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case ._1G: "1g"
            case ._4G: "4g"
            case ._16G: "16g"
            case ._64G: "64g"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Containers.Request.Create {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case containerNetworkPolicyDisabledParam(OpenAI.ContainerNetworkPolicyDisabledParam)
        indirect case containerNetworkPolicyAllowlistParam(OpenAI.ContainerNetworkPolicyAllowlistParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("allowlist") { return .containerNetworkPolicyAllowlistParam(try OpenAI.ContainerNetworkPolicyAllowlistParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("disabled") { return .containerNetworkPolicyDisabledParam(try OpenAI.ContainerNetworkPolicyDisabledParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .containerNetworkPolicyDisabledParam(let value): try OpenAI.ContainerNetworkPolicyDisabledParam.coder.json(value)
                    case .containerNetworkPolicyAllowlistParam(let value): try OpenAI.ContainerNetworkPolicyAllowlistParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
