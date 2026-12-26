public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionQuestionInputImage: Hashable, Sendable, JSON.Coded {
        public var imageUrl: String
        public let type: OpenAI.DecisionQuestionInputImage.TypeValue
        public var detail: OpenAI.DecisionQuestionInputImage.Detail?

        public init(imageUrl: String, detail: OpenAI.DecisionQuestionInputImage.Detail? = nil) {
            self.imageUrl = imageUrl
            self.detail = detail
            self.type = .inputImage
        }

        private init(imageUrl: String, type: OpenAI.DecisionQuestionInputImage.TypeValue, detail: OpenAI.DecisionQuestionInputImage.Detail?) {
            self.imageUrl = imageUrl
            self.type = type
            self.detail = detail
        }
    }
}

extension OpenAI.DecisionQuestionInputImage.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "high": .high
            case "auto": .auto
            case "original": .original
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .high: "high"
        case .auto: "auto"
        case .original: "original"
        case .other(let value): value
        }
    }
}

extension OpenAI.DecisionQuestionInputImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionQuestionInputImage {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case auto
        case original
        case other(String)
    }
}

extension OpenAI.DecisionQuestionInputImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}
