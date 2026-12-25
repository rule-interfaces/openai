public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputContentParamInputImage: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: String

        public init(type: String, imageUrl: String) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentResourceInputText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentResourceInputImage: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: String

        public init(type: String, imageUrl: String) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentResourceOutputText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserAuthenticationFieldResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String
        public var type: String
        public var required: Bool

        public init(id: String, label: String, type: String, required: Bool) {
            self.id = id
            self.label = label
            self.type = type
            self.required = required
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserAuthenticationOptionResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String
        public var fieldIds: [String]

        public init(id: String, label: String, fieldIds: [String]) {
            self.id = id
            self.label = label
            self.fieldIds = fieldIds
        }
    }
}
