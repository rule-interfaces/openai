public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionTool: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var async: Bool?
        public var description: String?
        public var parameters: JSON?
        public var outputSchema: JSON?
        public var strict: Bool?
        public var deferLoading: Bool?
        public var allowedCallers: [OpenAI.BetaFunctionTool.AllowedCallers]?

        public init(
            type: String,
            name: String,
            async: Bool? = nil,
            description: String? = nil,
            parameters: JSON? = nil,
            outputSchema: JSON? = nil,
            strict: Bool? = nil,
            deferLoading: Bool? = nil,
            allowedCallers: [OpenAI.BetaFunctionTool.AllowedCallers]? = nil
        ) {
            self.type = type
            self.name = name
            self.async = async
            self.description = description
            self.parameters = parameters
            self.outputSchema = outputSchema
            self.strict = strict
            self.deferLoading = deferLoading
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.BetaFunctionTool {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case direct
        case programmatic
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "direct": .direct
                case "programmatic": .programmatic
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .direct: "direct"
            case .programmatic: "programmatic"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFileSearchTool: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var vectorStoreIds: [String]
        public var maxNumResults: Int64?
        public var rankingOptions: OpenAI.BetaRankingOptions?
        public var filters: OpenAI.BetaFilters?

        public init(type: String, vectorStoreIds: [String], maxNumResults: Int64? = nil, rankingOptions: OpenAI.BetaRankingOptions? = nil, filters: OpenAI.BetaFilters? = nil) {
            self.type = type
            self.vectorStoreIds = vectorStoreIds
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
            self.filters = filters
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerTool: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerUsePreviewTool: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var environment: OpenAI.BetaComputerUsePreviewTool.Environment
        public var displayWidth: Int64
        public var displayHeight: Int64

        public init(type: String, environment: OpenAI.BetaComputerUsePreviewTool.Environment, displayWidth: Int64, displayHeight: Int64) {
            self.type = type
            self.environment = environment
            self.displayWidth = displayWidth
            self.displayHeight = displayHeight
        }
    }
}

extension OpenAI.BetaComputerUsePreviewTool {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case windows
        case mac
        case linux
        case ubuntu
        case browser
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "windows": .windows
                case "mac": .mac
                case "linux": .linux
                case "ubuntu": .ubuntu
                case "browser": .browser
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .windows: "windows"
            case .mac: "mac"
            case .linux: "linux"
            case .ubuntu: "ubuntu"
            case .browser: "browser"
            case .other(let value): value
            }
        }
    }
}
