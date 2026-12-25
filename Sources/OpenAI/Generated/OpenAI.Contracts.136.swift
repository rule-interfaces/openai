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
    public struct Skills: Skills.Interface, Sendable {
        public protocol Interface {
            var content: OpenAI.API.Skills.Content { get }
            var versions: OpenAI.API.Skills.Versions { get }
            func list(_ query: OpenAI.API.Skills.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.SkillListResource
            func create(_ request: OpenAI.API.Skills.Request.Create) async throws(OpenAI.Failure) -> OpenAI.SkillResource
            func get(skillId: String) async throws(OpenAI.Failure) -> OpenAI.SkillResource
            func update(skillId: String, _ request: OpenAI.API.Skills.Request.Update) async throws(OpenAI.Failure) -> OpenAI.SkillResource
            func delete(skillId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedSkillResource
        }
    }
}

extension OpenAI.API.Skills: HTTP.Interface {}

extension OpenAI.API.Skills.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/skills"
        HTTP.Query.form(OpenAI.API.Skills.Request.ListQuery.self)
    }
}

extension OpenAI.API.Skills.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/skills"
        HTTP.Body.json(OpenAI.API.Skills.Request.Create.self)
    }
}

extension OpenAI.API.Skills.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/skills"
        \.skillId
    }
}

extension OpenAI.API.Skills.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/skills"
        \.skillId
        HTTP.Body.json(OpenAI.API.Skills.Request.Update.self)
    }
}

extension OpenAI.API.Skills.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/skills"
        \.skillId
    }
}

extension OpenAI.API.Skills {
    public enum Request {}
}

extension OpenAI.API.Skills.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Skills.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Skills.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAI.API.Skills.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var files: OpenAI.API.Skills.Request.Create.Files

        public init(files: OpenAI.API.Skills.Request.Create.Files) {
            self.files = files
        }
    }
}

extension OpenAI.API.Skills.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var defaultVersion: String

        public init(defaultVersion: String) {
            self.defaultVersion = defaultVersion
        }
    }
}

extension OpenAI.API.Skills.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Skills.Request.Create {
    public enum Files: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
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
}
