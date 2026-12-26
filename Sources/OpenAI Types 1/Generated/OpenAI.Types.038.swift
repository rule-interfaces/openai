public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageRefParam: Hashable, Sendable, JSON.Coded {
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
    public struct DeleteModelResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool
        public var object: String

        public init(id: String, deleted: Bool, object: String) {
            self.id = id
            self.deleted = deleted
            self.object = object
        }
    }
}
