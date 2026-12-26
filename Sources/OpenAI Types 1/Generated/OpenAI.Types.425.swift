public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserAuthenticationFieldValueParam: Hashable, Sendable, JSON.Coded {
        public var fieldId: String
        public var value: String

        public init(fieldId: String, value: String) {
            self.fieldId = fieldId
            self.value = value
        }
    }
}
