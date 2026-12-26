public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageDeltaContentTextAnnotationsFilePathObject: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public let type: OpenAI.MessageDeltaContentTextAnnotationsFilePathObject.TypeValue
        public var text: String?
        public var filePath: OpenAI.MessageDeltaContentTextAnnotationsFilePathObject.FilePath?
        public var startIndex: Int64?
        public var endIndex: Int64?

        public init(index: Int64, text: String? = nil, filePath: OpenAI.MessageDeltaContentTextAnnotationsFilePathObject.FilePath? = nil, startIndex: Int64? = nil, endIndex: Int64? = nil) {
            self.index = index
            self.text = text
            self.filePath = filePath
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.type = .filePath
        }

        private init(
            index: Int64,
            type: OpenAI.MessageDeltaContentTextAnnotationsFilePathObject.TypeValue,
            text: String?,
            filePath: OpenAI.MessageDeltaContentTextAnnotationsFilePathObject.FilePath?,
            startIndex: Int64?,
            endIndex: Int64?
        ) {
            self.index = index
            self.type = type
            self.text = text
            self.filePath = filePath
            self.startIndex = startIndex
            self.endIndex = endIndex
        }
    }
}

extension OpenAI.MessageDeltaContentTextAnnotationsFilePathObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageDeltaContentTextAnnotationsFilePathObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filePath = "file_path"
    }
}

extension OpenAI.MessageDeltaContentTextAnnotationsFilePathObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePath: Hashable, Sendable, JSON.Coded {
        public var fileId: String?

        public init(fileId: String? = nil) {
            self.fileId = fileId
        }
    }
}
