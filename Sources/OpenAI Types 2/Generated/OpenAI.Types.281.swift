public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalEnvironmentResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LocalEnvironmentResource.TypeValue

        public init() {
            self.type = .local
        }

        private init(type: OpenAI.LocalEnvironmentResource.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LocalEnvironmentResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LocalEnvironmentResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case local
    }
}
