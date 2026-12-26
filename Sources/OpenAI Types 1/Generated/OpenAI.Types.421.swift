public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserAuthenticationFieldResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String
        public var type: String
        public var required: Bool

        public init(id: String, label: String, type: String, required: Bool) {
            self.id = id
            self.label = label
            self.type = type
            self.required = required
        }
    }
}
