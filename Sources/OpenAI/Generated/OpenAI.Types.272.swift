public import JSON
public import JSON_Macros

extension OpenAI {
    public enum SpendLimitCurrency: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case uSD(String)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString && [.string("USD")].contains(json) { return .uSD(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .uSD(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    public enum SpendLimitInterval: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case month(String)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString && [.string("month")].contains(json) { return .month(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .month(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendLimitEnforcement: Hashable, Sendable, JSON.Coded {
        public var status: OpenAI.SpendLimitEnforcementStatus

        public init(status: OpenAI.SpendLimitEnforcementStatus) {
            self.status = status
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailNotificationChannel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var recipients: [String]
        public var subjectPrefix: String?

        public init(type: String, recipients: [String], subjectPrefix: String? = nil) {
            self.type = type
            self.recipients = recipients
            self.subjectPrefix = subjectPrefix
        }
    }
}
