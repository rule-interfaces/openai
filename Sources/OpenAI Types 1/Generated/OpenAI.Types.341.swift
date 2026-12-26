public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFileCitationBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFileCitationBody.TypeValue
        public var fileId: String
        public var index: Int64
        public var filename: String

        public init(fileId: String, index: Int64, filename: String) {
            self.fileId = fileId
            self.index = index
            self.filename = filename
            self.type = .fileCitation
        }

        private init(type: OpenAI.BetaFileCitationBody.TypeValue, fileId: String, index: Int64, filename: String) {
            self.type = type
            self.fileId = fileId
            self.index = index
            self.filename = filename
        }
    }
}

extension OpenAI.BetaFileCitationBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFileCitationBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileCitation = "file_citation"
    }
}
