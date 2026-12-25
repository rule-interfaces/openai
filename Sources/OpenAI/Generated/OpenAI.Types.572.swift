public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalResponseKindResourceBrowserAuthenticationSubmitResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var action: String
        public var selectedOption: String?

        public init(type: String, action: String, selectedOption: String? = nil) {
            self.type = type
            self.action = action
            self.selectedOption = selectedOption
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalResponseKindResourceBrowserAuthenticationCancelResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var action: String

        public init(type: String, action: String) {
            self.type = type
            self.action = action
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionResourceSearch: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var query: String?
        public var queries: [String]?

        public init(type: String, query: String? = nil, queries: [String]? = nil) {
            self.type = type
            self.query = query
            self.queries = queries
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionResourceOpenPage: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var url: String?

        public init(type: String, url: String? = nil) {
            self.type = type
            self.url = url
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionResourceFindInPage: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var url: String?
        public var pattern: String?

        public init(type: String, url: String? = nil, pattern: String? = nil) {
            self.type = type
            self.url = url
            self.pattern = pattern
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionResourceOther: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
