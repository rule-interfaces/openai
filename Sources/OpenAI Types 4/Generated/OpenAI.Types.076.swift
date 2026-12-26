public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorDetail: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var type: String
        public var code: String?
        public var param: String?
        public var misalignment: OpenAI.MisalignmentErrorDetailsResource?

        public init(message: String, type: String, code: String? = nil, param: String? = nil, misalignment: OpenAI.MisalignmentErrorDetailsResource? = nil) {
            self.message = message
            self.type = type
            self.code = code
            self.param = param
            self.misalignment = misalignment
        }
    }
}
