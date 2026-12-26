public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFileCitationParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFileCitationParam.TypeValue
        public var index: Int64
        public var fileId: String
        public var filename: String

        public init(index: Int64, fileId: String, filename: String) {
            self.index = index
            self.fileId = fileId
            self.filename = filename
            self.type = .fileCitation
        }

        private init(type: OpenAI.BetaFileCitationParam.TypeValue, index: Int64, fileId: String, filename: String) {
            self.type = type
            self.index = index
            self.fileId = fileId
            self.filename = filename
        }
    }
}

extension OpenAI.BetaFileCitationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFileCitationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileCitation = "file_citation"
    }
}
