public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformFederationRule: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.PlatformFederationRule.Object
        public var id: String
        public var workloadIdentityProviderId: String
        public var projectId: String
        public var serviceAccountId: String
        public var attributeMatchers: [String: OpenAI.PlatformFederationRule.AttributeMatchers]
        public var permissions: OpenAI.PlatformFederationRule.Permissions
        public var enabled: Bool
        public var createdAt: Int64
        public var updatedAt: Int64
        public var name: String?
        public var description: String?

        public init(
            id: String,
            workloadIdentityProviderId: String,
            projectId: String,
            serviceAccountId: String,
            attributeMatchers: [String: OpenAI.PlatformFederationRule.AttributeMatchers],
            permissions: OpenAI.PlatformFederationRule.Permissions,
            enabled: Bool,
            createdAt: Int64,
            updatedAt: Int64,
            name: String? = nil,
            description: String? = nil
        ) {
            self.id = id
            self.workloadIdentityProviderId = workloadIdentityProviderId
            self.projectId = projectId
            self.serviceAccountId = serviceAccountId
            self.attributeMatchers = attributeMatchers
            self.permissions = permissions
            self.enabled = enabled
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.description = description
            self.object = .organizationWorkloadIdentityFederationRule
        }

        private init(
            object: OpenAI.PlatformFederationRule.Object,
            id: String,
            workloadIdentityProviderId: String,
            projectId: String,
            serviceAccountId: String,
            attributeMatchers: [String: OpenAI.PlatformFederationRule.AttributeMatchers],
            permissions: OpenAI.PlatformFederationRule.Permissions,
            enabled: Bool,
            createdAt: Int64,
            updatedAt: Int64,
            name: String?,
            description: String?
        ) {
            self.object = object
            self.id = id
            self.workloadIdentityProviderId = workloadIdentityProviderId
            self.projectId = projectId
            self.serviceAccountId = serviceAccountId
            self.attributeMatchers = attributeMatchers
            self.permissions = permissions
            self.enabled = enabled
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.description = description
        }
    }
}

extension OpenAI.PlatformFederationRule.Object {
    public var description: String { rawValue }
}

extension OpenAI.PlatformFederationRule.AttributeMatchers.AnyValue {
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

extension OpenAI.PlatformFederationRule.AttributeMatchers {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if true { return .any(try OpenAI.PlatformFederationRule.AttributeMatchers.AnyValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .any(let value): try OpenAI.PlatformFederationRule.AttributeMatchers.AnyValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.PlatformFederationRule.AttributeMatchers {
    public enum AnyValue: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case number(Double)
        case other(JSON)
    }
}

extension OpenAI.PlatformFederationRule.Permissions {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("restricted") { return .restrictedPermissions(try OpenAI.RestrictedPermissions.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("service_account_default") { return .defaultPermissions(try OpenAI.DefaultPermissions.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .defaultPermissions(let value): try OpenAI.DefaultPermissions.coder.json(value)
                case .restrictedPermissions(let value): try OpenAI.RestrictedPermissions.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.PlatformFederationRule {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationWorkloadIdentityFederationRule = "organization.workload_identity_federation_rule"
    }
}

extension OpenAI.PlatformFederationRule {
    public enum AttributeMatchers: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case any(OpenAI.PlatformFederationRule.AttributeMatchers.AnyValue)
        case other(JSON)
    }
}

extension OpenAI.PlatformFederationRule {
    public enum Permissions: Hashable, Sendable, JSON.Coded {
        indirect case defaultPermissions(OpenAI.DefaultPermissions)
        indirect case restrictedPermissions(OpenAI.RestrictedPermissions)
        case other(JSON)
    }
}
