public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchUsage: Hashable, Sendable, JSON.Coded {
        public var numRequests: Int64

        public init(numRequests: Int64) {
            self.numRequests = numRequests
        }
    }
}
