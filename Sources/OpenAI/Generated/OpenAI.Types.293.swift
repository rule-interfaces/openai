import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var type: String?
        public var param: String?
        public var headers: [String: String]?
        public var misalignment: OpenAI.MisalignmentErrorDetailsResource?

        public init(code: String, message: String, type: String? = nil, param: String? = nil, headers: [String: String]? = nil, misalignment: OpenAI.MisalignmentErrorDetailsResource? = nil) {
            self.code = code
            self.message = message
            self.type = type
            self.param = param
            self.headers = headers
            self.misalignment = misalignment
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatkitWorkflow: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var tracing: OpenAI.ChatkitWorkflowTracing
        public var version: String?
        public var stateVariables: [String: OpenAI.ChatkitWorkflow.StateVariables]?

        public init(id: String, tracing: OpenAI.ChatkitWorkflowTracing, version: String? = nil, stateVariables: [String: OpenAI.ChatkitWorkflow.StateVariables]? = nil) {
            self.id = id
            self.tracing = tracing
            self.version = version
            self.stateVariables = stateVariables
        }
    }
}

extension OpenAI.ChatkitWorkflow {
    public enum StateVariables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case flag(Bool)
        indirect case number(Double)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber {
                        do throws(JSON.Error) { return .integer(try Int64.coder.parse(json: json)) } catch {}
                    }
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .integer(let value): try Int64.coder.json(value)
                    case .flag(let value): try Bool.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSessionRateLimits: Hashable, Sendable, JSON.Coded {
        @Named("max_requests_per_1_minute")
        public var maxRequestsPer1Minute: Int64

        public init(maxRequestsPer1Minute: Int64) {
            self.maxRequestsPer1Minute = maxRequestsPer1Minute
        }
    }
}
