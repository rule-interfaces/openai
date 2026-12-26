public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachment: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.Attachment.TypeValue
        public var id: String
        public var name: String
        public var mimeType: String
        public var previewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(type: OpenAI.Attachment.TypeValue, id: String, name: String, mimeType: String, previewUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.type = type
            self.id = id
            self.name = name
            self.mimeType = mimeType
            self.previewUrl = previewUrl
        }
    }
}

extension OpenAI.Attachment.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image": .image
            case "file": .file
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .image: "image"
        case .file: "file"
        case .other(let value): value
        }
    }
}

extension OpenAI.Attachment {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case image
        case file
        case other(String)
    }
}
