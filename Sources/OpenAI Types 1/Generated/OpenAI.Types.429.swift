public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMcpOauthTokenEndpointAuthParamNone: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateMcpOauthTokenEndpointAuthParamNone.TypeValue

        public init() {
            self.type = .none
        }

        private init(type: OpenAI.CreateMcpOauthTokenEndpointAuthParamNone.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.CreateMcpOauthTokenEndpointAuthParamNone.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateMcpOauthTokenEndpointAuthParamNone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}
