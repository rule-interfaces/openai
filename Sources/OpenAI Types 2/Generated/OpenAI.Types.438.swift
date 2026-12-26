public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDeltaStepDetailsToolCallsCodeOutputImageObject: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public let type: OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputImageObject.TypeValue
        public var image: OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputImageObject.Image?

        public init(index: Int64, image: OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputImageObject.Image? = nil) {
            self.index = index
            self.image = image
            self.type = .image
        }

        private init(index: Int64, type: OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputImageObject.TypeValue, image: OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputImageObject.Image?) {
            self.index = index
            self.type = type
            self.image = image
        }
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputImageObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputImageObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsCodeOutputImageObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        public var fileId: String?

        public init(fileId: String? = nil) {
            self.fileId = fileId
        }
    }
}
