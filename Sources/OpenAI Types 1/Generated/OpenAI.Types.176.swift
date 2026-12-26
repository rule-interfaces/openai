public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedCustomEndpointProviderResponse: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreatedCustomEndpointProviderResponse.TypeValue
        public var endpointUrl: String
        public var signingSecretHint: String
        public var signingSecret: String

        public init(endpointUrl: String, signingSecretHint: String, signingSecret: String) {
            self.endpointUrl = endpointUrl
            self.signingSecretHint = signingSecretHint
            self.signingSecret = signingSecret
            self.type = .customEndpoint
        }

        private init(type: OpenAI.CreatedCustomEndpointProviderResponse.TypeValue, endpointUrl: String, signingSecretHint: String, signingSecret: String) {
            self.type = type
            self.endpointUrl = endpointUrl
            self.signingSecretHint = signingSecretHint
            self.signingSecret = signingSecret
        }
    }
}

extension OpenAI.CreatedCustomEndpointProviderResponse.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreatedCustomEndpointProviderResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customEndpoint = "custom_endpoint"
    }
}
