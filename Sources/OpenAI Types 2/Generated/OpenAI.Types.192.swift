public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSpeechWakePolicyParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSpeechWakePolicyParam.TypeValue
        public var vadThreshold: Double?

        public init(vadThreshold: Double? = nil) {
            self.vadThreshold = vadThreshold
            self.type = .speech
        }

        private init(type: OpenAI.LiveSpeechWakePolicyParam.TypeValue, vadThreshold: Double?) {
            self.type = type
            self.vadThreshold = vadThreshold
        }
    }
}

extension OpenAI.LiveSpeechWakePolicyParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSpeechWakePolicyParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case speech
    }
}
