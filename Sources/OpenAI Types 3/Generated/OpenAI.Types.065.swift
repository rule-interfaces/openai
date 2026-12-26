public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum HostedEnvironmentFileParam: Hashable, Sendable, JSON.Coded {
        indirect case hostedEnvironmentFileParamFileId(OpenAI.HostedEnvironmentFileParamFileId)
        indirect case hostedEnvironmentFileParamInline(OpenAI.HostedEnvironmentFileParamInline)
        case other(JSON)
    }
}

extension OpenAI.HostedEnvironmentFileParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file_id") { return .hostedEnvironmentFileParamFileId(try OpenAI.HostedEnvironmentFileParamFileId.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("inline") { return .hostedEnvironmentFileParamInline(try OpenAI.HostedEnvironmentFileParamInline.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hostedEnvironmentFileParamFileId(let value): try OpenAI.HostedEnvironmentFileParamFileId.coder.json(value)
                case .hostedEnvironmentFileParamInline(let value): try OpenAI.HostedEnvironmentFileParamInline.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
