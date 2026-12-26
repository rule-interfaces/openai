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
public import OpenAI_Types_3

extension OpenAIContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Containers: Containers.Interface, Sendable {
        public protocol Interface {
            var files: OpenAIContracts2.Containers.Files { get }
            func list(_ query: OpenAIContracts2.Containers.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ContainerListResource
            func create(_ request: OpenAIContracts2.Containers.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ContainerResource
            func get(containerId: String) async throws(OpenAI.Failure) -> OpenAI.ContainerResource
            func delete(containerId: String) async throws(OpenAI.Failure) -> OpenAIContracts2.Containers.Reply.Delete
        }
    }
}

extension OpenAIContracts2.Containers: HTTP.Interface {}

extension OpenAIContracts2.Containers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/containers"
        HTTP.Query.form(OpenAIContracts2.Containers.Request.ListQuery.self)
    }
}

extension OpenAIContracts2.Containers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/containers"
        HTTP.Body.json(OpenAIContracts2.Containers.Request.Create.self)
    }
}

extension OpenAIContracts2.Containers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/containers"
        \.containerId
    }
}

extension OpenAIContracts2.Containers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/containers"
        \.containerId
    }
}

extension OpenAIContracts2.Containers {
    public enum Request {}
}

extension OpenAIContracts2.Containers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts2.Containers.Request.ListQuery.Order?
        public var after: String?
        public var name: String?

        public init(limit: Int64? = nil, order: OpenAIContracts2.Containers.Request.ListQuery.Order? = nil, after: String? = nil, name: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.name = name
        }
    }
}

extension OpenAIContracts2.Containers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var fileIds: [String]?
        public var expiresAfter: OpenAIContracts2.Containers.Request.Create.ExpiresAfter?
        public var skills: [OpenAIContracts2.Containers.Request.Create.Skills]?
        public var memoryLimit: OpenAIContracts2.Containers.Request.Create.MemoryLimit?
        public var networkPolicy: OpenAIContracts2.Containers.Request.Create.NetworkPolicy?

        public init(
            name: String,
            fileIds: [String]? = nil,
            expiresAfter: OpenAIContracts2.Containers.Request.Create.ExpiresAfter? = nil,
            skills: [OpenAIContracts2.Containers.Request.Create.Skills]? = nil,
            memoryLimit: OpenAIContracts2.Containers.Request.Create.MemoryLimit? = nil,
            networkPolicy: OpenAIContracts2.Containers.Request.Create.NetworkPolicy? = nil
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

extension OpenAIContracts2.Containers {
    public enum Reply {}
}

extension OpenAIContracts2.Containers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let object: OpenAIContracts2.Containers.Reply.Delete.Object
        public var deleted: Bool
        public var id: String

        public init(deleted: Bool, id: String) {
            self.deleted = deleted
            self.id = id
            self.object = .containerDeleted
        }

        private init(object: OpenAIContracts2.Containers.Reply.Delete.Object, deleted: Bool, id: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
        }
    }
}

extension OpenAIContracts2.Containers.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Containers.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts2.Containers.Request.Create.ExpiresAfter.Anchor {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Containers.Request.Create.ExpiresAfter {
    public enum Anchor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lastActiveAt = "last_active_at"
    }
}

extension OpenAIContracts2.Containers.Request.Create.Skills {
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

extension OpenAIContracts2.Containers.Request.Create.MemoryLimit {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1G: "1g"
        case ._4G: "4g"
        case ._16G: "16g"
        case ._64G: "64g"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Containers.Request.Create.NetworkPolicy {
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

extension OpenAIContracts2.Containers.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAfter: Hashable, Sendable, JSON.Coded {
        public let anchor: OpenAIContracts2.Containers.Request.Create.ExpiresAfter.Anchor
        public var minutes: Int64

        public init(minutes: Int64) {
            self.minutes = minutes
            self.anchor = .lastActiveAt
        }

        private init(anchor: OpenAIContracts2.Containers.Request.Create.ExpiresAfter.Anchor, minutes: Int64) {
            self.anchor = anchor
            self.minutes = minutes
        }
    }
}

extension OpenAIContracts2.Containers.Request.Create {
    public enum Skills: Hashable, Sendable, JSON.Coded {
        indirect case skillReferenceParam(OpenAI.SkillReferenceParam)
        indirect case inlineSkillParam(OpenAI.InlineSkillParam)
        case other(JSON)
    }
}

extension OpenAIContracts2.Containers.Request.Create {
    public enum MemoryLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1G
        case _4G
        case _16G
        case _64G
        case other(String)
    }
}

extension OpenAIContracts2.Containers.Request.Create {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case containerNetworkPolicyDisabledParam(OpenAI.ContainerNetworkPolicyDisabledParam)
        indirect case containerNetworkPolicyAllowlistParam(OpenAI.ContainerNetworkPolicyAllowlistParam)
        case other(JSON)
    }
}

extension OpenAIContracts2.Containers.Reply.Delete.Object {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Containers.Reply.Delete {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerDeleted = "container.deleted"
    }
}
