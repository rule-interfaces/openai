public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMediaSessionForkParams: Hashable, Sendable, JSON.Coded {
        public var store: Bool?
        public var delegation: OpenAI.LiveResponsesDelegationUpdateParam?
        public var client: OpenAI.LiveClientConfigParam?

        public init(store: Bool? = nil, delegation: OpenAI.LiveResponsesDelegationUpdateParam? = nil, client: OpenAI.LiveClientConfigParam? = nil) {
            self.store = store
            self.delegation = delegation
            self.client = client
        }
    }
}
