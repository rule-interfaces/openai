public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentFileListResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.EnvironmentFileListResource.Object
        public var data: [OpenAI.EnvironmentFileResource]
        public var hasMore: Bool
        public var next: String?

        public init(data: [OpenAI.EnvironmentFileResource], hasMore: Bool, next: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.next = next
            self.object = .page
        }

        private init(object: OpenAI.EnvironmentFileListResource.Object, data: [OpenAI.EnvironmentFileResource], hasMore: Bool, next: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI.EnvironmentFileListResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.EnvironmentFileListResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case page
    }
}
