public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalResponsesSource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EvalResponsesSource.TypeValue
        public var metadata: JSON?
        public var model: String?
        public var instructionsSearch: String?
        public var createdAfter: Int64?
        public var createdBefore: Int64?
        public var reasoningEffort: OpenAI.EvalResponsesSource.ReasoningEffort?
        public var temperature: Double?
        public var topP: Double?
        public var users: [String]?
        public var tools: [String]?

        public init(
            metadata: JSON? = nil,
            model: String? = nil,
            instructionsSearch: String? = nil,
            createdAfter: Int64? = nil,
            createdBefore: Int64? = nil,
            reasoningEffort: OpenAI.EvalResponsesSource.ReasoningEffort? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            users: [String]? = nil,
            tools: [String]? = nil
        ) {
            self.metadata = metadata
            self.model = model
            self.instructionsSearch = instructionsSearch
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.reasoningEffort = reasoningEffort
            self.temperature = temperature
            self.topP = topP
            self.users = users
            self.tools = tools
            self.type = .responses
        }

        private init(
            type: OpenAI.EvalResponsesSource.TypeValue,
            metadata: JSON?,
            model: String?,
            instructionsSearch: String?,
            createdAfter: Int64?,
            createdBefore: Int64?,
            reasoningEffort: OpenAI.EvalResponsesSource.ReasoningEffort?,
            temperature: Double?,
            topP: Double?,
            users: [String]?,
            tools: [String]?
        ) {
            self.type = type
            self.metadata = metadata
            self.model = model
            self.instructionsSearch = instructionsSearch
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.reasoningEffort = reasoningEffort
            self.temperature = temperature
            self.topP = topP
            self.users = users
            self.tools = tools
        }
    }
}

extension OpenAI.EvalResponsesSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EvalResponsesSource.ReasoningEffort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "minimal": .minimal
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .minimal: "minimal"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension OpenAI.EvalResponsesSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responses
    }
}

extension OpenAI.EvalResponsesSource {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}
