public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenshotParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ScreenshotParam.TypeValue

        public init() {
            self.type = .screenshot
        }

        private init(type: OpenAI.ScreenshotParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.ScreenshotParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ScreenshotParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case screenshot
    }
}
