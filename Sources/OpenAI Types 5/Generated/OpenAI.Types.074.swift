public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    public enum MessageStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case threadMessageCreated(OpenAI.MessageStreamEvent.ThreadMessageCreated)
        indirect case threadMessageInProgress(OpenAI.MessageStreamEvent.ThreadMessageInProgress)
        indirect case threadMessageDelta(OpenAI.MessageStreamEvent.ThreadMessageDelta)
        indirect case threadMessageCompleted(OpenAI.MessageStreamEvent.ThreadMessageCompleted)
        indirect case threadMessageIncomplete(OpenAI.MessageStreamEvent.ThreadMessageIncomplete)
        case other(JSON)
    }
}

extension OpenAI.MessageStreamEvent.ThreadMessageCreated.Event {
    public var description: String { rawValue }
}

extension OpenAI.MessageStreamEvent.ThreadMessageCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessageCreated = "thread.message.created"
    }
}

extension OpenAI.MessageStreamEvent.ThreadMessageInProgress.Event {
    public var description: String { rawValue }
}

extension OpenAI.MessageStreamEvent.ThreadMessageInProgress {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessageInProgress = "thread.message.in_progress"
    }
}

extension OpenAI.MessageStreamEvent.ThreadMessageDelta.Event {
    public var description: String { rawValue }
}

extension OpenAI.MessageStreamEvent.ThreadMessageDelta {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessageDelta = "thread.message.delta"
    }
}

extension OpenAI.MessageStreamEvent.ThreadMessageCompleted.Event {
    public var description: String { rawValue }
}

extension OpenAI.MessageStreamEvent.ThreadMessageCompleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessageCompleted = "thread.message.completed"
    }
}

extension OpenAI.MessageStreamEvent.ThreadMessageIncomplete.Event {
    public var description: String { rawValue }
}

extension OpenAI.MessageStreamEvent.ThreadMessageIncomplete {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessageIncomplete = "thread.message.incomplete"
    }
}

extension OpenAI.MessageStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["event"] == .string("thread.message.created") { return .threadMessageCreated(try OpenAI.MessageStreamEvent.ThreadMessageCreated.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.message.in_progress") {
                    return .threadMessageInProgress(try OpenAI.MessageStreamEvent.ThreadMessageInProgress.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.message.delta") { return .threadMessageDelta(try OpenAI.MessageStreamEvent.ThreadMessageDelta.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.message.completed") {
                    return .threadMessageCompleted(try OpenAI.MessageStreamEvent.ThreadMessageCompleted.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.message.incomplete") {
                    return .threadMessageIncomplete(try OpenAI.MessageStreamEvent.ThreadMessageIncomplete.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .threadMessageCreated(let value): try OpenAI.MessageStreamEvent.ThreadMessageCreated.coder.json(value)
                case .threadMessageInProgress(let value): try OpenAI.MessageStreamEvent.ThreadMessageInProgress.coder.json(value)
                case .threadMessageDelta(let value): try OpenAI.MessageStreamEvent.ThreadMessageDelta.coder.json(value)
                case .threadMessageCompleted(let value): try OpenAI.MessageStreamEvent.ThreadMessageCompleted.coder.json(value)
                case .threadMessageIncomplete(let value): try OpenAI.MessageStreamEvent.ThreadMessageIncomplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.MessageStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadMessageCreated: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.MessageStreamEvent.ThreadMessageCreated.Event
        public var data: OpenAI.MessageObject

        public init(data: OpenAI.MessageObject) {
            self.data = data
            self.event = .threadMessageCreated
        }

        private init(event: OpenAI.MessageStreamEvent.ThreadMessageCreated.Event, data: OpenAI.MessageObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.MessageStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadMessageInProgress: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.MessageStreamEvent.ThreadMessageInProgress.Event
        public var data: OpenAI.MessageObject

        public init(data: OpenAI.MessageObject) {
            self.data = data
            self.event = .threadMessageInProgress
        }

        private init(event: OpenAI.MessageStreamEvent.ThreadMessageInProgress.Event, data: OpenAI.MessageObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.MessageStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadMessageDelta: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.MessageStreamEvent.ThreadMessageDelta.Event
        public var data: OpenAI.MessageDeltaObject

        public init(data: OpenAI.MessageDeltaObject) {
            self.data = data
            self.event = .threadMessageDelta
        }

        private init(event: OpenAI.MessageStreamEvent.ThreadMessageDelta.Event, data: OpenAI.MessageDeltaObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.MessageStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadMessageCompleted: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.MessageStreamEvent.ThreadMessageCompleted.Event
        public var data: OpenAI.MessageObject

        public init(data: OpenAI.MessageObject) {
            self.data = data
            self.event = .threadMessageCompleted
        }

        private init(event: OpenAI.MessageStreamEvent.ThreadMessageCompleted.Event, data: OpenAI.MessageObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.MessageStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadMessageIncomplete: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.MessageStreamEvent.ThreadMessageIncomplete.Event
        public var data: OpenAI.MessageObject

        public init(data: OpenAI.MessageObject) {
            self.data = data
            self.event = .threadMessageIncomplete
        }

        private init(event: OpenAI.MessageStreamEvent.ThreadMessageIncomplete.Event, data: OpenAI.MessageObject) {
            self.event = event
            self.data = data
        }
    }
}
