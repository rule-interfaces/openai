public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum HostedTemplateFileResource: Hashable, Sendable, JSON.Coded {
        indirect case hostedTemplateFileResourceFileId(OpenAI.HostedTemplateFileResourceFileId)
        indirect case hostedTemplateFileResourceInline(OpenAI.HostedTemplateFileResourceInline)
        case other(JSON)
    }
}

extension OpenAI.HostedTemplateFileResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file_id") { return .hostedTemplateFileResourceFileId(try OpenAI.HostedTemplateFileResourceFileId.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("inline") { return .hostedTemplateFileResourceInline(try OpenAI.HostedTemplateFileResourceInline.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hostedTemplateFileResourceFileId(let value): try OpenAI.HostedTemplateFileResourceFileId.coder.json(value)
                case .hostedTemplateFileResourceInline(let value): try OpenAI.HostedTemplateFileResourceInline.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
