public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaWebSearchImageSettingsParam: Hashable, Sendable, JSON.Coded {
        public var maxResults: Int64?
        public var caption: Bool?

        public init(maxResults: Int64? = nil, caption: Bool? = nil) {
            self.maxResults = maxResults
            self.caption = caption
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPToolFilter: Hashable, Sendable, JSON.Coded {
        public var toolNames: [String]?
        public var readOnly: Bool?

        public init(toolNames: [String]? = nil, readOnly: Bool? = nil) {
            self.toolNames = toolNames
            self.readOnly = readOnly
        }
    }
}
