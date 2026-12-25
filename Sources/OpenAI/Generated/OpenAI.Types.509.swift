public import JSON
public import JSON_Macros

extension OpenAI {
    public enum Annotation: Hashable, Sendable, JSON.Coded {
        indirect case fileCitationBody(OpenAI.FileCitationBody)
        indirect case urlCitationBody(OpenAI.UrlCitationBody)
        indirect case containerFileCitationBody(OpenAI.ContainerFileCitationBody)
        indirect case filePath(OpenAI.FilePath)
        case other(JSON)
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
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogProb: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var bytes: [Int64]
        public var topLogprobs: [OpenAI.TopLogProb]

        public init(token: String, logprob: Double, bytes: [Int64], topLogprobs: [OpenAI.TopLogProb]) {
            self.token = token
            self.logprob = logprob
            self.bytes = bytes
            self.topLogprobs = topLogprobs
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceToolUpdateParam: Hashable, Sendable, JSON.Coded {
        public var replace: [OpenAI.ConfigurationToolEntry]

        public init(replace: [OpenAI.ConfigurationToolEntry]) {
            self.replace = replace
        }
    }
}
