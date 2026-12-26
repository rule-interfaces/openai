public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostsResult: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.CostsResult.Object
        public var apiSource: OpenAI.CostsResult.ApiSource?
        public var amount: OpenAI.CostsResult.Amount?
        public var lineItem: String?
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var quantity: Double?
        public var quantityUnit: OpenAI.CostsResult.QuantityUnit?

        public init(
            apiSource: OpenAI.CostsResult.ApiSource? = nil,
            amount: OpenAI.CostsResult.Amount? = nil,
            lineItem: String? = nil,
            projectId: String? = nil,
            userId: String? = nil,
            apiKeyId: String? = nil,
            quantity: Double? = nil,
            quantityUnit: OpenAI.CostsResult.QuantityUnit? = nil
        ) {
            self.apiSource = apiSource
            self.amount = amount
            self.lineItem = lineItem
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.quantity = quantity
            self.quantityUnit = quantityUnit
            self.object = .organizationCostsResult
        }

        private init(
            object: OpenAI.CostsResult.Object,
            apiSource: OpenAI.CostsResult.ApiSource?,
            amount: OpenAI.CostsResult.Amount?,
            lineItem: String?,
            projectId: String?,
            userId: String?,
            apiKeyId: String?,
            quantity: Double?,
            quantityUnit: OpenAI.CostsResult.QuantityUnit?
        ) {
            self.object = object
            self.apiSource = apiSource
            self.amount = amount
            self.lineItem = lineItem
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.quantity = quantity
            self.quantityUnit = quantityUnit
        }
    }
}

extension OpenAI.CostsResult.ApiSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agents_api": .agentsApi
            case "unlabeled": .unlabeled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentsApi: "agents_api"
        case .unlabeled: "unlabeled"
        case .other(let value): value
        }
    }
}

extension OpenAI.CostsResult.Object {
    public var description: String { rawValue }
}

extension OpenAI.CostsResult.QuantityUnit.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tokens": .tokens
            case "1000_tokens": ._1000Tokens
            case "duration_seconds": .durationSeconds
            case "duration_minutes": .durationMinutes
            case "duration_hours": .durationHours
            case "gibibyte_hours": .gibibyteHours
            case "images": .images
            case "characters": .characters
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tokens: "tokens"
        case ._1000Tokens: "1000_tokens"
        case .durationSeconds: "duration_seconds"
        case .durationMinutes: "duration_minutes"
        case .durationHours: "duration_hours"
        case .gibibyteHours: "gibibyte_hours"
        case .images: "images"
        case .characters: "characters"
        case .other(let value): value
        }
    }
}

extension OpenAI.CostsResult.QuantityUnit {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("tokens"),
                        .string("1000_tokens"),
                        .string("duration_seconds"),
                        .string("duration_minutes"),
                        .string("duration_hours"),
                        .string("gibibyte_hours"),
                        .string("images"),
                        .string("characters"),
                    ].contains(json)
                {
                    return .choice(try OpenAI.CostsResult.QuantityUnit.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.CostsResult.QuantityUnit.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CostsResult.QuantityUnit {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tokens
        case _1000Tokens
        case durationSeconds
        case durationMinutes
        case durationHours
        case gibibyteHours
        case images
        case characters
        case other(String)
    }
}

extension OpenAI.CostsResult {
    public enum ApiSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentsApi
        case unlabeled
        case other(String)
    }
}

extension OpenAI.CostsResult {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationCostsResult = "organization.costs.result"
    }
}

extension OpenAI.CostsResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        public var value: Double?
        public var currency: String?

        public init(value: Double? = nil, currency: String? = nil) {
            self.value = value
            self.currency = currency
        }
    }
}

extension OpenAI.CostsResult {
    public enum QuantityUnit: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.CostsResult.QuantityUnit.Choice)
        case other(JSON)
    }
}
