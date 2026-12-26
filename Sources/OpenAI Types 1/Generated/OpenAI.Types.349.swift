public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerFileCitationBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ContainerFileCitationBody.TypeValue
        public var containerId: String
        public var fileId: String
        public var startIndex: Int64
        public var endIndex: Int64
        public var filename: String

        public init(containerId: String, fileId: String, startIndex: Int64, endIndex: Int64, filename: String) {
            self.containerId = containerId
            self.fileId = fileId
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.filename = filename
            self.type = .containerFileCitation
        }

        private init(type: OpenAI.ContainerFileCitationBody.TypeValue, containerId: String, fileId: String, startIndex: Int64, endIndex: Int64, filename: String) {
            self.type = type
            self.containerId = containerId
            self.fileId = fileId
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.filename = filename
        }
    }
}

extension OpenAI.ContainerFileCitationBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ContainerFileCitationBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerFileCitation = "container_file_citation"
    }
}
