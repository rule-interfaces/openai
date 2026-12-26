public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserAuthenticationOptionResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String
        public var fieldIds: [String]

        public init(id: String, label: String, fieldIds: [String]) {
            self.id = id
            self.label = label
            self.fieldIds = fieldIds
        }
    }
}
