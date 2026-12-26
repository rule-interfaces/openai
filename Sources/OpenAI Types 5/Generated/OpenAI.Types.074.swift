public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var type: String?
        public var param: String?
        public var headers: [String: String]?
        public var misalignment: OpenAI.MisalignmentErrorDetailsResource?

        public init(code: String, message: String, type: String? = nil, param: String? = nil, headers: [String: String]? = nil, misalignment: OpenAI.MisalignmentErrorDetailsResource? = nil) {
            self.code = code
            self.message = message
            self.type = type
            self.param = param
            self.headers = headers
            self.misalignment = misalignment
        }
    }
}
