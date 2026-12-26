public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveWebRTCTransport: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveWebRTCTransport.TypeValue
        public var sdp: String

        public init(sdp: String) {
            self.sdp = sdp
            self.type = .webrtc
        }

        private init(type: OpenAI.LiveWebRTCTransport.TypeValue, sdp: String) {
            self.type = type
            self.sdp = sdp
        }
    }
}

extension OpenAI.LiveWebRTCTransport.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveWebRTCTransport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webrtc
    }
}
