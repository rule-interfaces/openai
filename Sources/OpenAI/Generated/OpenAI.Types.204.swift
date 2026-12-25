public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactionTriggerItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String?

        public init(type: String, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReferenceParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String?

        public init(id: String, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgramItemParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var callId: String
        public var code: String
        public var fingerprint: String

        public init(id: String, type: String, callId: String, code: String, fingerprint: String) {
            self.id = id
            self.type = type
            self.callId = callId
            self.code = code
            self.fingerprint = fingerprint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgramOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var callId: String
        public var result: String
        public var status: OpenAI.ProgramOutputItemParam.Status

        public init(id: String, type: String, callId: String, result: String, status: OpenAI.ProgramOutputItemParam.Status) {
            self.id = id
            self.type = type
            self.callId = callId
            self.result = result
            self.status = status
        }
    }
}

extension OpenAI.ProgramOutputItemParam {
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
    public struct InputTextContentParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(type: String, text: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}
