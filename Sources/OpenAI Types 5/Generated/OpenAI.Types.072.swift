public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    public enum MessageStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.MessageStreamEvent.Object)
        indirect case objectValue(OpenAI.MessageStreamEvent.ObjectValue)
        indirect case objectValueValue(OpenAI.MessageStreamEvent.ObjectValueValue)
        indirect case objectValueValueValue(OpenAI.MessageStreamEvent.ObjectValueValueValue)
        indirect case objectValueValueValueValue(OpenAI.MessageStreamEvent.ObjectValueValueValueValue)
        case other(JSON)
    }
}

extension OpenAI.MessageStreamEvent.Object.Event {
    public var description: String { rawValue }
}

extension OpenAI.MessageStreamEvent.Object {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessageCreated = "thread.message.created"
    }
}

extension OpenAI.MessageStreamEvent.ObjectValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.MessageStreamEvent.ObjectValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessageInProgress = "thread.message.in_progress"
    }
}

extension OpenAI.MessageStreamEvent.ObjectValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.MessageStreamEvent.ObjectValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessageDelta = "thread.message.delta"
    }
}

extension OpenAI.MessageStreamEvent.ObjectValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.MessageStreamEvent.ObjectValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessageCompleted = "thread.message.completed"
    }
}

extension OpenAI.MessageStreamEvent.ObjectValueValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.MessageStreamEvent.ObjectValueValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessageIncomplete = "thread.message.incomplete"
    }
}

extension OpenAI.MessageStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["event"] == .string("thread.message.created") { return .object(try OpenAI.MessageStreamEvent.Object.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.message.in_progress") { return .objectValue(try OpenAI.MessageStreamEvent.ObjectValue.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.message.delta") { return .objectValueValue(try OpenAI.MessageStreamEvent.ObjectValueValue.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.message.completed") { return .objectValueValueValue(try OpenAI.MessageStreamEvent.ObjectValueValueValue.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.message.incomplete") {
                    return .objectValueValueValueValue(try OpenAI.MessageStreamEvent.ObjectValueValueValueValue.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try OpenAI.MessageStreamEvent.Object.coder.json(value)
                case .objectValue(let value): try OpenAI.MessageStreamEvent.ObjectValue.coder.json(value)
                case .objectValueValue(let value): try OpenAI.MessageStreamEvent.ObjectValueValue.coder.json(value)
                case .objectValueValueValue(let value): try OpenAI.MessageStreamEvent.ObjectValueValueValue.coder.json(value)
                case .objectValueValueValueValue(let value): try OpenAI.MessageStreamEvent.ObjectValueValueValueValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.MessageStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.MessageStreamEvent.Object.Event
        public var data: OpenAI.MessageObject

        public init(data: OpenAI.MessageObject) {
            self.data = data
            self.event = .threadMessageCreated
        }

        private init(event: OpenAI.MessageStreamEvent.Object.Event, data: OpenAI.MessageObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.MessageStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.MessageStreamEvent.ObjectValue.Event
        public var data: OpenAI.MessageObject

        public init(data: OpenAI.MessageObject) {
            self.data = data
            self.event = .threadMessageInProgress
        }

        private init(event: OpenAI.MessageStreamEvent.ObjectValue.Event, data: OpenAI.MessageObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.MessageStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.MessageStreamEvent.ObjectValueValue.Event
        public var data: OpenAI.MessageDeltaObject

        public init(data: OpenAI.MessageDeltaObject) {
            self.data = data
            self.event = .threadMessageDelta
        }

        private init(event: OpenAI.MessageStreamEvent.ObjectValueValue.Event, data: OpenAI.MessageDeltaObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.MessageStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.MessageStreamEvent.ObjectValueValueValue.Event
        public var data: OpenAI.MessageObject

        public init(data: OpenAI.MessageObject) {
            self.data = data
            self.event = .threadMessageCompleted
        }

        private init(event: OpenAI.MessageStreamEvent.ObjectValueValueValue.Event, data: OpenAI.MessageObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.MessageStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.MessageStreamEvent.ObjectValueValueValueValue.Event
        public var data: OpenAI.MessageObject

        public init(data: OpenAI.MessageObject) {
            self.data = data
            self.event = .threadMessageIncomplete
        }

        private init(event: OpenAI.MessageStreamEvent.ObjectValueValueValueValue.Event, data: OpenAI.MessageObject) {
            self.event = event
            self.data = data
        }
    }
}
