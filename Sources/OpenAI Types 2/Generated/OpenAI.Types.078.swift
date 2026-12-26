public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeFunctionTool: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var description: String?
        public var parameters: JSON?

        public init(type: String? = nil, name: String? = nil, description: String? = nil, parameters: JSON? = nil) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
        }
    }
}
