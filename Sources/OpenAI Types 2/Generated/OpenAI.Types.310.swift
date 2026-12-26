public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionFunctionParamFunctionCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionFunctionParamFunctionCall.TypeValue
        public var callId: String
        public var name: String
        public var arguments: String

        public init(callId: String, name: String, arguments: String) {
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.type = .functionCall
        }

        private init(type: OpenAI.SessionFunctionParamFunctionCall.TypeValue, callId: String, name: String, arguments: String) {
            self.type = type
            self.callId = callId
            self.name = name
            self.arguments = arguments
        }
    }
}

extension OpenAI.SessionFunctionParamFunctionCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionFunctionParamFunctionCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}
