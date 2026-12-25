public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutputTimeoutOutcomeParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutputExitOutcomeParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var exitCode: Int64

        public init(type: String, exitCode: Int64) {
            self.type = type
            self.exitCode = exitCode
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolDefinitionEntryParam: Hashable, Sendable, JSON.Coded {
        public var definition: OpenAI.ConfigurationToolDefinition

        public init(definition: OpenAI.ConfigurationToolDefinition) {
            self.definition = definition
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolReferenceEntryParam: Hashable, Sendable, JSON.Coded {
        public var reference: OpenAI.ConfigurationToolRef

        public init(reference: OpenAI.ConfigurationToolRef) {
            self.reference = reference
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionToolRefParam: Hashable, Sendable, JSON.Coded {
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
    public struct CustomToolRefParam: Hashable, Sendable, JSON.Coded {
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
    public struct NamespaceToolRefParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String

        public init(type: String, name: String) {
            self.type = type
            self.name = name
        }
    }
}
