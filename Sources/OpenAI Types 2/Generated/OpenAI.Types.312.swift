public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionRequiredActionResourceFunctionCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionRequiredActionResourceFunctionCall.TypeValue
        public var turnId: String
        public var callId: String
        public var name: String
        public var arguments: JSON

        public init(turnId: String, callId: String, name: String, arguments: JSON) {
            self.turnId = turnId
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.type = .functionCall
        }

        private init(type: OpenAI.SessionRequiredActionResourceFunctionCall.TypeValue, turnId: String, callId: String, name: String, arguments: JSON) {
            self.type = type
            self.turnId = turnId
            self.callId = callId
            self.name = name
            self.arguments = arguments
        }
    }
}

extension OpenAI.SessionRequiredActionResourceFunctionCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionRequiredActionResourceFunctionCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}
