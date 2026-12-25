public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveWebRTCTransport: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var sdp: String

        public init(type: String, sdp: String) {
            self.type = type
            self.sdp = sdp
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSIPTransport: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var destination: String
        public var trunk: OpenAI.LiveSIPTrunk

        public init(type: String, destination: String, trunk: OpenAI.LiveSIPTrunk) {
            self.type = type
            self.destination = destination
            self.trunk = trunk
        }
    }
}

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

extension OpenAI.LiveSessionCreateResponse.Transport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI.LiveSessionCreateResponse {
    public enum Transport: Hashable, Sendable, JSON.Coded {
        indirect case liveWebRTCTransport(OpenAI.LiveWebRTCTransport)
        indirect case object(OpenAI.LiveSessionCreateResponse.Transport.Object)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("webrtc") { return .liveWebRTCTransport(try OpenAI.LiveWebRTCTransport.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("sip") { return .object(try OpenAI.LiveSessionCreateResponse.Transport.Object.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .liveWebRTCTransport(let value): try OpenAI.LiveWebRTCTransport.coder.json(value)
                    case .object(let value): try OpenAI.LiveSessionCreateResponse.Transport.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
