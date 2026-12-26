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
public import OpenAI_Types_4

extension OpenAIContracts4.Skills {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var content: OpenAIContracts4.Skills.Versions.Content { get }
            func list(skillId: String, _ query: OpenAIContracts4.Skills.Versions.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.SkillVersionListResource
            func create(skillId: String, _ request: OpenAIContracts4.Skills.Versions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.SkillVersionResource
            func get(skillId: String, version: String) async throws(OpenAI.Failure) -> OpenAI.SkillVersionResource
            func delete(skillId: String, version: String) async throws(OpenAI.Failure) -> OpenAI.DeletedSkillVersionResource
        }
    }
}

extension OpenAIContracts4.Skills.Versions: HTTP.Interface {}

extension OpenAIContracts4.Skills.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/skills"
        \.skillId
        "versions"
        HTTP.Query.form(OpenAIContracts4.Skills.Versions.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Skills.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/skills"
        \.skillId
        "versions"
        HTTP.Body.json(OpenAIContracts4.Skills.Versions.Request.Create.self)
    }
}

extension OpenAIContracts4.Skills.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/skills"
        \.skillId
        "versions"
        \.version
    }
}

extension OpenAIContracts4.Skills.Versions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/skills"
        \.skillId
        "versions"
        \.version
    }
}

extension OpenAIContracts4.Skills.Versions {
    public enum Request {}
}

extension OpenAIContracts4.Skills.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Skills.Versions.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAIContracts4.Skills.Versions.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAIContracts4.Skills.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var files: OpenAIContracts4.Skills.Versions.Request.Create.Files
        public var `default`: Bool?

        public init(files: OpenAIContracts4.Skills.Versions.Request.Create.Files, default: Bool? = nil) {
            self.files = files
            self.`default` = `default`
        }
    }
}

extension OpenAIContracts4.Skills.Versions.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Skills.Versions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts4.Skills.Versions.Request.Create.Files {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts4.Skills.Versions.Request.Create {
    public enum Files: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}
