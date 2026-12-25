public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalResponsesSource: Hashable, Sendable, JSON.Coded {
        public var type: String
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
            type: String,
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

extension OpenAI.EvalResponsesSource {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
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
        public var rawValue: String {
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
}

extension OpenAI {
    public enum CreateEvalItem: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.CreateEvalItem.Object)
        indirect case evalItem(OpenAI.EvalItem)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && OpenAI.has(json, ["role", "content"]) {
                        do throws(JSON.Error) { return .object(try OpenAI.CreateEvalItem.Object.coder.parse(json: json)) } catch {}
                    }
                    if json.isObject && OpenAI.has(json, ["role", "content"]) { return .evalItem(try OpenAI.EvalItem.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try OpenAI.CreateEvalItem.Object.coder.json(value)
                    case .evalItem(let value): try OpenAI.EvalItem.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.CreateEvalItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: String

        public init(role: String, content: String) {
            self.role = role
            self.content = content
        }
    }
}
