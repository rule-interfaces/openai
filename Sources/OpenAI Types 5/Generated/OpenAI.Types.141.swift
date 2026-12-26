public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchCallItemResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.WebSearchCallItemResource.TypeValue
        public var id: String
        public var turnId: String
        public var status: OpenAI.WebSearchCallItemResource.Status
        public var action: OpenAI.WebSearchActionResource?

        public init(id: String, turnId: String, status: OpenAI.WebSearchCallItemResource.Status, action: OpenAI.WebSearchActionResource? = nil) {
            self.id = id
            self.turnId = turnId
            self.status = status
            self.action = action
            self.type = .webSearchCall
        }

        private init(type: OpenAI.WebSearchCallItemResource.TypeValue, id: String, turnId: String, status: OpenAI.WebSearchCallItemResource.Status, action: OpenAI.WebSearchActionResource?) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.status = status
            self.action = action
        }
    }
}

extension OpenAI.WebSearchCallItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WebSearchCallItemResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.WebSearchCallItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchCall = "web_search_call"
    }
}

extension OpenAI.WebSearchCallItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
