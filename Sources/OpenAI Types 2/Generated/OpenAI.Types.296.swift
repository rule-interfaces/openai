public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentTextAnnotationsFilePathObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MessageContentTextAnnotationsFilePathObject.TypeValue
        public var text: String
        public var filePath: OpenAI.MessageContentTextAnnotationsFilePathObject.FilePath
        public var startIndex: Int64
        public var endIndex: Int64

        public init(text: String, filePath: OpenAI.MessageContentTextAnnotationsFilePathObject.FilePath, startIndex: Int64, endIndex: Int64) {
            self.text = text
            self.filePath = filePath
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.type = .filePath
        }

        private init(
            type: OpenAI.MessageContentTextAnnotationsFilePathObject.TypeValue,
            text: String,
            filePath: OpenAI.MessageContentTextAnnotationsFilePathObject.FilePath,
            startIndex: Int64,
            endIndex: Int64
        ) {
            self.type = type
            self.text = text
            self.filePath = filePath
            self.startIndex = startIndex
            self.endIndex = endIndex
        }
    }
}

extension OpenAI.MessageContentTextAnnotationsFilePathObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageContentTextAnnotationsFilePathObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filePath = "file_path"
    }
}

extension OpenAI.MessageContentTextAnnotationsFilePathObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePath: Hashable, Sendable, JSON.Coded {
        public var fileId: String

        public init(fileId: String) {
            self.fileId = fileId
        }
    }
}
