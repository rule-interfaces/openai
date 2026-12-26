public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDeltaObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.RunStepDeltaObject.Object
        public var delta: OpenAI.RunStepDeltaObject.Delta

        public init(id: String, delta: OpenAI.RunStepDeltaObject.Delta) {
            self.id = id
            self.delta = delta
            self.object = .threadRunStepDelta
        }

        private init(id: String, object: OpenAI.RunStepDeltaObject.Object, delta: OpenAI.RunStepDeltaObject.Delta) {
            self.id = id
            self.object = object
            self.delta = delta
        }
    }
}

extension OpenAI.RunStepDeltaObject.Object {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDeltaObject.Delta.StepDetails {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("message_creation") {
                    return .runStepDeltaStepDetailsMessageCreationObject(try OpenAI.RunStepDeltaStepDetailsMessageCreationObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_calls") { return .runStepDeltaStepDetailsToolCallsObject(try OpenAI.RunStepDeltaStepDetailsToolCallsObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .runStepDeltaStepDetailsMessageCreationObject(let value): try OpenAI.RunStepDeltaStepDetailsMessageCreationObject.coder.json(value)
                case .runStepDeltaStepDetailsToolCallsObject(let value): try OpenAI.RunStepDeltaStepDetailsToolCallsObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RunStepDeltaObject.Delta {
    public enum StepDetails: Hashable, Sendable, JSON.Coded {
        indirect case runStepDeltaStepDetailsMessageCreationObject(OpenAI.RunStepDeltaStepDetailsMessageCreationObject)
        indirect case runStepDeltaStepDetailsToolCallsObject(OpenAI.RunStepDeltaStepDetailsToolCallsObject)
        case other(JSON)
    }
}

extension OpenAI.RunStepDeltaObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStepDelta = "thread.run.step.delta"
    }
}

extension OpenAI.RunStepDeltaObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delta: Hashable, Sendable, JSON.Coded {
        public var stepDetails: OpenAI.RunStepDeltaObject.Delta.StepDetails?

        public init(stepDetails: OpenAI.RunStepDeltaObject.Delta.StepDetails? = nil) {
            self.stepDetails = stepDetails
        }
    }
}
