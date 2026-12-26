public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoveryVerificationParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.DiscoveryVerificationParam.TypeValue
        public var discoveryUrl: String?

        public init(discoveryUrl: String? = nil) {
            self.discoveryUrl = discoveryUrl
            self.type = .discovery
        }

        private init(type: OpenAI.DiscoveryVerificationParam.TypeValue, discoveryUrl: String?) {
            self.type = type
            self.discoveryUrl = discoveryUrl
        }
    }
}

extension OpenAI.DiscoveryVerificationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DiscoveryVerificationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case discovery
    }
}
