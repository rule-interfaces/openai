public import JSON
public import JSON_Macros

extension OpenAI {
    public enum AutomationEnvironmentResource: Hashable, Sendable, JSON.Coded {
        indirect case automationEnvironmentResourceNone(OpenAI.AutomationEnvironmentResourceNone)
        indirect case automationEnvironmentResourceOpenaiHosted(OpenAI.AutomationEnvironmentResourceOpenaiHosted)
        indirect case automationEnvironmentResourceSelfHosted(OpenAI.AutomationEnvironmentResourceSelfHosted)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("self_hosted") {
                        return .automationEnvironmentResourceSelfHosted(try OpenAI.AutomationEnvironmentResourceSelfHosted.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("none") { return .automationEnvironmentResourceNone(try OpenAI.AutomationEnvironmentResourceNone.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("openai_hosted") {
                        return .automationEnvironmentResourceOpenaiHosted(try OpenAI.AutomationEnvironmentResourceOpenaiHosted.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .automationEnvironmentResourceNone(let value): try OpenAI.AutomationEnvironmentResourceNone.coder.json(value)
                    case .automationEnvironmentResourceOpenaiHosted(let value): try OpenAI.AutomationEnvironmentResourceOpenaiHosted.coder.json(value)
                    case .automationEnvironmentResourceSelfHosted(let value): try OpenAI.AutomationEnvironmentResourceSelfHosted.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputMessageResource2: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var role: String
        public var content: [OpenAI.InputContentResource]

        public init(type: String, role: String, content: [OpenAI.InputContentResource]) {
            self.type = type
            self.role = role
            self.content = content
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputContentParamInputText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}
