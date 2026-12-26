public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum Annotation: Hashable, Sendable, JSON.Coded {
        indirect case fileCitationBody(OpenAI.FileCitationBody)
        indirect case urlCitationBody(OpenAI.UrlCitationBody)
        indirect case containerFileCitationBody(OpenAI.ContainerFileCitationBody)
        indirect case filePath(OpenAI.FilePath)
        case other(JSON)
    }
}

extension OpenAI.Annotation {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container_file_citation") { return .containerFileCitationBody(try OpenAI.ContainerFileCitationBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url_citation") { return .urlCitationBody(try OpenAI.UrlCitationBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_citation") { return .fileCitationBody(try OpenAI.FileCitationBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_path") { return .filePath(try OpenAI.FilePath.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fileCitationBody(let value): try OpenAI.FileCitationBody.coder.json(value)
                case .urlCitationBody(let value): try OpenAI.UrlCitationBody.coder.json(value)
                case .containerFileCitationBody(let value): try OpenAI.ContainerFileCitationBody.coder.json(value)
                case .filePath(let value): try OpenAI.FilePath.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
