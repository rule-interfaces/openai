public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogActorUser: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var email: String?

        public init(id: String? = nil, email: String? = nil) {
            self.id = id
            self.email = email
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogActorServiceAccount: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoice: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileAnnotation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var source: OpenAI.FileAnnotationSource

        public init(type: String, source: OpenAI.FileAnnotationSource) {
            self.type = type
            self.source = source
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlAnnotation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var source: OpenAI.UrlAnnotationSource

        public init(type: String, source: OpenAI.UrlAnnotationSource) {
            self.type = type
            self.source = source
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputOutputText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputRefusal: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var refusal: String

        public init(type: String, refusal: String) {
            self.type = type
            self.refusal = refusal
        }
    }
}
