public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsCodeOutputImageObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RunStepDetailsToolCallsCodeOutputImageObject.TypeValue
        public var image: OpenAI.RunStepDetailsToolCallsCodeOutputImageObject.Image

        public init(image: OpenAI.RunStepDetailsToolCallsCodeOutputImageObject.Image) {
            self.image = image
            self.type = .image
        }

        private init(type: OpenAI.RunStepDetailsToolCallsCodeOutputImageObject.TypeValue, image: OpenAI.RunStepDetailsToolCallsCodeOutputImageObject.Image) {
            self.type = type
            self.image = image
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsCodeOutputImageObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDetailsToolCallsCodeOutputImageObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}

extension OpenAI.RunStepDetailsToolCallsCodeOutputImageObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        public var fileId: String

        public init(fileId: String) {
            self.fileId = fileId
        }
    }
}
