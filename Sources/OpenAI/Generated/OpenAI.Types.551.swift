public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaIncrementalToolUpdateParam: Hashable, Sendable, JSON.Coded {
        public var add: [OpenAI.BetaConfigurationToolEntry]?
        public var remove: [OpenAI.BetaConfigurationToolRef]?

        public init(add: [OpenAI.BetaConfigurationToolEntry]? = nil, remove: [OpenAI.BetaConfigurationToolRef]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}

extension OpenAI {
    public enum InputAudioParam: Hashable, Sendable, JSON.Coded {
        indirect case inputAudioUrlParam(OpenAI.InputAudioUrlParam)
        indirect case inputAudioFileParam(OpenAI.InputAudioFileParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_audio") {
                        do throws(JSON.Error) { return .inputAudioUrlParam(try OpenAI.InputAudioUrlParam.coder.parse(json: json)) } catch {}
                    }
                    if json.isObject && json["type"] == .string("input_audio") { return .inputAudioFileParam(try OpenAI.InputAudioFileParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .inputAudioUrlParam(let value): try OpenAI.InputAudioUrlParam.coder.json(value)
                    case .inputAudioFileParam(let value): try OpenAI.InputAudioFileParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    public enum VideoReferenceParam: Hashable, Sendable, JSON.Coded {
        indirect case clientVideoReferenceParam(OpenAI.ClientVideoReferenceParam)
        indirect case hostedVideoReferenceParam(OpenAI.HostedVideoReferenceParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_video_reference") && json["execution"] == .string("client") {
                        return .clientVideoReferenceParam(try OpenAI.ClientVideoReferenceParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("input_video_reference") && json["execution"] == .string("server") {
                        return .hostedVideoReferenceParam(try OpenAI.HostedVideoReferenceParam.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .clientVideoReferenceParam(let value): try OpenAI.ClientVideoReferenceParam.coder.json(value)
                    case .hostedVideoReferenceParam(let value): try OpenAI.HostedVideoReferenceParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
