public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionErrorResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var message: String
        public var code: String?
        public var param: String?

        public init(type: String, message: String, code: String? = nil, param: String? = nil) {
            self.type = type
            self.message = message
            self.code = code
            self.param = param
        }
    }
}
