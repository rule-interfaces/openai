public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveContainerReferenceParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveContainerReferenceParam.TypeValue
        public var containerId: String

        public init(containerId: String) {
            self.containerId = containerId
            self.type = .containerReference
        }

        private init(type: OpenAI.LiveContainerReferenceParam.TypeValue, containerId: String) {
            self.type = type
            self.containerId = containerId
        }
    }
}

extension OpenAI.LiveContainerReferenceParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveContainerReferenceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerReference = "container_reference"
    }
}
