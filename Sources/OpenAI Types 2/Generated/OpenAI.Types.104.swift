public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionStreamOptionsParam: Hashable, Sendable, JSON.Coded {
        public var includeObfuscation: Bool?

        public init(includeObfuscation: Bool? = nil) {
            self.includeObfuscation = includeObfuscation
        }
    }
}
