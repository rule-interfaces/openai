public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSpecificImageGenParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSpecificImageGenParam.TypeValue

        public init() {
            self.type = .imageGeneration
        }

        private init(type: OpenAI.LiveSpecificImageGenParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveSpecificImageGenParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSpecificImageGenParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageGeneration = "image_generation"
    }
}
