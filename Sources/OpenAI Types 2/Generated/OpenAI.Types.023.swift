public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Model: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var created: Int64
        public let object: OpenAI.Model.Object
        public var ownedBy: String
        public var shutdownDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(id: String, created: Int64, ownedBy: String, shutdownDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.id = id
            self.created = created
            self.ownedBy = ownedBy
            self.shutdownDate = shutdownDate
            self.object = .model
        }

        private init(id: String, created: Int64, object: OpenAI.Model.Object, ownedBy: String, shutdownDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?) {
            self.id = id
            self.created = created
            self.object = object
            self.ownedBy = ownedBy
            self.shutdownDate = shutdownDate
        }
    }
}

extension OpenAI.Model.Object {
    public var description: String { rawValue }
}

extension OpenAI.Model {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case model
    }
}
