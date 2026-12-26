public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaStorageRoutingParam: Hashable, Sendable, JSON.Coded {
        public var routingKey: String?

        public init(routingKey: String? = nil) {
            self.routingKey = routingKey
        }
    }
}
