public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveAllowedServerEventParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var responseEvent: String?

        public init(type: String, responseEvent: String? = nil) {
            self.type = type
            self.responseEvent = responseEvent
        }
    }
}
