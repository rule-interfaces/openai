public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageRoutingParam: Hashable, Sendable, JSON.Coded {
        public var routingKey: String?

        public init(routingKey: String? = nil) {
            self.routingKey = routingKey
        }
    }
}
