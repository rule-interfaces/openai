public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultPermissionsParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.DefaultPermissionsParam.TypeValue

        public init() {
            self.type = .serviceAccountDefault
        }

        private init(type: OpenAI.DefaultPermissionsParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.DefaultPermissionsParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DefaultPermissionsParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceAccountDefault = "service_account_default"
    }
}
