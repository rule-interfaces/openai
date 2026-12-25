public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchLocation: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var region: String?
        public var city: String?
        public var timezone: String?

        public init(country: String? = nil, region: String? = nil, city: String? = nil, timezone: String? = nil) {
            self.country = country
            self.region = region
            self.city = city
            self.timezone = timezone
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatText: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatJsonSchema: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var jsonSchema: OpenAI.ResponseFormatJsonSchema.JsonSchema

        public init(type: String, jsonSchema: OpenAI.ResponseFormatJsonSchema.JsonSchema) {
            self.type = type
            self.jsonSchema = jsonSchema
        }
    }
}

extension OpenAI.ResponseFormatJsonSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonSchema: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var schema: JSON?
        public var strict: Bool?

        public init(name: String, description: String? = nil, schema: JSON? = nil, strict: Bool? = nil) {
            self.name = name
            self.description = description
            self.schema = schema
            self.strict = strict
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatJsonObject: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    public enum VoiceIdsOrCustomVoice: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.VoiceIdsShared)
        indirect case object(OpenAI.VoiceIdsOrCustomVoice.Object)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && OpenAI.has(json, ["id"]) { return .object(try OpenAI.VoiceIdsOrCustomVoice.Object.coder.parse(json: json)) }
                    if true { return .any(try OpenAI.VoiceIdsShared.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try OpenAI.VoiceIdsShared.coder.json(value)
                    case .object(let value): try OpenAI.VoiceIdsOrCustomVoice.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.VoiceIdsOrCustomVoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OpenAI {
    public enum StopConfiguration: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
