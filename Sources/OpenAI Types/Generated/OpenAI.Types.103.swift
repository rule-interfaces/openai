public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    public enum RunStepStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.RunStepStreamEvent.Object)
        indirect case objectValue(OpenAI.RunStepStreamEvent.ObjectValue)
        indirect case objectValueValue(OpenAI.RunStepStreamEvent.ObjectValueValue)
        indirect case objectValueValueValue(OpenAI.RunStepStreamEvent.ObjectValueValueValue)
        indirect case objectValueValueValueValue(OpenAI.RunStepStreamEvent.ObjectValueValueValueValue)
        indirect case objectValueValueValueValueValue(OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValue(OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValueValue)
        case other(JSON)
    }
}

extension OpenAI.RunStepStreamEvent.Object.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.Object {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepCreated = "thread.run.step.created"
    }
}

extension OpenAI.RunStepStreamEvent.ObjectValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ObjectValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepInProgress = "thread.run.step.in_progress"
    }
}

extension OpenAI.RunStepStreamEvent.ObjectValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ObjectValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepDelta = "thread.run.step.delta"
    }
}

extension OpenAI.RunStepStreamEvent.ObjectValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ObjectValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepCompleted = "thread.run.step.completed"
    }
}

extension OpenAI.RunStepStreamEvent.ObjectValueValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ObjectValueValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepFailed = "thread.run.step.failed"
    }
}

extension OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepCancelled = "thread.run.step.cancelled"
    }
}

extension OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValueValue.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValueValue {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepExpired = "thread.run.step.expired"
    }
}

extension OpenAI.RunStepStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["event"] == .string("thread.run.step.created") { return .object(try OpenAI.RunStepStreamEvent.Object.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.step.in_progress") { return .objectValue(try OpenAI.RunStepStreamEvent.ObjectValue.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.step.delta") { return .objectValueValue(try OpenAI.RunStepStreamEvent.ObjectValueValue.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.step.completed") {
                    return .objectValueValueValue(try OpenAI.RunStepStreamEvent.ObjectValueValueValue.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.run.step.failed") {
                    return .objectValueValueValueValue(try OpenAI.RunStepStreamEvent.ObjectValueValueValueValue.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.run.step.cancelled") {
                    return .objectValueValueValueValueValue(try OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValue.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.run.step.expired") {
                    return .objectValueValueValueValueValueValue(try OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValueValue.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try OpenAI.RunStepStreamEvent.Object.coder.json(value)
                case .objectValue(let value): try OpenAI.RunStepStreamEvent.ObjectValue.coder.json(value)
                case .objectValueValue(let value): try OpenAI.RunStepStreamEvent.ObjectValueValue.coder.json(value)
                case .objectValueValueValue(let value): try OpenAI.RunStepStreamEvent.ObjectValueValueValue.coder.json(value)
                case .objectValueValueValueValue(let value): try OpenAI.RunStepStreamEvent.ObjectValueValueValueValue.coder.json(value)
                case .objectValueValueValueValueValue(let value): try OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValue.coder.json(value)
                case .objectValueValueValueValueValueValue(let value): try OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValueValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.Object.Event
        public var data: OpenAI.RunStepObject

        public init(data: OpenAI.RunStepObject) {
            self.data = data
            self.event = .threadRunStepCreated
        }

        private init(event: OpenAI.RunStepStreamEvent.Object.Event, data: OpenAI.RunStepObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ObjectValue.Event
        public var data: OpenAI.RunStepObject

        public init(data: OpenAI.RunStepObject) {
            self.data = data
            self.event = .threadRunStepInProgress
        }

        private init(event: OpenAI.RunStepStreamEvent.ObjectValue.Event, data: OpenAI.RunStepObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ObjectValueValue.Event
        public var data: OpenAI.RunStepDeltaObject

        public init(data: OpenAI.RunStepDeltaObject) {
            self.data = data
            self.event = .threadRunStepDelta
        }

        private init(event: OpenAI.RunStepStreamEvent.ObjectValueValue.Event, data: OpenAI.RunStepDeltaObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ObjectValueValueValue.Event
        public var data: OpenAI.RunStepObject

        public init(data: OpenAI.RunStepObject) {
            self.data = data
            self.event = .threadRunStepCompleted
        }

        private init(event: OpenAI.RunStepStreamEvent.ObjectValueValueValue.Event, data: OpenAI.RunStepObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ObjectValueValueValueValue.Event
        public var data: OpenAI.RunStepObject

        public init(data: OpenAI.RunStepObject) {
            self.data = data
            self.event = .threadRunStepFailed
        }

        private init(event: OpenAI.RunStepStreamEvent.ObjectValueValueValueValue.Event, data: OpenAI.RunStepObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValue.Event
        public var data: OpenAI.RunStepObject

        public init(data: OpenAI.RunStepObject) {
            self.data = data
            self.event = .threadRunStepCancelled
        }

        private init(event: OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValue.Event, data: OpenAI.RunStepObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValueValue.Event
        public var data: OpenAI.RunStepObject

        public init(data: OpenAI.RunStepObject) {
            self.data = data
            self.event = .threadRunStepExpired
        }

        private init(event: OpenAI.RunStepStreamEvent.ObjectValueValueValueValueValueValue.Event, data: OpenAI.RunStepObject) {
            self.event = event
            self.data = data
        }
    }
}
