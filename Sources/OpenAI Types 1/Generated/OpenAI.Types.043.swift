public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCertificateResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.DeleteCertificateResponse.Object
        public var id: String

        public init(id: String) {
            self.id = id
            self.object = .certificateDeleted
        }

        private init(object: OpenAI.DeleteCertificateResponse.Object, id: String) {
            self.object = object
            self.id = id
        }
    }
}

extension OpenAI.DeleteCertificateResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeleteCertificateResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case certificateDeleted = "certificate.deleted"
    }
}
