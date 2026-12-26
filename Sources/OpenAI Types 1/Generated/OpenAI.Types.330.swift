public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPListToolsTool: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var inputSchema: JSON
        public var description: String?
        public var annotations: JSON?

        public init(name: String, inputSchema: JSON, description: String? = nil, annotations: JSON? = nil) {
            self.name = name
            self.inputSchema = inputSchema
            self.description = description
            self.annotations = annotations
        }
    }
}
