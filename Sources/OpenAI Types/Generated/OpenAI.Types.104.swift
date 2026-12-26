public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    public enum RunStepStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case threadRunStepCreated(OpenAI.RunStepStreamEvent.ThreadRunStepCreated)
        indirect case threadRunStepInProgress(OpenAI.RunStepStreamEvent.ThreadRunStepInProgress)
        indirect case threadRunStepDelta(OpenAI.RunStepStreamEvent.ThreadRunStepDelta)
        indirect case threadRunStepCompleted(OpenAI.RunStepStreamEvent.ThreadRunStepCompleted)
        indirect case threadRunStepFailed(OpenAI.RunStepStreamEvent.ThreadRunStepFailed)
        indirect case threadRunStepCancelled(OpenAI.RunStepStreamEvent.ThreadRunStepCancelled)
        indirect case threadRunStepExpired(OpenAI.RunStepStreamEvent.ThreadRunStepExpired)
        case other(JSON)
    }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepCreated.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepCreated = "thread.run.step.created"
    }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepInProgress.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepInProgress {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepInProgress = "thread.run.step.in_progress"
    }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepDelta.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepDelta {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepDelta = "thread.run.step.delta"
    }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepCompleted.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepCompleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepCompleted = "thread.run.step.completed"
    }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepFailed.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepFailed = "thread.run.step.failed"
    }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepCancelled.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepCancelled {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepCancelled = "thread.run.step.cancelled"
    }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepExpired.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStepStreamEvent.ThreadRunStepExpired {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepExpired = "thread.run.step.expired"
    }
}

extension OpenAI.RunStepStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["event"] == .string("thread.run.step.created") { return .threadRunStepCreated(try OpenAI.RunStepStreamEvent.ThreadRunStepCreated.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.step.in_progress") {
                    return .threadRunStepInProgress(try OpenAI.RunStepStreamEvent.ThreadRunStepInProgress.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.run.step.delta") { return .threadRunStepDelta(try OpenAI.RunStepStreamEvent.ThreadRunStepDelta.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.step.completed") {
                    return .threadRunStepCompleted(try OpenAI.RunStepStreamEvent.ThreadRunStepCompleted.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.run.step.failed") { return .threadRunStepFailed(try OpenAI.RunStepStreamEvent.ThreadRunStepFailed.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.step.cancelled") {
                    return .threadRunStepCancelled(try OpenAI.RunStepStreamEvent.ThreadRunStepCancelled.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.run.step.expired") { return .threadRunStepExpired(try OpenAI.RunStepStreamEvent.ThreadRunStepExpired.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .threadRunStepCreated(let value): try OpenAI.RunStepStreamEvent.ThreadRunStepCreated.coder.json(value)
                case .threadRunStepInProgress(let value): try OpenAI.RunStepStreamEvent.ThreadRunStepInProgress.coder.json(value)
                case .threadRunStepDelta(let value): try OpenAI.RunStepStreamEvent.ThreadRunStepDelta.coder.json(value)
                case .threadRunStepCompleted(let value): try OpenAI.RunStepStreamEvent.ThreadRunStepCompleted.coder.json(value)
                case .threadRunStepFailed(let value): try OpenAI.RunStepStreamEvent.ThreadRunStepFailed.coder.json(value)
                case .threadRunStepCancelled(let value): try OpenAI.RunStepStreamEvent.ThreadRunStepCancelled.coder.json(value)
                case .threadRunStepExpired(let value): try OpenAI.RunStepStreamEvent.ThreadRunStepExpired.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunStepCreated: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ThreadRunStepCreated.Event
        public var data: OpenAI.RunStepObject

        public init(data: OpenAI.RunStepObject) {
            self.data = data
            self.event = .threadRunStepCreated
        }

        private init(event: OpenAI.RunStepStreamEvent.ThreadRunStepCreated.Event, data: OpenAI.RunStepObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunStepInProgress: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ThreadRunStepInProgress.Event
        public var data: OpenAI.RunStepObject

        public init(data: OpenAI.RunStepObject) {
            self.data = data
            self.event = .threadRunStepInProgress
        }

        private init(event: OpenAI.RunStepStreamEvent.ThreadRunStepInProgress.Event, data: OpenAI.RunStepObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunStepDelta: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ThreadRunStepDelta.Event
        public var data: OpenAI.RunStepDeltaObject

        public init(data: OpenAI.RunStepDeltaObject) {
            self.data = data
            self.event = .threadRunStepDelta
        }

        private init(event: OpenAI.RunStepStreamEvent.ThreadRunStepDelta.Event, data: OpenAI.RunStepDeltaObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunStepCompleted: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ThreadRunStepCompleted.Event
        public var data: OpenAI.RunStepObject

        public init(data: OpenAI.RunStepObject) {
            self.data = data
            self.event = .threadRunStepCompleted
        }

        private init(event: OpenAI.RunStepStreamEvent.ThreadRunStepCompleted.Event, data: OpenAI.RunStepObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunStepFailed: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ThreadRunStepFailed.Event
        public var data: OpenAI.RunStepObject

        public init(data: OpenAI.RunStepObject) {
            self.data = data
            self.event = .threadRunStepFailed
        }

        private init(event: OpenAI.RunStepStreamEvent.ThreadRunStepFailed.Event, data: OpenAI.RunStepObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunStepCancelled: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ThreadRunStepCancelled.Event
        public var data: OpenAI.RunStepObject

        public init(data: OpenAI.RunStepObject) {
            self.data = data
            self.event = .threadRunStepCancelled
        }

        private init(event: OpenAI.RunStepStreamEvent.ThreadRunStepCancelled.Event, data: OpenAI.RunStepObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStepStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunStepExpired: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStepStreamEvent.ThreadRunStepExpired.Event
        public var data: OpenAI.RunStepObject

        public init(data: OpenAI.RunStepObject) {
            self.data = data
            self.event = .threadRunStepExpired
        }

        private init(event: OpenAI.RunStepStreamEvent.ThreadRunStepExpired.Event, data: OpenAI.RunStepObject) {
            self.event = event
            self.data = data
        }
    }
}
