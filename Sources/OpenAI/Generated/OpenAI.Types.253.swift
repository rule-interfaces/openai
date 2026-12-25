public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Program: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var code: String
        public var fingerprint: String

        public init(type: String, id: String, callId: String, code: String, fingerprint: String) {
            self.type = type
            self.id = id
            self.callId = callId
            self.code = code
            self.fingerprint = fingerprint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgramOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var result: String
        public var status: OpenAI.ProgramOutput.Status

        public init(type: String, id: String, callId: String, result: String, status: OpenAI.ProgramOutput.Status) {
            self.type = type
            self.id = id
            self.callId = callId
            self.result = result
            self.status = status
        }
    }
}

extension OpenAI.ProgramOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactionBody: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var encryptedContent: String
        public var createdBy: String?

        public init(type: String, id: String, encryptedContent: String, createdBy: String? = nil) {
            self.type = type
            self.id = id
            self.encryptedContent = encryptedContent
            self.createdBy = createdBy
        }
    }
}
