public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CustomToolCallOutput.TypeValue
        public var callId: String
        public var output: OpenAI.CustomToolCallOutput.Output
        public var id: String?
        public var caller: OpenAI.ToolCallCallerParam?

        public init(callId: String, output: OpenAI.CustomToolCallOutput.Output, id: String? = nil, caller: OpenAI.ToolCallCallerParam? = nil) {
            self.callId = callId
            self.output = output
            self.id = id
            self.caller = caller
            self.type = .customToolCallOutput
        }

        private init(type: OpenAI.CustomToolCallOutput.TypeValue, callId: String, output: OpenAI.CustomToolCallOutput.Output, id: String?, caller: OpenAI.ToolCallCallerParam?) {
            self.type = type
            self.callId = callId
            self.output = output
            self.id = id
            self.caller = caller
        }
    }
}

extension OpenAI.CustomToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CustomToolCallOutput.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.FunctionAndCustomToolCallOutput.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.FunctionAndCustomToolCallOutput.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CustomToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCallOutput = "custom_tool_call_output"
    }
}

extension OpenAI.CustomToolCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.FunctionAndCustomToolCallOutput])
        case other(JSON)
    }
}
