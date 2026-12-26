public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveImageGenerationToolInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveImageGenerationToolInputParam.TypeValue

        public init() {
            self.type = .imageGeneration
        }

        private init(type: OpenAI.LiveImageGenerationToolInputParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveImageGenerationToolInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveImageGenerationToolInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageGeneration = "image_generation"
    }
}
