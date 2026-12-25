public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionToolRefParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var namespace: String?

        public init(type: String, name: String, namespace: String? = nil) {
            self.type = type
            self.name = name
            self.namespace = namespace
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCustomToolRefParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var namespace: String?

        public init(type: String, name: String, namespace: String? = nil) {
            self.type = type
            self.name = name
            self.namespace = namespace
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaNamespaceToolRefParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String

        public init(type: String, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMcpToolRefParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverLabel: String
        public var name: String?

        public init(type: String, serverLabel: String, name: String? = nil) {
            self.type = type
            self.serverLabel = serverLabel
            self.name = name
        }
    }
}
