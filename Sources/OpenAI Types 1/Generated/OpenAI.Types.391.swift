public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaScreenshotParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaScreenshotParam.TypeValue

        public init() {
            self.type = .screenshot
        }

        private init(type: OpenAI.BetaScreenshotParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaScreenshotParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaScreenshotParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case screenshot
    }
}
