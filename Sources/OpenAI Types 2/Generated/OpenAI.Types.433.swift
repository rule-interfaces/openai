public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionInputImageParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveDecisionInputImageParam.TypeValue
        public var imageUrl: String
        public var detail: OpenAI.LiveDecisionInputImageParam.Detail?

        public init(imageUrl: String, detail: OpenAI.LiveDecisionInputImageParam.Detail? = nil) {
            self.imageUrl = imageUrl
            self.detail = detail
            self.type = .inputImage
        }

        private init(type: OpenAI.LiveDecisionInputImageParam.TypeValue, imageUrl: String, detail: OpenAI.LiveDecisionInputImageParam.Detail?) {
            self.type = type
            self.imageUrl = imageUrl
            self.detail = detail
        }
    }
}

extension OpenAI.LiveDecisionInputImageParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveDecisionInputImageParam.Detail {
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

extension OpenAI.LiveDecisionInputImageParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}

extension OpenAI.LiveDecisionInputImageParam {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case auto
        case original
        case other(String)
    }
}
