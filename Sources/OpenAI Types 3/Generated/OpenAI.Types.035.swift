public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveCreateResponse: Hashable, Sendable, JSON.Coded {
        public var session: OpenAI.LiveCreateResponse.Session
        public var transport: OpenAI.LiveWebRTCTransport

        public init(session: OpenAI.LiveCreateResponse.Session, transport: OpenAI.LiveWebRTCTransport) {
            self.session = session
            self.transport = transport
        }
    }
}

extension OpenAI.LiveCreateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Session: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
