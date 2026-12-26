public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    public enum RunStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.RunStreamEvent.Object)
        indirect case objectValue(OpenAI.RunStreamEvent.ObjectValue)
        indirect case objectValueValue(OpenAI.RunStreamEvent.ObjectValueValue)
        indirect case objectValueValueValue(OpenAI.RunStreamEvent.ObjectValueValueValue)
        indirect case objectValueValueValueValue(OpenAI.RunStreamEvent.ObjectValueValueValueValue)
        indirect case objectValueValueValueValueValue(OpenAI.RunStreamEvent.ObjectValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValue(OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValue(OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValue(OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValue(OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValueValue)
        case other(JSON)
    }
}

extension OpenAI.RunStreamEvent.Object.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.Object {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunCreated = "thread.run.created"
    }
}

extension OpenAI.RunStreamEvent.ObjectValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ObjectValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunQueued = "thread.run.queued"
    }
}

extension OpenAI.RunStreamEvent.ObjectValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ObjectValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunInProgress = "thread.run.in_progress"
    }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunRequiresAction = "thread.run.requires_action"
    }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunCompleted = "thread.run.completed"
    }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunIncomplete = "thread.run.incomplete"
    }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunFailed = "thread.run.failed"
    }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunCancelling = "thread.run.cancelling"
    }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunCancelled = "thread.run.cancelled"
    }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunExpired = "thread.run.expired"
    }
}

extension OpenAI.RunStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["event"] == .string("thread.run.created") { return .object(try OpenAI.RunStreamEvent.Object.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.queued") { return .objectValue(try OpenAI.RunStreamEvent.ObjectValue.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.in_progress") { return .objectValueValue(try OpenAI.RunStreamEvent.ObjectValueValue.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.requires_action") { return .objectValueValueValue(try OpenAI.RunStreamEvent.ObjectValueValueValue.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.completed") {
                    return .objectValueValueValueValue(try OpenAI.RunStreamEvent.ObjectValueValueValueValue.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.run.incomplete") {
                    return .objectValueValueValueValueValue(try OpenAI.RunStreamEvent.ObjectValueValueValueValueValue.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.run.failed") {
                    return .objectValueValueValueValueValueValue(try OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValue.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.run.cancelling") {
                    return .objectValueValueValueValueValueValueValue(try OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValue.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.run.cancelled") {
                    return .objectValueValueValueValueValueValueValueValue(try OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValue.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.run.expired") {
                    return .objectValueValueValueValueValueValueValueValueValue(try OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValueValue.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try OpenAI.RunStreamEvent.Object.coder.json(value)
                case .objectValue(let value): try OpenAI.RunStreamEvent.ObjectValue.coder.json(value)
                case .objectValueValue(let value): try OpenAI.RunStreamEvent.ObjectValueValue.coder.json(value)
                case .objectValueValueValue(let value): try OpenAI.RunStreamEvent.ObjectValueValueValue.coder.json(value)
                case .objectValueValueValueValue(let value): try OpenAI.RunStreamEvent.ObjectValueValueValueValue.coder.json(value)
                case .objectValueValueValueValueValue(let value): try OpenAI.RunStreamEvent.ObjectValueValueValueValueValue.coder.json(value)
                case .objectValueValueValueValueValueValue(let value): try OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValue.coder.json(value)
                case .objectValueValueValueValueValueValueValue(let value): try OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValue.coder.json(value)
                case .objectValueValueValueValueValueValueValueValue(let value): try OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValue.coder.json(value)
                case .objectValueValueValueValueValueValueValueValueValue(let value): try OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValueValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.Object.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunCreated
        }

        private init(event: OpenAI.RunStreamEvent.Object.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ObjectValue.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunQueued
        }

        private init(event: OpenAI.RunStreamEvent.ObjectValue.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ObjectValueValue.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunInProgress
        }

        private init(event: OpenAI.RunStreamEvent.ObjectValueValue.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ObjectValueValueValue.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunRequiresAction
        }

        private init(event: OpenAI.RunStreamEvent.ObjectValueValueValue.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ObjectValueValueValueValue.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunCompleted
        }

        private init(event: OpenAI.RunStreamEvent.ObjectValueValueValueValue.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ObjectValueValueValueValueValue.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunIncomplete
        }

        private init(event: OpenAI.RunStreamEvent.ObjectValueValueValueValueValue.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValue.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunFailed
        }

        private init(event: OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValue.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValue.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunCancelling
        }

        private init(event: OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValue.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValue.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunCancelled
        }

        private init(event: OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValue.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValueValue.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunExpired
        }

        private init(event: OpenAI.RunStreamEvent.ObjectValueValueValueValueValueValueValueValueValue.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}
