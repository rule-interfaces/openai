public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaContainerFileCitationParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaContainerFileCitationParam.TypeValue
        public var startIndex: Int64
        public var endIndex: Int64
        public var containerId: String
        public var fileId: String
        public var filename: String

        public init(startIndex: Int64, endIndex: Int64, containerId: String, fileId: String, filename: String) {
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.containerId = containerId
            self.fileId = fileId
            self.filename = filename
            self.type = .containerFileCitation
        }

        private init(type: OpenAI.BetaContainerFileCitationParam.TypeValue, startIndex: Int64, endIndex: Int64, containerId: String, fileId: String, filename: String) {
            self.type = type
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.containerId = containerId
            self.fileId = fileId
            self.filename = filename
        }
    }
}

extension OpenAI.BetaContainerFileCitationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaContainerFileCitationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerFileCitation = "container_file_citation"
    }
}
