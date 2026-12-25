public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedAutomationResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentFileListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.EnvironmentFileResource]
        public var hasMore: Bool
        public var next: String?

        public init(object: String, data: [OpenAI.EnvironmentFileResource], hasMore: Bool, next: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI {
    public enum HostedEnvironmentFileParam: Hashable, Sendable, JSON.Coded {
        indirect case hostedEnvironmentFileParamFileId(OpenAI.HostedEnvironmentFileParamFileId)
        indirect case hostedEnvironmentFileParamInline(OpenAI.HostedEnvironmentFileParamInline)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("file_id") { return .hostedEnvironmentFileParamFileId(try OpenAI.HostedEnvironmentFileParamFileId.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("inline") { return .hostedEnvironmentFileParamInline(try OpenAI.HostedEnvironmentFileParamInline.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .hostedEnvironmentFileParamFileId(let value): try OpenAI.HostedEnvironmentFileParamFileId.coder.json(value)
                    case .hostedEnvironmentFileParamInline(let value): try OpenAI.HostedEnvironmentFileParamInline.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentFileResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var environmentId: String
        public var path: String
        public var sizeBytes: Int64

        public init(object: String, environmentId: String, path: String, sizeBytes: Int64) {
            self.object = object
            self.environmentId = environmentId
            self.path = path
            self.sizeBytes = sizeBytes
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentTemplateListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.EnvironmentTemplateResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.EnvironmentTemplateResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}
