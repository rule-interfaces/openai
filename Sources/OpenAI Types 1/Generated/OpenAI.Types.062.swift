public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEndpointProviderParams: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CustomEndpointProviderParams.TypeValue
        public var endpointUrl: String
        public var geography: String?

        public init(endpointUrl: String, geography: String? = nil) {
            self.endpointUrl = endpointUrl
            self.geography = geography
            self.type = .customEndpoint
        }

        private init(type: OpenAI.CustomEndpointProviderParams.TypeValue, endpointUrl: String, geography: String?) {
            self.type = type
            self.endpointUrl = endpointUrl
            self.geography = geography
        }
    }
}

extension OpenAI.CustomEndpointProviderParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CustomEndpointProviderParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customEndpoint = "custom_endpoint"
    }
}
