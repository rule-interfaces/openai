public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaContainerReferenceResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaContainerReferenceResource.TypeValue
        public var containerId: String

        public init(containerId: String) {
            self.containerId = containerId
            self.type = .containerReference
        }

        private init(type: OpenAI.BetaContainerReferenceResource.TypeValue, containerId: String) {
            self.type = type
            self.containerId = containerId
        }
    }
}

extension OpenAI.BetaContainerReferenceResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaContainerReferenceResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerReference = "container_reference"
    }
}
