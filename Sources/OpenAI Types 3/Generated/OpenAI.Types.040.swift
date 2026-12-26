public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCertificatesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.OrganizationCertificate]
        public var hasMore: Bool
        public let object: OpenAI.ListCertificatesResponse.Object
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenAI.OrganizationCertificate], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.object = .list
        }

        private init(data: [OpenAI.OrganizationCertificate], hasMore: Bool, object: OpenAI.ListCertificatesResponse.Object, firstId: String?, lastId: String?) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI.ListCertificatesResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.ListCertificatesResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
