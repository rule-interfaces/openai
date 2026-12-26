public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionFunctionParamFunctionCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionFunctionParamFunctionCallOutput.TypeValue
        public var callId: String
        public var output: String

        public init(callId: String, output: String) {
            self.callId = callId
            self.output = output
            self.type = .functionCallOutput
        }

        private init(type: OpenAI.SessionFunctionParamFunctionCallOutput.TypeValue, callId: String, output: String) {
            self.type = type
            self.callId = callId
            self.output = output
        }
    }
}

extension OpenAI.SessionFunctionParamFunctionCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionFunctionParamFunctionCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}
