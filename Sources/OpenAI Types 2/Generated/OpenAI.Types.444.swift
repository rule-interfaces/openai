public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpOauthTokenEndpointAuthResourceNone: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.McpOauthTokenEndpointAuthResourceNone.TypeValue

        public init() {
            self.type = .none
        }

        private init(type: OpenAI.McpOauthTokenEndpointAuthResourceNone.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.McpOauthTokenEndpointAuthResourceNone.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.McpOauthTokenEndpointAuthResourceNone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}
