public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReferenceParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String?

        public init(id: String, type: String? = nil) {
            self.id = id
            self.type = type
        }
    }
}
