public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionsSettingsInputParam: Hashable, Sendable, JSON.Coded {
        public var questions: [OpenAI.LiveDecisionQuestion]
        public var model: String

        public init(questions: [OpenAI.LiveDecisionQuestion], model: String) {
            self.questions = questions
            self.model = model
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionQuestionsInputParam: Hashable, Sendable, JSON.Coded {
        public var questions: [OpenAI.LiveDecisionQuestion]

        public init(questions: [OpenAI.LiveDecisionQuestion]) {
            self.questions = questions
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInitialDeveloperMessageItemParam: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: [OpenAI.LiveInitialInputTextContentPartParam]
        public var id: String?
        public var type: String?
        public var status: OpenAI.LiveInitialDeveloperMessageItemParam.Status?

        public init(role: String, content: [OpenAI.LiveInitialInputTextContentPartParam], id: String? = nil, type: String? = nil, status: OpenAI.LiveInitialDeveloperMessageItemParam.Status? = nil) {
            self.role = role
            self.content = content
            self.id = id
            self.type = type
            self.status = status
        }
    }
}

extension OpenAI.LiveInitialDeveloperMessageItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case incomplete
        case completed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "incomplete": .incomplete
                case "completed": .completed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .incomplete: "incomplete"
            case .completed: "completed"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInitialUserMessageItemParam: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: [OpenAI.LiveInitialInputTextContentPartParam]
        public var id: String?
        public var type: String?
        public var status: OpenAI.LiveInitialUserMessageItemParam.Status?

        public init(role: String, content: [OpenAI.LiveInitialInputTextContentPartParam], id: String? = nil, type: String? = nil, status: OpenAI.LiveInitialUserMessageItemParam.Status? = nil) {
            self.role = role
            self.content = content
            self.id = id
            self.type = type
            self.status = status
        }
    }
}

extension OpenAI.LiveInitialUserMessageItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case incomplete
        case completed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "incomplete": .incomplete
                case "completed": .completed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .incomplete: "incomplete"
            case .completed: "completed"
            case .other(let value): value
            }
        }
    }
}
