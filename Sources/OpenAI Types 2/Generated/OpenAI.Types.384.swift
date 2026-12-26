public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEnvironmentErrorResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var code: String
        public var message: String

        public init(type: String, code: String, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}
