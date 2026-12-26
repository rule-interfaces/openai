public import Form
public import Form_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct RealtimeFunctionToolForm: Hashable, Sendable, Form.Coded {
        public var type: String?
        public var name: String?
        public var description: String?
        public var parameters: [String: String]?

        public init(type: String? = nil, name: String? = nil, description: String? = nil, parameters: [String: String]? = nil) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
        }
    }
}
