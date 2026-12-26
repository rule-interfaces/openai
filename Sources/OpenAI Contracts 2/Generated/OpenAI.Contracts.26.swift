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
public import OpenAI_Types_4

extension OpenAIContracts2.Organization.WorkloadIdentityProviders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FederationRules: FederationRules.Interface, Sendable {
        public protocol Interface {
            func list(
                workloadIdentityProviderId: String,
                _ query: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.ListQuery
            ) async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRuleListResource
            func create(
                workloadIdentityProviderId: String,
                _ request: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create
            ) async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRule
            func get(workloadIdentityProviderId: String, workloadIdentityFederationRuleId: String) async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRule
            func update(
                workloadIdentityProviderId: String,
                workloadIdentityFederationRuleId: String,
                _ request: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update
            ) async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRule
            func delete(workloadIdentityProviderId: String, workloadIdentityFederationRuleId: String) async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRuleDeletedResource
        }
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules: HTTP.Interface {}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/workload_identity_providers"
        \.workloadIdentityProviderId
        "federation_rules"
        HTTP.Query.form(OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.ListQuery.self)
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/workload_identity_providers"
        \.workloadIdentityProviderId
        "federation_rules"
        HTTP.Body.json(OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.self)
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/workload_identity_providers"
        \.workloadIdentityProviderId
        "federation_rules"
        \.workloadIdentityFederationRuleId
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/workload_identity_providers"
        \.workloadIdentityProviderId
        "federation_rules"
        \.workloadIdentityFederationRuleId
        HTTP.Body.json(OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.self)
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/workload_identity_providers"
        \.workloadIdentityProviderId
        "federation_rules"
        \.workloadIdentityFederationRuleId
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules {
    public enum Request {}
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: String?
        public var after: String?
        public var serviceAccountId: String?

        public init(limit: Int64? = nil, order: String? = nil, after: String? = nil, serviceAccountId: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.serviceAccountId = serviceAccountId
        }
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var projectId: String
        public var serviceAccountId: String
        public var attributeMatchers: [String: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.AttributeMatchers]
        public var name: String?
        public var description: String?
        public var permissions: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.Permissions?
        public var enabled: Bool?

        public init(
            projectId: String,
            serviceAccountId: String,
            attributeMatchers: [String: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.AttributeMatchers],
            name: String? = nil,
            description: String? = nil,
            permissions: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.Permissions? = nil,
            enabled: Bool? = nil
        ) {
            self.projectId = projectId
            self.serviceAccountId = serviceAccountId
            self.attributeMatchers = attributeMatchers
            self.name = name
            self.description = description
            self.permissions = permissions
            self.enabled = enabled
        }
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var attributeMatchers: [String: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.AttributeMatchers]?
        public var permissions: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.Permissions?
        public var enabled: Bool?

        public init(
            name: String? = nil,
            description: String? = nil,
            attributeMatchers: [String: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.AttributeMatchers]? = nil,
            permissions: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.Permissions? = nil,
            enabled: Bool? = nil
        ) {
            self.name = name
            self.description = description
            self.attributeMatchers = attributeMatchers
            self.permissions = permissions
            self.enabled = enabled
        }
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.AttributeMatchers.AnyValue {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.AttributeMatchers {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if true { return .any(try OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.AttributeMatchers.AnyValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .any(let value): try OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.AttributeMatchers.AnyValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.AttributeMatchers {
    public enum AnyValue: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case number(Double)
        case other(JSON)
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.Permissions {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("restricted") { return .restrictedPermissionsParam(try OpenAI.RestrictedPermissionsParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("service_account_default") { return .defaultPermissionsParam(try OpenAI.DefaultPermissionsParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .defaultPermissionsParam(let value): try OpenAI.DefaultPermissionsParam.coder.json(value)
                case .restrictedPermissionsParam(let value): try OpenAI.RestrictedPermissionsParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create {
    public enum AttributeMatchers: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case any(OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.AttributeMatchers.AnyValue)
        case other(JSON)
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create {
    public enum Permissions: Hashable, Sendable, JSON.Coded {
        indirect case defaultPermissionsParam(OpenAI.DefaultPermissionsParam)
        indirect case restrictedPermissionsParam(OpenAI.RestrictedPermissionsParam)
        case other(JSON)
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.AttributeMatchers.AnyValue {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.AttributeMatchers {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if true { return .any(try OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.AttributeMatchers.AnyValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .any(let value): try OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.AttributeMatchers.AnyValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.AttributeMatchers {
    public enum AnyValue: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case number(Double)
        case other(JSON)
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.Permissions {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("restricted") { return .restrictedPermissionsParam(try OpenAI.RestrictedPermissionsParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("service_account_default") { return .defaultPermissionsParam(try OpenAI.DefaultPermissionsParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .defaultPermissionsParam(let value): try OpenAI.DefaultPermissionsParam.coder.json(value)
                case .restrictedPermissionsParam(let value): try OpenAI.RestrictedPermissionsParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update {
    public enum AttributeMatchers: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case any(OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.AttributeMatchers.AnyValue)
        case other(JSON)
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update {
    public enum Permissions: Hashable, Sendable, JSON.Coded {
        indirect case defaultPermissionsParam(OpenAI.DefaultPermissionsParam)
        indirect case restrictedPermissionsParam(OpenAI.RestrictedPermissionsParam)
        case other(JSON)
    }
}
