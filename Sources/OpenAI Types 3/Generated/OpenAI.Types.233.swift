public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseCallItemResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ComputerUseCallItemResource.TypeValue
        public var id: String
        public var turnId: String
        public var status: OpenAI.ComputerUseCallItemResource.Status
        public var title: String?
        public var output: OpenAI.ComputerScreenshotResource?

        public init(id: String, turnId: String, status: OpenAI.ComputerUseCallItemResource.Status, title: String? = nil, output: OpenAI.ComputerScreenshotResource? = nil) {
            self.id = id
            self.turnId = turnId
            self.status = status
            self.title = title
            self.output = output
            self.type = .computerUseCall
        }

        private init(
            type: OpenAI.ComputerUseCallItemResource.TypeValue,
            id: String,
            turnId: String,
            status: OpenAI.ComputerUseCallItemResource.Status,
            title: String?,
            output: OpenAI.ComputerScreenshotResource?
        ) {
            self.type = type
            self.id = id
            self.turnId = turnId
            self.status = status
            self.title = title
            self.output = output
        }
    }
}

extension OpenAI.ComputerUseCallItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerUseCallItemResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .failed: "failed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.ComputerUseCallItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerUseCall = "computer_use_call"
    }
}

extension OpenAI.ComputerUseCallItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case incomplete
        case other(String)
    }
}
