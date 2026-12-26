public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchImageSettingsParam: Hashable, Sendable, JSON.Coded {
        public var maxResults: Int64?
        public var caption: Bool?

        public init(maxResults: Int64? = nil, caption: Bool? = nil) {
            self.maxResults = maxResults
            self.caption = caption
        }
    }
}
