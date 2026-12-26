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

extension OpenAIContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Skills: Skills.Interface, Sendable {
        public protocol Interface {
            var content: OpenAIContracts4.Skills.Content { get }
            var versions: OpenAIContracts4.Skills.Versions { get }
            func list(_ query: OpenAIContracts4.Skills.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.SkillListResource
            func create(_ request: OpenAIContracts4.Skills.Request.Create) async throws(OpenAI.Failure) -> OpenAI.SkillResource
            func get(skillId: String) async throws(OpenAI.Failure) -> OpenAI.SkillResource
            func update(skillId: String, _ request: OpenAIContracts4.Skills.Request.Update) async throws(OpenAI.Failure) -> OpenAI.SkillResource
            func delete(skillId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedSkillResource
        }
    }
}

extension OpenAIContracts4.Skills: HTTP.Interface {}

extension OpenAIContracts4.Skills.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/skills"
        HTTP.Query.form(OpenAIContracts4.Skills.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Skills.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/skills"
        HTTP.Body.json(OpenAIContracts4.Skills.Request.Create.self)
    }
}

extension OpenAIContracts4.Skills.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/skills"
        \.skillId
    }
}

extension OpenAIContracts4.Skills.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/skills"
        \.skillId
        HTTP.Body.json(OpenAIContracts4.Skills.Request.Update.self)
    }
}

extension OpenAIContracts4.Skills.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/skills"
        \.skillId
    }
}

extension OpenAIContracts4.Skills {
    public enum Request {}
}

extension OpenAIContracts4.Skills.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Skills.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAIContracts4.Skills.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAIContracts4.Skills.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var files: OpenAIContracts4.Skills.Request.Create.Files

        public init(files: OpenAIContracts4.Skills.Request.Create.Files) {
            self.files = files
        }
    }
}

extension OpenAIContracts4.Skills.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var defaultVersion: String

        public init(defaultVersion: String) {
            self.defaultVersion = defaultVersion
        }
    }
}

extension OpenAIContracts4.Skills.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Skills.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts4.Skills.Request.Create.Files {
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

extension OpenAIContracts4.Skills.Request.Create {
    public enum Files: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}
