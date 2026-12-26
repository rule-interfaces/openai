public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedEnvironmentFileResourceInline: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.HostedEnvironmentFileResourceInline.TypeValue
        public var id: String
        public var path: String
        public var sizeBytes: Int64

        public init(id: String, path: String, sizeBytes: Int64) {
            self.id = id
            self.path = path
            self.sizeBytes = sizeBytes
            self.type = .inline
        }

        private init(type: OpenAI.HostedEnvironmentFileResourceInline.TypeValue, id: String, path: String, sizeBytes: Int64) {
            self.type = type
            self.id = id
            self.path = path
            self.sizeBytes = sizeBytes
        }
    }
}

extension OpenAI.HostedEnvironmentFileResourceInline.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.HostedEnvironmentFileResourceInline {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline
    }
}
