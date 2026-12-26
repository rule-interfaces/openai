public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSIPTransport: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSIPTransport.TypeValue
        public var destination: String
        public var trunk: OpenAI.LiveSIPTrunk

        public init(destination: String, trunk: OpenAI.LiveSIPTrunk) {
            self.destination = destination
            self.trunk = trunk
            self.type = .sip
        }

        private init(type: OpenAI.LiveSIPTransport.TypeValue, destination: String, trunk: OpenAI.LiveSIPTrunk) {
            self.type = type
            self.destination = destination
            self.trunk = trunk
        }
    }
}

extension OpenAI.LiveSIPTransport.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSIPTransport {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sip
    }
}
