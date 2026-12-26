public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskGroupTask: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.TaskGroupTask.TypeValue
        public var heading: String?
        public var summary: String?

        public init(type: OpenAI.TaskGroupTask.TypeValue, heading: String? = nil, summary: String? = nil) {
            self.type = type
            self.heading = heading
            self.summary = summary
        }
    }
}

extension OpenAI.TaskGroupTask.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "thought": .thought
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .thought: "thought"
        case .other(let value): value
        }
    }
}

extension OpenAI.TaskGroupTask {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case thought
        case other(String)
    }
}
