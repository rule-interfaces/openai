public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.CompactResource.Object
        public var output: [OpenAI.ItemField]
        public var createdAt: Int64
        public var usage: OpenAI.ResponseUsage
        public var image: OpenAI.ResolvedImageOptions?
        public var safetyIdentifier: String?
        public var serviceTier: String?

        public init(
            id: String,
            output: [OpenAI.ItemField],
            createdAt: Int64,
            usage: OpenAI.ResponseUsage,
            image: OpenAI.ResolvedImageOptions? = nil,
            safetyIdentifier: String? = nil,
            serviceTier: String? = nil
        ) {
            self.id = id
            self.output = output
            self.createdAt = createdAt
            self.usage = usage
            self.image = image
            self.safetyIdentifier = safetyIdentifier
            self.serviceTier = serviceTier
            self.object = .responseCompaction
        }

        private init(
            id: String,
            object: OpenAI.CompactResource.Object,
            output: [OpenAI.ItemField],
            createdAt: Int64,
            usage: OpenAI.ResponseUsage,
            image: OpenAI.ResolvedImageOptions?,
            safetyIdentifier: String?,
            serviceTier: String?
        ) {
            self.id = id
            self.object = object
            self.output = output
            self.createdAt = createdAt
            self.usage = usage
            self.image = image
            self.safetyIdentifier = safetyIdentifier
            self.serviceTier = serviceTier
        }
    }
}

extension OpenAI.CompactResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.CompactResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCompaction = "response.compaction"
    }
}
