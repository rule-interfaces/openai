public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaAnnotation: Hashable, Sendable, JSON.Coded {
        indirect case betaFileCitationBody(OpenAI.BetaFileCitationBody)
        indirect case betaUrlCitationBody(OpenAI.BetaUrlCitationBody)
        indirect case betaContainerFileCitationBody(OpenAI.BetaContainerFileCitationBody)
        indirect case betaFilePath(OpenAI.BetaFilePath)
        case other(JSON)
    }
}

extension OpenAI.BetaAnnotation {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container_file_citation") { return .betaContainerFileCitationBody(try OpenAI.BetaContainerFileCitationBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url_citation") { return .betaUrlCitationBody(try OpenAI.BetaUrlCitationBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_citation") { return .betaFileCitationBody(try OpenAI.BetaFileCitationBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_path") { return .betaFilePath(try OpenAI.BetaFilePath.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaFileCitationBody(let value): try OpenAI.BetaFileCitationBody.coder.json(value)
                case .betaUrlCitationBody(let value): try OpenAI.BetaUrlCitationBody.coder.json(value)
                case .betaContainerFileCitationBody(let value): try OpenAI.BetaContainerFileCitationBody.coder.json(value)
                case .betaFilePath(let value): try OpenAI.BetaFilePath.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
