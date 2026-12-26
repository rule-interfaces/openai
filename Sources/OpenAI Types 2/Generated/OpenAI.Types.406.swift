public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoice: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
