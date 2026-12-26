public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFunctionTool.TypeValue
        public var name: String
        public var async: Bool?
        public var description: String?
        public var parameters: JSON?
        public var outputSchema: JSON?
        public var strict: Bool?
        public var deferLoading: Bool?
        public var allowedCallers: [OpenAI.BetaFunctionTool.AllowedCallers]?

        public init(
            name: String,
            async: Bool? = nil,
            description: String? = nil,
            parameters: JSON? = nil,
            outputSchema: JSON? = nil,
            strict: Bool? = nil,
            deferLoading: Bool? = nil,
            allowedCallers: [OpenAI.BetaFunctionTool.AllowedCallers]? = nil
        ) {
            self.name = name
            self.async = async
            self.description = description
            self.parameters = parameters
            self.outputSchema = outputSchema
            self.strict = strict
            self.deferLoading = deferLoading
            self.allowedCallers = allowedCallers
            self.type = .function
        }

        private init(
            type: OpenAI.BetaFunctionTool.TypeValue,
            name: String,
            async: Bool?,
            description: String?,
            parameters: JSON?,
            outputSchema: JSON?,
            strict: Bool?,
            deferLoading: Bool?,
            allowedCallers: [OpenAI.BetaFunctionTool.AllowedCallers]?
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

extension OpenAI.BetaFunctionTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionTool.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "programmatic": .programmatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .programmatic: "programmatic"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaFunctionTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OpenAI.BetaFunctionTool {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}
