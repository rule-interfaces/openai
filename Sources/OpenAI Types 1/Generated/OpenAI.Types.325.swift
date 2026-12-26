public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaLocalEnvironmentResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaLocalEnvironmentResource.TypeValue

        public init() {
            self.type = .local
        }

        private init(type: OpenAI.BetaLocalEnvironmentResource.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaLocalEnvironmentResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaLocalEnvironmentResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case local
    }
}
