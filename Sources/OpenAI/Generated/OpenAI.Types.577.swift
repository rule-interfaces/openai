public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialNetworkingResourceUnrestricted: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialNetworkingResourceLimited: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var allowedHosts: [String]

        public init(type: String, allowedHosts: [String]) {
            self.type = type
            self.allowedHosts = allowedHosts
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateMcpOauthTokenEndpointAuthParamClientSecretBasic: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var clientSecret: String?

        public init(type: String, clientSecret: String? = nil) {
            self.type = type
            self.clientSecret = clientSecret
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateMcpOauthTokenEndpointAuthParamClientSecretPost: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var clientSecret: String?

        public init(type: String, clientSecret: String? = nil) {
            self.type = type
            self.clientSecret = clientSecret
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputAudioUrlParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var audioUrl: String
        public var format: OpenAI.BetaInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(type: String, audioUrl: String, format: OpenAI.BetaInputAudioFormat? = nil, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil) {
            self.type = type
            self.audioUrl = audioUrl
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputAudioFileParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileId: String
        public var format: OpenAI.BetaInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(type: String, fileId: String, format: OpenAI.BetaInputAudioFormat? = nil, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil) {
            self.type = type
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}
