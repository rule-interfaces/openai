public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: String?
        public var stateVariables: [String: OpenAI.WorkflowParam.StateVariables]?
        public var tracing: OpenAI.WorkflowTracingParam?

        public init(id: String, version: String? = nil, stateVariables: [String: OpenAI.WorkflowParam.StateVariables]? = nil, tracing: OpenAI.WorkflowTracingParam? = nil) {
            self.id = id
            self.version = version
            self.stateVariables = stateVariables
            self.tracing = tracing
        }
    }
}

extension OpenAI.WorkflowParam.StateVariables {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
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

extension OpenAI.WorkflowParam {
    public enum StateVariables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case flag(Bool)
        indirect case number(Double)
        case other(JSON)
    }
}
