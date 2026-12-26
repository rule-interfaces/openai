public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEndpointProviderResponse: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CustomEndpointProviderResponse.TypeValue
        public var endpointUrl: String
        public var signingSecretHint: String

        public init(endpointUrl: String, signingSecretHint: String) {
            self.endpointUrl = endpointUrl
            self.signingSecretHint = signingSecretHint
            self.type = .customEndpoint
        }

        private init(type: OpenAI.CustomEndpointProviderResponse.TypeValue, endpointUrl: String, signingSecretHint: String) {
            self.type = type
            self.endpointUrl = endpointUrl
            self.signingSecretHint = signingSecretHint
        }
    }
}

extension OpenAI.CustomEndpointProviderResponse.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CustomEndpointProviderResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customEndpoint = "custom_endpoint"
    }
}
