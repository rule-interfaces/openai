public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerCallSafetyCheckParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var code: String?
        public var message: String?

        public init(id: String, code: String? = nil, message: String? = nil) {
            self.id = id
            self.code = code
            self.message = message
        }
    }
}
