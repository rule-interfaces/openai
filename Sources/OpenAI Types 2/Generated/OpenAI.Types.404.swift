public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageDeltaContentTextAnnotationsFileCitationObject: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public let type: OpenAI.MessageDeltaContentTextAnnotationsFileCitationObject.TypeValue
        public var text: String?
        public var fileCitation: OpenAI.MessageDeltaContentTextAnnotationsFileCitationObject.FileCitation?
        public var startIndex: Int64?
        public var endIndex: Int64?

        public init(
            index: Int64,
            text: String? = nil,
            fileCitation: OpenAI.MessageDeltaContentTextAnnotationsFileCitationObject.FileCitation? = nil,
            startIndex: Int64? = nil,
            endIndex: Int64? = nil
        ) {
            self.index = index
            self.text = text
            self.fileCitation = fileCitation
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.type = .fileCitation
        }

        private init(
            index: Int64,
            type: OpenAI.MessageDeltaContentTextAnnotationsFileCitationObject.TypeValue,
            text: String?,
            fileCitation: OpenAI.MessageDeltaContentTextAnnotationsFileCitationObject.FileCitation?,
            startIndex: Int64?,
            endIndex: Int64?
        ) {
            self.index = index
            self.type = type
            self.text = text
            self.fileCitation = fileCitation
            self.startIndex = startIndex
            self.endIndex = endIndex
        }
    }
}

extension OpenAI.MessageDeltaContentTextAnnotationsFileCitationObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageDeltaContentTextAnnotationsFileCitationObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileCitation = "file_citation"
    }
}

extension OpenAI.MessageDeltaContentTextAnnotationsFileCitationObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileCitation: Hashable, Sendable, JSON.Coded {
        public var fileId: String?
        public var quote: String?

        public init(fileId: String? = nil, quote: String? = nil) {
            self.fileId = fileId
            self.quote = quote
        }
    }
}
