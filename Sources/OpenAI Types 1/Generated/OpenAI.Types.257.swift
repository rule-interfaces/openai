public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerReferenceResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ContainerReferenceResource.TypeValue
        public var containerId: String

        public init(containerId: String) {
            self.containerId = containerId
            self.type = .containerReference
        }

        private init(type: OpenAI.ContainerReferenceResource.TypeValue, containerId: String) {
            self.type = type
            self.containerId = containerId
        }
    }
}

extension OpenAI.ContainerReferenceResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ContainerReferenceResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerReference = "container_reference"
    }
}
