public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    public enum RunStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case threadRunCreated(OpenAI.RunStreamEvent.ThreadRunCreated)
        indirect case threadRunQueued(OpenAI.RunStreamEvent.ThreadRunQueued)
        indirect case threadRunInProgress(OpenAI.RunStreamEvent.ThreadRunInProgress)
        indirect case threadRunRequiresAction(OpenAI.RunStreamEvent.ThreadRunRequiresAction)
        indirect case threadRunCompleted(OpenAI.RunStreamEvent.ThreadRunCompleted)
        indirect case threadRunIncomplete(OpenAI.RunStreamEvent.ThreadRunIncomplete)
        indirect case threadRunFailed(OpenAI.RunStreamEvent.ThreadRunFailed)
        indirect case threadRunCancelling(OpenAI.RunStreamEvent.ThreadRunCancelling)
        indirect case threadRunCancelled(OpenAI.RunStreamEvent.ThreadRunCancelled)
        indirect case threadRunExpired(OpenAI.RunStreamEvent.ThreadRunExpired)
        case other(JSON)
    }
}

extension OpenAI.RunStreamEvent.ThreadRunCreated.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ThreadRunCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunCreated = "thread.run.created"
    }
}

extension OpenAI.RunStreamEvent.ThreadRunQueued.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ThreadRunQueued {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunQueued = "thread.run.queued"
    }
}

extension OpenAI.RunStreamEvent.ThreadRunInProgress.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ThreadRunInProgress {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunInProgress = "thread.run.in_progress"
    }
}

extension OpenAI.RunStreamEvent.ThreadRunRequiresAction.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ThreadRunRequiresAction {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunRequiresAction = "thread.run.requires_action"
    }
}

extension OpenAI.RunStreamEvent.ThreadRunCompleted.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ThreadRunCompleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunCompleted = "thread.run.completed"
    }
}

extension OpenAI.RunStreamEvent.ThreadRunIncomplete.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ThreadRunIncomplete {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunIncomplete = "thread.run.incomplete"
    }
}

extension OpenAI.RunStreamEvent.ThreadRunFailed.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ThreadRunFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunFailed = "thread.run.failed"
    }
}

extension OpenAI.RunStreamEvent.ThreadRunCancelling.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ThreadRunCancelling {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunCancelling = "thread.run.cancelling"
    }
}

extension OpenAI.RunStreamEvent.ThreadRunCancelled.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ThreadRunCancelled {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunCancelled = "thread.run.cancelled"
    }
}

extension OpenAI.RunStreamEvent.ThreadRunExpired.Event {
    public var description: String { rawValue }
}

extension OpenAI.RunStreamEvent.ThreadRunExpired {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunExpired = "thread.run.expired"
    }
}

extension OpenAI.RunStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["event"] == .string("thread.run.created") { return .threadRunCreated(try OpenAI.RunStreamEvent.ThreadRunCreated.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.queued") { return .threadRunQueued(try OpenAI.RunStreamEvent.ThreadRunQueued.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.in_progress") { return .threadRunInProgress(try OpenAI.RunStreamEvent.ThreadRunInProgress.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.requires_action") {
                    return .threadRunRequiresAction(try OpenAI.RunStreamEvent.ThreadRunRequiresAction.coder.parse(json: json))
                }
                if json.isObject && json["event"] == .string("thread.run.completed") { return .threadRunCompleted(try OpenAI.RunStreamEvent.ThreadRunCompleted.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.incomplete") { return .threadRunIncomplete(try OpenAI.RunStreamEvent.ThreadRunIncomplete.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.failed") { return .threadRunFailed(try OpenAI.RunStreamEvent.ThreadRunFailed.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.cancelling") { return .threadRunCancelling(try OpenAI.RunStreamEvent.ThreadRunCancelling.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.cancelled") { return .threadRunCancelled(try OpenAI.RunStreamEvent.ThreadRunCancelled.coder.parse(json: json)) }
                if json.isObject && json["event"] == .string("thread.run.expired") { return .threadRunExpired(try OpenAI.RunStreamEvent.ThreadRunExpired.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .threadRunCreated(let value): try OpenAI.RunStreamEvent.ThreadRunCreated.coder.json(value)
                case .threadRunQueued(let value): try OpenAI.RunStreamEvent.ThreadRunQueued.coder.json(value)
                case .threadRunInProgress(let value): try OpenAI.RunStreamEvent.ThreadRunInProgress.coder.json(value)
                case .threadRunRequiresAction(let value): try OpenAI.RunStreamEvent.ThreadRunRequiresAction.coder.json(value)
                case .threadRunCompleted(let value): try OpenAI.RunStreamEvent.ThreadRunCompleted.coder.json(value)
                case .threadRunIncomplete(let value): try OpenAI.RunStreamEvent.ThreadRunIncomplete.coder.json(value)
                case .threadRunFailed(let value): try OpenAI.RunStreamEvent.ThreadRunFailed.coder.json(value)
                case .threadRunCancelling(let value): try OpenAI.RunStreamEvent.ThreadRunCancelling.coder.json(value)
                case .threadRunCancelled(let value): try OpenAI.RunStreamEvent.ThreadRunCancelled.coder.json(value)
                case .threadRunExpired(let value): try OpenAI.RunStreamEvent.ThreadRunExpired.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunCreated: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ThreadRunCreated.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunCreated
        }

        private init(event: OpenAI.RunStreamEvent.ThreadRunCreated.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunQueued: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ThreadRunQueued.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunQueued
        }

        private init(event: OpenAI.RunStreamEvent.ThreadRunQueued.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunInProgress: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ThreadRunInProgress.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunInProgress
        }

        private init(event: OpenAI.RunStreamEvent.ThreadRunInProgress.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunRequiresAction: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ThreadRunRequiresAction.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunRequiresAction
        }

        private init(event: OpenAI.RunStreamEvent.ThreadRunRequiresAction.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunCompleted: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ThreadRunCompleted.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunCompleted
        }

        private init(event: OpenAI.RunStreamEvent.ThreadRunCompleted.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunIncomplete: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ThreadRunIncomplete.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunIncomplete
        }

        private init(event: OpenAI.RunStreamEvent.ThreadRunIncomplete.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunFailed: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ThreadRunFailed.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunFailed
        }

        private init(event: OpenAI.RunStreamEvent.ThreadRunFailed.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunCancelling: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ThreadRunCancelling.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunCancelling
        }

        private init(event: OpenAI.RunStreamEvent.ThreadRunCancelling.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunCancelled: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ThreadRunCancelled.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunCancelled
        }

        private init(event: OpenAI.RunStreamEvent.ThreadRunCancelled.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}

extension OpenAI.RunStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadRunExpired: Hashable, Sendable, JSON.Coded {
        public let event: OpenAI.RunStreamEvent.ThreadRunExpired.Event
        public var data: OpenAI.RunObject

        public init(data: OpenAI.RunObject) {
            self.data = data
            self.event = .threadRunExpired
        }

        private init(event: OpenAI.RunStreamEvent.ThreadRunExpired.Event, data: OpenAI.RunObject) {
            self.event = event
            self.data = data
        }
    }
}
