public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEndpointProviderResponse: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var endpointUrl: String
        public var signingSecretHint: String

        public init(type: String, endpointUrl: String, signingSecretHint: String) {
            self.type = type
            self.endpointUrl = endpointUrl
            self.signingSecretHint = signingSecretHint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolFilter: Hashable, Sendable, JSON.Coded {
        public var toolNames: [String]?
        public var readOnly: Bool?

        public init(toolNames: [String]? = nil, readOnly: Bool? = nil) {
            self.toolNames = toolNames
            self.readOnly = readOnly
        }
    }
}
