public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageOptionsParam: Hashable, Sendable, JSON.Coded {
        public var contextCompression: OpenAI.ImageOptionsParam.ContextCompression?

        public init(contextCompression: OpenAI.ImageOptionsParam.ContextCompression? = nil) {
            self.contextCompression = contextCompression
        }
    }
}

extension OpenAI.ImageOptionsParam {
    public enum ContextCompression: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheOptionsParam: Hashable, Sendable, JSON.Coded {
        public var ttl: String?
        public var mode: OpenAI.PromptCacheOptionsParam.Mode?

        public init(ttl: String? = nil, mode: OpenAI.PromptCacheOptionsParam.Mode? = nil) {
            self.ttl = ttl
            self.mode = mode
        }
    }
}

extension OpenAI.PromptCacheOptionsParam {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case implicit
        case explicit
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "implicit": .implicit
                case "explicit": .explicit
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .implicit: "implicit"
            case .explicit: "explicit"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var output: [OpenAI.ItemField]
        public var createdAt: Int64
        public var usage: OpenAI.ResponseUsage
        public var image: OpenAI.ResolvedImageOptions?
        public var safetyIdentifier: String?
        public var serviceTier: String?

        public init(
            id: String,
            object: String,
            output: [OpenAI.ItemField],
            createdAt: Int64,
            usage: OpenAI.ResponseUsage,
            image: OpenAI.ResolvedImageOptions? = nil,
            safetyIdentifier: String? = nil,
            serviceTier: String? = nil
        ) {
            self.id = id
            self.object = object
            self.output = output
            self.createdAt = createdAt
            self.usage = usage
            self.image = image
            self.safetyIdentifier = safetyIdentifier
            self.serviceTier = serviceTier
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseItemList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.BetaItemResource]
        public var hasMore: Bool
        public var firstId: String
        public var lastId: String

        public init(object: String, data: [OpenAI.BetaItemResource], hasMore: Bool, firstId: String, lastId: String) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}
