public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum AgentContentResource: Hashable, Sendable, JSON.Coded {
        indirect case outputTextResource(OpenAI.OutputTextResource)
        indirect case encryptedContentResource(OpenAI.EncryptedContentResource)
        case other(JSON)
    }
}

extension OpenAI.AgentContentResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") { return .outputTextResource(try OpenAI.OutputTextResource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("encrypted_content") { return .encryptedContentResource(try OpenAI.EncryptedContentResource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .outputTextResource(let value): try OpenAI.OutputTextResource.coder.json(value)
                case .encryptedContentResource(let value): try OpenAI.EncryptedContentResource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
