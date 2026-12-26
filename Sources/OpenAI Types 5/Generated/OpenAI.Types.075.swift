public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorEvent: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.ErrorEvent.Event
        public var data: OpenAI.ErrorDetail

        public init(data: OpenAI.ErrorDetail) {
            self.data = data
            self.event = .error
        }

        private init(event: OpenAI.ErrorEvent.Event, data: OpenAI.ErrorDetail) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.ErrorEvent.Event {
    public var description: String { rawValue }
}

extension OpenAI.ErrorEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
