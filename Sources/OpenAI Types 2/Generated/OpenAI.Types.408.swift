public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentResourceInputImage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MessageContentResourceInputImage.TypeValue
        public var imageUrl: String

        public init(imageUrl: String) {
            self.imageUrl = imageUrl
            self.type = .inputImage
        }

        private init(type: OpenAI.MessageContentResourceInputImage.TypeValue, imageUrl: String) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAI.MessageContentResourceInputImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageContentResourceInputImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}
