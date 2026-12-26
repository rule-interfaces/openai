public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCompactResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.BetaCompactResource.Object
        public var output: [OpenAI.BetaItemField]
        public var createdAt: Int64
        public var usage: OpenAI.BetaResponseUsage
        public var image: OpenAI.BetaResolvedImageOptions?
        public var safetyIdentifier: String?
        public var serviceTier: String?

        public init(
            id: String,
            output: [OpenAI.BetaItemField],
            createdAt: Int64,
            usage: OpenAI.BetaResponseUsage,
            image: OpenAI.BetaResolvedImageOptions? = nil,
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
            object: OpenAI.BetaCompactResource.Object,
            output: [OpenAI.BetaItemField],
            createdAt: Int64,
            usage: OpenAI.BetaResponseUsage,
            image: OpenAI.BetaResolvedImageOptions?,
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

extension OpenAI.BetaCompactResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.BetaCompactResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCompaction = "response.compaction"
    }
}
