public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageRefParam2: Hashable, Sendable, JSON.Coded {
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fileId: String?

        public init(imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, fileId: String? = nil) {
            self.imageUrl = imageUrl
            self.fileId = fileId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedVideoResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.DeletedVideoResource.Object
        public var deleted: Bool
        public var id: String

        public init(deleted: Bool, id: String) {
            self.deleted = deleted
            self.id = id
            self.object = .videoDeleted
        }

        private init(object: OpenAI.DeletedVideoResource.Object, deleted: Bool, id: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
        }
    }
}

extension OpenAI.DeletedVideoResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedVideoResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoDeleted = "video.deleted"
    }
}
