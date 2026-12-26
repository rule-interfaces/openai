public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyCreationAllowanceInputParam: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool

        public init(allowed: Bool) {
            self.allowed = allowed
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultPermissions: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.DefaultPermissions.TypeValue

        public init() {
            self.type = .serviceAccountDefault
        }

        private init(type: OpenAI.DefaultPermissions.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.DefaultPermissions.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DefaultPermissions {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceAccountDefault = "service_account_default"
    }
}
