public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentImageFileObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MessageContentImageFileObject.TypeValue
        public var imageFile: OpenAI.MessageContentImageFileObject.ImageFile

        public init(imageFile: OpenAI.MessageContentImageFileObject.ImageFile) {
            self.imageFile = imageFile
            self.type = .imageFile
        }

        private init(type: OpenAI.MessageContentImageFileObject.TypeValue, imageFile: OpenAI.MessageContentImageFileObject.ImageFile) {
            self.type = type
            self.imageFile = imageFile
        }
    }
}

extension OpenAI.MessageContentImageFileObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageContentImageFileObject.ImageFile.Detail {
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

extension OpenAI.MessageContentImageFileObject.ImageFile {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case other(String)
    }
}

extension OpenAI.MessageContentImageFileObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageFile = "image_file"
    }
}

extension OpenAI.MessageContentImageFileObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageFile: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var detail: OpenAI.MessageContentImageFileObject.ImageFile.Detail?

        public init(fileId: String, detail: OpenAI.MessageContentImageFileObject.ImageFile.Detail? = nil) {
            self.fileId = fileId
            self.detail = detail
        }
    }
}
