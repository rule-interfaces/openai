public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSessionCreateResponse: Hashable, Sendable, JSON.Coded {
        public var session: OpenAI.Session
        public var transport: OpenAI.LiveSessionCreateResponse.Transport

        public init(session: OpenAI.Session, transport: OpenAI.LiveSessionCreateResponse.Transport) {
            self.session = session
            self.transport = transport
        }
    }
}

extension OpenAI.LiveSessionCreateResponse.Transport.Object.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSessionCreateResponse.Transport.Object {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sip
    }
}

extension OpenAI.LiveSessionCreateResponse.Transport {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("webrtc") { return .liveWebRtcTransport(try OpenAI.LiveWebRTCTransport.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sip") { return .object(try OpenAI.LiveSessionCreateResponse.Transport.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .liveWebRtcTransport(let value): try OpenAI.LiveWebRTCTransport.coder.json(value)
                case .object(let value): try OpenAI.LiveSessionCreateResponse.Transport.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveSessionCreateResponse.Transport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSessionCreateResponse.Transport.Object.TypeValue

        public init() {
            self.type = .sip
        }

        private init(type: OpenAI.LiveSessionCreateResponse.Transport.Object.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveSessionCreateResponse {
    public enum Transport: Hashable, Sendable, JSON.Coded {
        indirect case liveWebRtcTransport(OpenAI.LiveWebRTCTransport)
        indirect case object(OpenAI.LiveSessionCreateResponse.Transport.Object)
        case other(JSON)
    }
}
