public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputContentResourceInputImage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InputContentResourceInputImage.TypeValue
        public var imageUrl: String

        public init(imageUrl: String) {
            self.imageUrl = imageUrl
            self.type = .inputImage
        }

        private init(type: OpenAI.InputContentResourceInputImage.TypeValue, imageUrl: String) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAI.InputContentResourceInputImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputContentResourceInputImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}
