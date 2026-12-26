public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoneEvent: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.DoneEvent.Event
        public let data: OpenAI.DoneEvent.Data

        public init() {
            self.event = .done
            self.data = .done
        }

        private init(event: OpenAI.DoneEvent.Event, data: OpenAI.DoneEvent.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.DoneEvent.Event {
    public var description: String { rawValue }
}

extension OpenAI.DoneEvent.Data {
    public var description: String { rawValue }
}

extension OpenAI.DoneEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case done
    }
}

extension OpenAI.DoneEvent {
    public enum Data: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case done = "[DONE]"
    }
}
