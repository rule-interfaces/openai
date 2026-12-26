public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseOutputTextAnnotationAddedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseOutputTextAnnotationAddedEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var annotationIndex: Int64
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?
        public var annotation: OpenAI.BetaAnnotation?

        public init(
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            annotationIndex: Int64,
            sequenceNumber: Int64,
            agent: OpenAI.BetaAgentTag? = nil,
            annotation: OpenAI.BetaAnnotation? = nil
        ) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.annotationIndex = annotationIndex
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.annotation = annotation
            self.type = .responseOutputTextAnnotationAdded
        }

        private init(
            type: OpenAI.BetaResponseOutputTextAnnotationAddedEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            annotationIndex: Int64,
            sequenceNumber: Int64,
            agent: OpenAI.BetaAgentTag?,
            annotation: OpenAI.BetaAnnotation?
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.annotationIndex = annotationIndex
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.annotation = annotation
        }
    }
}

extension OpenAI.BetaResponseOutputTextAnnotationAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseOutputTextAnnotationAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputTextAnnotationAdded = "response.output_text.annotation.added"
    }
}
