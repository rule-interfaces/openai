public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoveryVerification: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.DiscoveryVerification.TypeValue
        public var discoveryUrl: String?

        public init(discoveryUrl: String? = nil) {
            self.discoveryUrl = discoveryUrl
            self.type = .discovery
        }

        private init(type: OpenAI.DiscoveryVerification.TypeValue, discoveryUrl: String?) {
            self.type = type
            self.discoveryUrl = discoveryUrl
        }
    }
}

extension OpenAI.DiscoveryVerification.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DiscoveryVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case discovery
    }
}
