public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningJobEvent: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.FineTuningJobEvent.Object
        public var id: String
        public var createdAt: Int64
        public var level: OpenAI.FineTuningJobEvent.Level
        public var message: String
        public var type: OpenAI.FineTuningJobEvent.TypeValue?
        public var data: JSON?

        public init(id: String, createdAt: Int64, level: OpenAI.FineTuningJobEvent.Level, message: String, type: OpenAI.FineTuningJobEvent.TypeValue? = nil, data: JSON? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.level = level
            self.message = message
            self.type = type
            self.data = data
            self.object = .fineTuningJobEvent
        }

        private init(
            object: OpenAI.FineTuningJobEvent.Object,
            id: String,
            createdAt: Int64,
            level: OpenAI.FineTuningJobEvent.Level,
            message: String,
            type: OpenAI.FineTuningJobEvent.TypeValue?,
            data: JSON?
        ) {
            self.object = object
            self.id = id
            self.createdAt = createdAt
            self.level = level
            self.message = message
            self.type = type
            self.data = data
        }
    }
}

extension OpenAI.FineTuningJobEvent.Object {
    public var description: String { rawValue }
}

extension OpenAI.FineTuningJobEvent.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "warn": .warn
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .warn: "warn"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension OpenAI.FineTuningJobEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "message": .message
            case "metrics": .metrics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .message: "message"
        case .metrics: "metrics"
        case .other(let value): value
        }
    }
}

extension OpenAI.FineTuningJobEvent {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fineTuningJobEvent = "fine_tuning.job.event"
    }
}

extension OpenAI.FineTuningJobEvent {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case warn
        case error
        case other(String)
    }
}

extension OpenAI.FineTuningJobEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case message
        case metrics
        case other(String)
    }
}
