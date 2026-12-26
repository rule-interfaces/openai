public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolSearchOutputFunctionToolParam: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenAI.BetaToolSearchOutputFunctionToolParam.TypeValue
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?
        public var async: Bool?
        public var outputSchema: JSON?
        public var deferLoading: Bool?
        public var allowedCallers: [OpenAI.BetaToolSearchOutputFunctionToolParam.AllowedCallers]?

        public init(
            name: String,
            description: String? = nil,
            parameters: JSON? = nil,
            strict: Bool? = nil,
            async: Bool? = nil,
            outputSchema: JSON? = nil,
            deferLoading: Bool? = nil,
            allowedCallers: [OpenAI.BetaToolSearchOutputFunctionToolParam.AllowedCallers]? = nil
        ) {
            self.name = name
            self.description = description
            self.parameters = parameters
            self.strict = strict
            self.async = async
            self.outputSchema = outputSchema
            self.deferLoading = deferLoading
            self.allowedCallers = allowedCallers
            self.type = .function
        }

        private init(
            name: String,
            type: OpenAI.BetaToolSearchOutputFunctionToolParam.TypeValue,
            description: String?,
            parameters: JSON?,
            strict: Bool?,
            async: Bool?,
            outputSchema: JSON?,
            deferLoading: Bool?,
            allowedCallers: [OpenAI.BetaToolSearchOutputFunctionToolParam.AllowedCallers]?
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

extension OpenAI.BetaToolSearchOutputFunctionToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaToolSearchOutputFunctionToolParam.AllowedCallers {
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

extension OpenAI.BetaToolSearchOutputFunctionToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OpenAI.BetaToolSearchOutputFunctionToolParam {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}
