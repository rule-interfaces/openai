public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchCreateFileOperationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String
        public var diff: String

        public init(type: String, path: String, diff: String) {
            self.type = type
            self.path = path
            self.diff = diff
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchDeleteFileOperationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String

        public init(type: String, path: String) {
            self.type = type
            self.path = path
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchUpdateFileOperationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: String
        public var diff: String

        public init(type: String, path: String, diff: String) {
            self.type = type
            self.path = path
            self.diff = diff
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPProtocolError: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var code: Int64
        public var message: String

        public init(type: String, code: Int64, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolExecutionError: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var content: JSON

        public init(type: String, content: JSON) {
            self.type = type
            self.content = content
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPError: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var code: Int64
        public var message: String

        public init(type: String, code: Int64, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnedInputAudioFormat: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var sampleRate: Int64?

        public init(type: String, sampleRate: Int64? = nil) {
            self.type = type
            self.sampleRate = sampleRate
        }
    }
}
