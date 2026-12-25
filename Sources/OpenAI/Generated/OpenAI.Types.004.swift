public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaImageOptionsParam: Hashable, Sendable, JSON.Coded {
        public var contextCompression: OpenAI.BetaImageOptionsParam.ContextCompression?

        public init(contextCompression: OpenAI.BetaImageOptionsParam.ContextCompression? = nil) {
            self.contextCompression = contextCompression
        }
    }
}

extension OpenAI.BetaImageOptionsParam {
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
    public struct BetaPromptCacheOptionsParam: Hashable, Sendable, JSON.Coded {
        public var ttl: String?
        public var mode: OpenAI.BetaPromptCacheOptionsParam.Mode?

        public init(ttl: String? = nil, mode: OpenAI.BetaPromptCacheOptionsParam.Mode? = nil) {
            self.ttl = ttl
            self.mode = mode
        }
    }
}

extension OpenAI.BetaPromptCacheOptionsParam {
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
    public struct BetaCompactResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var output: [OpenAI.BetaItemField]
        public var createdAt: Int64
        public var usage: OpenAI.BetaResponseUsage
        public var image: OpenAI.BetaResolvedImageOptions?
        public var safetyIdentifier: String?
        public var serviceTier: String?

        public init(
            id: String,
            object: String,
            output: [OpenAI.BetaItemField],
            createdAt: Int64,
            usage: OpenAI.BetaResponseUsage,
            image: OpenAI.BetaResolvedImageOptions? = nil,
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
    public enum ModelIdsCompaction: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.ModelIdsResponses)
        indirect case text(String)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true { return .any(try OpenAI.ModelIdsResponses.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try OpenAI.ModelIdsResponses.coder.json(value)
                    case .text(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
