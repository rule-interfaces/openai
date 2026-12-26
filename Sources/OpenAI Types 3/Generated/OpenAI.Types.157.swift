public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerToolCallOutputResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ComputerToolCallOutputResource.TypeValue
        public var id: String
        public var callId: String
        public var output: OpenAI.ComputerScreenshotImage
        public var status: OpenAI.ComputerToolCallOutputResource.Status
        public var acknowledgedSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam]?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            output: OpenAI.ComputerScreenshotImage,
            status: OpenAI.ComputerToolCallOutputResource.Status,
            acknowledgedSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam]? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.output = output
            self.status = status
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.createdBy = createdBy
            self.type = .computerCallOutput
        }

        private init(
            type: OpenAI.ComputerToolCallOutputResource.TypeValue,
            id: String,
            callId: String,
            output: OpenAI.ComputerScreenshotImage,
            status: OpenAI.ComputerToolCallOutputResource.Status,
            acknowledgedSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam]?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.output = output
            self.status = status
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.ComputerToolCallOutputResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerToolCallOutputResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "incomplete": .incomplete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenAI.ComputerToolCallOutputResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerCallOutput = "computer_call_output"
    }
}

extension OpenAI.ComputerToolCallOutputResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case incomplete
        case failed
        case other(String)
    }
}
