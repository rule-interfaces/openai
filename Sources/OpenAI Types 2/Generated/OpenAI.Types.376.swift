public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDeltaStepDetailsMessageCreationObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RunStepDeltaStepDetailsMessageCreationObject.TypeValue
        public var messageCreation: OpenAI.RunStepDeltaStepDetailsMessageCreationObject.MessageCreation?

        public init(messageCreation: OpenAI.RunStepDeltaStepDetailsMessageCreationObject.MessageCreation? = nil) {
            self.messageCreation = messageCreation
            self.type = .messageCreation
        }

        private init(type: OpenAI.RunStepDeltaStepDetailsMessageCreationObject.TypeValue, messageCreation: OpenAI.RunStepDeltaStepDetailsMessageCreationObject.MessageCreation?) {
            self.type = type
            self.messageCreation = messageCreation
        }
    }
}

extension OpenAI.RunStepDeltaStepDetailsMessageCreationObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDeltaStepDetailsMessageCreationObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case messageCreation = "message_creation"
    }
}

extension OpenAI.RunStepDeltaStepDetailsMessageCreationObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageCreation: Hashable, Sendable, JSON.Coded {
        public var messageId: String?

        public init(messageId: String? = nil) {
            self.messageId = messageId
        }
    }
}
