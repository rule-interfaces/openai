public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseErrorEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseErrorEvent.TypeValue
        public var message: String
        public var sequenceNumber: Int64
        public var code: String?
        public var param: String?

        public init(message: String, sequenceNumber: Int64, code: String? = nil, param: String? = nil) {
            self.message = message
            self.sequenceNumber = sequenceNumber
            self.code = code
            self.param = param
            self.type = .error
        }

        private init(type: OpenAI.ResponseErrorEvent.TypeValue, message: String, sequenceNumber: Int64, code: String?, param: String?) {
            self.type = type
            self.message = message
            self.sequenceNumber = sequenceNumber
            self.code = code
            self.param = param
        }
    }
}

extension OpenAI.ResponseErrorEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseErrorEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
