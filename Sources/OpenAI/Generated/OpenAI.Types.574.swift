public import JSON
public import JSON_Macros

extension OpenAI {
    public enum AssistantTextParam: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.SessionTextParam)
        indirect case list([OpenAI.SessionOutputTextParamOutputText])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true { return .any(try OpenAI.SessionTextParam.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.SessionOutputTextParamOutputText.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try OpenAI.SessionTextParam.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.SessionOutputTextParamOutputText.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputContentResourceInputText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputContentResourceInputImage: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: String

        public init(type: String, imageUrl: String) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalRequestKindResourceBrowserAuthentication: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fields: [OpenAI.BrowserAuthenticationFieldResource]
        public var options: [OpenAI.BrowserAuthenticationOptionResource]
        public var reason: String?
        public var credentialOrigin: String?

        public init(type: String, fields: [OpenAI.BrowserAuthenticationFieldResource], options: [OpenAI.BrowserAuthenticationOptionResource], reason: String? = nil, credentialOrigin: String? = nil) {
            self.type = type
            self.fields = fields
            self.options = options
            self.reason = reason
            self.credentialOrigin = credentialOrigin
        }
    }
}
