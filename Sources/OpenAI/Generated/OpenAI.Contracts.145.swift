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

extension OpenAI.API.Agents.Environments {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAI.API.Agents.Environments.Templates.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.EnvironmentTemplateListResource
            func create(_ request: OpenAI.API.Agents.Environments.Templates.Request.Create) async throws(OpenAI.Failure) -> OpenAI.EnvironmentTemplateResource
            func get(environmentTemplateId: String) async throws(OpenAI.Failure) -> OpenAI.EnvironmentTemplateResource
            func update(environmentTemplateId: String, _ request: OpenAI.API.Agents.Environments.Templates.Request.Update) async throws(OpenAI.Failure) -> OpenAI.EnvironmentTemplateResource
            func delete(environmentTemplateId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedEnvironmentTemplateResource
        }
    }
}

extension OpenAI.API.Agents.Environments.Templates: HTTP.Interface {}

extension OpenAI.API.Agents.Environments.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/environments/templates"
        HTTP.Query.form(OpenAI.API.Agents.Environments.Templates.Request.ListQuery.self)
    }
}

extension OpenAI.API.Agents.Environments.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/environments/templates"
        HTTP.Body.json(OpenAI.API.Agents.Environments.Templates.Request.Create.self)
    }
}

extension OpenAI.API.Agents.Environments.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/environments/templates"
        \.environmentTemplateId
    }
}

extension OpenAI.API.Agents.Environments.Templates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/environments/templates"
        \.environmentTemplateId
        HTTP.Body.json(OpenAI.API.Agents.Environments.Templates.Request.Update.self)
    }
}

extension OpenAI.API.Agents.Environments.Templates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/agents/environments/templates"
        \.environmentTemplateId
    }
}

extension OpenAI.API.Agents.Environments.Templates {
    public enum Request {}
}

extension OpenAI.API.Agents.Environments.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Agents.Environments.Templates.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Agents.Environments.Templates.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAI.API.Agents.Environments.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var packages: OpenAI.EnvironmentPackagesParam?
        public var setupCommands: [OpenAI.SetupCommandParam]?
        public var network: OpenAI.NetworkPolicyParam?
        public var desktop: OpenAI.DesktopParam?
        public var env: [String: String]?
        public var capabilityDirectories: [String]?
        public var skills: [OpenAI.HostedSkillParam]?
        public var plugins: [OpenAI.HostedPluginParamInline]?
        public var files: [OpenAI.HostedEnvironmentFileParam]?
        public var name: String?

        public init(
            packages: OpenAI.EnvironmentPackagesParam? = nil,
            setupCommands: [OpenAI.SetupCommandParam]? = nil,
            network: OpenAI.NetworkPolicyParam? = nil,
            desktop: OpenAI.DesktopParam? = nil,
            env: [String: String]? = nil,
            capabilityDirectories: [String]? = nil,
            skills: [OpenAI.HostedSkillParam]? = nil,
            plugins: [OpenAI.HostedPluginParamInline]? = nil,
            files: [OpenAI.HostedEnvironmentFileParam]? = nil,
            name: String? = nil
        ) {
            self.packages = packages
            self.setupCommands = setupCommands
            self.network = network
            self.desktop = desktop
            self.env = env
            self.capabilityDirectories = capabilityDirectories
            self.skills = skills
            self.plugins = plugins
            self.files = files
            self.name = name
        }
    }
}

extension OpenAI.API.Agents.Environments.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var packages: OpenAI.EnvironmentPackagesParam?
        public var setupCommands: [OpenAI.SetupCommandParam]?
        public var network: OpenAI.NetworkPolicyParam?
        public var desktop: OpenAI.DesktopParam?
        public var env: [String: String]?
        public var capabilityDirectories: [String]?
        public var skills: [OpenAI.HostedSkillParam]?
        public var plugins: [OpenAI.HostedPluginParamInline]?
        public var files: [OpenAI.HostedEnvironmentFileParam]?

        public init(
            name: String? = nil,
            packages: OpenAI.EnvironmentPackagesParam? = nil,
            setupCommands: [OpenAI.SetupCommandParam]? = nil,
            network: OpenAI.NetworkPolicyParam? = nil,
            desktop: OpenAI.DesktopParam? = nil,
            env: [String: String]? = nil,
            capabilityDirectories: [String]? = nil,
            skills: [OpenAI.HostedSkillParam]? = nil,
            plugins: [OpenAI.HostedPluginParamInline]? = nil,
            files: [OpenAI.HostedEnvironmentFileParam]? = nil
        ) {
            self.name = name
            self.packages = packages
            self.setupCommands = setupCommands
            self.network = network
            self.desktop = desktop
            self.env = env
            self.capabilityDirectories = capabilityDirectories
            self.skills = skills
            self.plugins = plugins
            self.files = files
        }
    }
}

extension OpenAI.API.Agents.Environments.Templates.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
