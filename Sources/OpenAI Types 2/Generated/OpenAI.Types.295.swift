public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentTextAnnotationsFileCitationObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MessageContentTextAnnotationsFileCitationObject.TypeValue
        public var text: String
        public var fileCitation: OpenAI.MessageContentTextAnnotationsFileCitationObject.FileCitation
        public var startIndex: Int64
        public var endIndex: Int64

        public init(text: String, fileCitation: OpenAI.MessageContentTextAnnotationsFileCitationObject.FileCitation, startIndex: Int64, endIndex: Int64) {
            self.text = text
            self.fileCitation = fileCitation
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.type = .fileCitation
        }

        private init(
            type: OpenAI.MessageContentTextAnnotationsFileCitationObject.TypeValue,
            text: String,
            fileCitation: OpenAI.MessageContentTextAnnotationsFileCitationObject.FileCitation,
            startIndex: Int64,
            endIndex: Int64
        ) {
            self.type = type
            self.text = text
            self.fileCitation = fileCitation
            self.startIndex = startIndex
            self.endIndex = endIndex
        }
    }
}

extension OpenAI.MessageContentTextAnnotationsFileCitationObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageContentTextAnnotationsFileCitationObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileCitation = "file_citation"
    }
}

extension OpenAI.MessageContentTextAnnotationsFileCitationObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileCitation: Hashable, Sendable, JSON.Coded {
        public var fileId: String

        public init(fileId: String) {
            self.fileId = fileId
        }
    }
}
