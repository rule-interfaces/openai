public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvenanceResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProvenanceResource.Object
        public var createdAt: Int64
        public var results: [OpenAI.ProvenanceResource.Results]

        public init(createdAt: Int64, results: [OpenAI.ProvenanceResource.Results]) {
            self.createdAt = createdAt
            self.results = results
            self.object = .contentProvenanceCheck
        }

        private init(object: OpenAI.ProvenanceResource.Object, createdAt: Int64, results: [OpenAI.ProvenanceResource.Results]) {
            self.object = object
            self.createdAt = createdAt
            self.results = results
        }
    }
}

extension OpenAI.ProvenanceResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProvenanceResource.Results {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("c2pa") { return .c2PaProvenanceResult(try OpenAI.C2PAProvenanceResult.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("synthid") { return .synthIdProvenanceResult(try OpenAI.SynthIDProvenanceResult.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .c2PaProvenanceResult(let value): try OpenAI.C2PAProvenanceResult.coder.json(value)
                case .synthIdProvenanceResult(let value): try OpenAI.SynthIDProvenanceResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ProvenanceResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentProvenanceCheck = "content_provenance_check"
    }
}

extension OpenAI.ProvenanceResource {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case c2PaProvenanceResult(OpenAI.C2PAProvenanceResult)
        indirect case synthIdProvenanceResult(OpenAI.SynthIDProvenanceResult)
        case other(JSON)
    }
}
