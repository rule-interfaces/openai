public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum HostedEnvironmentFileResource: Hashable, Sendable, JSON.Coded {
        indirect case hostedEnvironmentFileResourceFileId(OpenAI.HostedEnvironmentFileResourceFileId)
        indirect case hostedEnvironmentFileResourceInline(OpenAI.HostedEnvironmentFileResourceInline)
        case other(JSON)
    }
}

extension OpenAI.HostedEnvironmentFileResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file_id") { return .hostedEnvironmentFileResourceFileId(try OpenAI.HostedEnvironmentFileResourceFileId.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("inline") { return .hostedEnvironmentFileResourceInline(try OpenAI.HostedEnvironmentFileResourceInline.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hostedEnvironmentFileResourceFileId(let value): try OpenAI.HostedEnvironmentFileResourceFileId.coder.json(value)
                case .hostedEnvironmentFileResourceInline(let value): try OpenAI.HostedEnvironmentFileResourceInline.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
