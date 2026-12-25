public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaReturnedInputAudioFormat: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var sampleRate: Int64?

        public init(type: String, sampleRate: Int64? = nil) {
            self.type = type
            self.sampleRate = sampleRate
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoordParam: Hashable, Sendable, JSON.Coded {
        public var x: Int64
        public var y: Int64

        public init(x: Int64, y: Int64) {
            self.x = x
            self.y = y
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchOutputFunctionToolParam: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?
        public var async: Bool?
        public var outputSchema: JSON?
        public var deferLoading: Bool?
        public var allowedCallers: [OpenAI.ToolSearchOutputFunctionToolParam.AllowedCallers]?

        public init(
            name: String,
            type: String,
            description: String? = nil,
            parameters: JSON? = nil,
            strict: Bool? = nil,
            async: Bool? = nil,
            outputSchema: JSON? = nil,
            deferLoading: Bool? = nil,
            allowedCallers: [OpenAI.ToolSearchOutputFunctionToolParam.AllowedCallers]? = nil
        ) {
            self.name = name
            self.type = type
            self.description = description
            self.parameters = parameters
            self.strict = strict
            self.async = async
            self.outputSchema = outputSchema
            self.deferLoading = deferLoading
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.ToolSearchOutputFunctionToolParam {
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
