public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsMessageCreationObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RunStepDetailsMessageCreationObject.TypeValue
        public var messageCreation: OpenAI.RunStepDetailsMessageCreationObject.MessageCreation

        public init(messageCreation: OpenAI.RunStepDetailsMessageCreationObject.MessageCreation) {
            self.messageCreation = messageCreation
            self.type = .messageCreation
        }

        private init(type: OpenAI.RunStepDetailsMessageCreationObject.TypeValue, messageCreation: OpenAI.RunStepDetailsMessageCreationObject.MessageCreation) {
            self.type = type
            self.messageCreation = messageCreation
        }
    }
}

extension OpenAI.RunStepDetailsMessageCreationObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDetailsMessageCreationObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case messageCreation = "message_creation"
    }
}

extension OpenAI.RunStepDetailsMessageCreationObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageCreation: Hashable, Sendable, JSON.Coded {
        public var messageId: String

        public init(messageId: String) {
            self.messageId = messageId
        }
    }
}
