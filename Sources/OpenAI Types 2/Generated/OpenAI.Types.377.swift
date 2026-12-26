public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageDeltaContentImageFileObject: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public let type: OpenAI.MessageDeltaContentImageFileObject.TypeValue
        public var imageFile: OpenAI.MessageDeltaContentImageFileObject.ImageFile?

        public init(index: Int64, imageFile: OpenAI.MessageDeltaContentImageFileObject.ImageFile? = nil) {
            self.index = index
            self.imageFile = imageFile
            self.type = .imageFile
        }

        private init(index: Int64, type: OpenAI.MessageDeltaContentImageFileObject.TypeValue, imageFile: OpenAI.MessageDeltaContentImageFileObject.ImageFile?) {
            self.index = index
            self.type = type
            self.imageFile = imageFile
        }
    }
}

extension OpenAI.MessageDeltaContentImageFileObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageDeltaContentImageFileObject.ImageFile.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension OpenAI.MessageDeltaContentImageFileObject.ImageFile {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case other(String)
    }
}

extension OpenAI.MessageDeltaContentImageFileObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageFile = "image_file"
    }
}

extension OpenAI.MessageDeltaContentImageFileObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageFile: Hashable, Sendable, JSON.Coded {
        public var fileId: String?
        public var detail: OpenAI.MessageDeltaContentImageFileObject.ImageFile.Detail?

        public init(fileId: String? = nil, detail: OpenAI.MessageDeltaContentImageFileObject.ImageFile.Detail? = nil) {
            self.fileId = fileId
            self.detail = detail
        }
    }
}
