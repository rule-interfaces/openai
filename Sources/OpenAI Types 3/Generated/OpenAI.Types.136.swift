public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseImageGenCallPartialImageEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseImageGenCallPartialImageEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var sequenceNumber: Int64
        public var partialImageIndex: Int64
        public var partialImageB64: String
        public var agent: OpenAI.BetaAgentTag?
        public var size: String?
        public var quality: String?
        public var background: String?
        public var outputFormat: String?

        public init(
            outputIndex: Int64,
            itemId: String,
            sequenceNumber: Int64,
            partialImageIndex: Int64,
            partialImageB64: String,
            agent: OpenAI.BetaAgentTag? = nil,
            size: String? = nil,
            quality: String? = nil,
            background: String? = nil,
            outputFormat: String? = nil
        ) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.partialImageIndex = partialImageIndex
            self.partialImageB64 = partialImageB64
            self.agent = agent
            self.size = size
            self.quality = quality
            self.background = background
            self.outputFormat = outputFormat
            self.type = .responseImageGenerationCallPartialImage
        }

        private init(
            type: OpenAI.BetaResponseImageGenCallPartialImageEvent.TypeValue,
            outputIndex: Int64,
            itemId: String,
            sequenceNumber: Int64,
            partialImageIndex: Int64,
            partialImageB64: String,
            agent: OpenAI.BetaAgentTag?,
            size: String?,
            quality: String?,
            background: String?,
            outputFormat: String?
        ) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.partialImageIndex = partialImageIndex
            self.partialImageB64 = partialImageB64
            self.agent = agent
            self.size = size
            self.quality = quality
            self.background = background
            self.outputFormat = outputFormat
        }
    }
}

extension OpenAI.BetaResponseImageGenCallPartialImageEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseImageGenCallPartialImageEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseImageGenerationCallPartialImage = "response.image_generation_call.partial_image"
    }
}
