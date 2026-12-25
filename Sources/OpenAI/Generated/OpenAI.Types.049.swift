public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var name: String
        public var createdAt: Int64
        public var status: String
        public var lastActiveAt: Int64?
        public var expiresAfter: OpenAI.ContainerResource.ExpiresAfter?
        public var memoryLimit: OpenAI.ContainerResource.MemoryLimit?
        public var networkPolicy: OpenAI.ContainerResource.NetworkPolicy?

        public init(
            id: String,
            object: String,
            name: String,
            createdAt: Int64,
            status: String,
            lastActiveAt: Int64? = nil,
            expiresAfter: OpenAI.ContainerResource.ExpiresAfter? = nil,
            memoryLimit: OpenAI.ContainerResource.MemoryLimit? = nil,
            networkPolicy: OpenAI.ContainerResource.NetworkPolicy? = nil
        ) {
            self.id = id
            self.object = object
            self.name = name
            self.createdAt = createdAt
            self.status = status
            self.lastActiveAt = lastActiveAt
            self.expiresAfter = expiresAfter
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
        }
    }
}

extension OpenAI.ContainerResource.NetworkPolicy {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case allowlist
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "allowlist": .allowlist
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .allowlist: "allowlist"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ContainerResource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAfter: Hashable, Sendable, JSON.Coded {
        public var anchor: String?
        public var minutes: Int64?

        public init(anchor: String? = nil, minutes: Int64? = nil) {
            self.anchor = anchor
            self.minutes = minutes
        }
    }
}

extension OpenAI.ContainerResource {
    public enum MemoryLimit: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case _1G
        case _4G
        case _16G
        case _64G
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "1g": ._1G
                case "4g": ._4G
                case "16g": ._16G
                case "64g": ._64G
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case ._1G: "1g"
            case ._4G: "4g"
            case ._16G: "16g"
            case ._64G: "64g"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ContainerResource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkPolicy: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.ContainerResource.NetworkPolicy.TypeValue
        public var allowedDomains: [String]?

        public init(type: OpenAI.ContainerResource.NetworkPolicy.TypeValue, allowedDomains: [String]? = nil) {
            self.type = type
            self.allowedDomains = allowedDomains
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ConversationItem]
        public var hasMore: Bool
        public var firstId: String
        public var lastId: String

        public init(object: String, data: [OpenAI.ConversationItem], hasMore: Bool, firstId: String, lastId: String) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}
