public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictedPermissionsParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RestrictedPermissionsParam.TypeValue
        public var scopes: [String]

        public init(scopes: [String]) {
            self.scopes = scopes
            self.type = .restricted
        }

        private init(type: OpenAI.RestrictedPermissionsParam.TypeValue, scopes: [String]) {
            self.type = type
            self.scopes = scopes
        }
    }
}

extension OpenAI.RestrictedPermissionsParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RestrictedPermissionsParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restricted
    }
}
