public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpOauthTokenEndpointAuthResourceClientSecretBasic: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpOauthTokenEndpointAuthResourceClientSecretPost: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    public enum BetaInputAudioFormat: Hashable, Sendable, JSON.Coded {
        indirect case betaEncodedAudioFormatParam(OpenAI.BetaEncodedAudioFormatParam)
        indirect case betaRawAudioFormatParam(OpenAI.BetaRawAudioFormatParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("audio/pcm") { return .betaRawAudioFormatParam(try OpenAI.BetaRawAudioFormatParam.coder.parse(json: json)) }
                    if json.isObject && OpenAI.has(json, ["type"]) { return .betaEncodedAudioFormatParam(try OpenAI.BetaEncodedAudioFormatParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaEncodedAudioFormatParam(let value): try OpenAI.BetaEncodedAudioFormatParam.coder.json(value)
                    case .betaRawAudioFormatParam(let value): try OpenAI.BetaRawAudioFormatParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolDefinitionEntryParam: Hashable, Sendable, JSON.Coded {
        public var definition: OpenAI.BetaConfigurationToolDefinition

        public init(definition: OpenAI.BetaConfigurationToolDefinition) {
            self.definition = definition
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolReferenceEntryParam: Hashable, Sendable, JSON.Coded {
        public var reference: OpenAI.BetaConfigurationToolRef

        public init(reference: OpenAI.BetaConfigurationToolRef) {
            self.reference = reference
        }
    }
}
