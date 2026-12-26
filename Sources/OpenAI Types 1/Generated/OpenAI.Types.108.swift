public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchToolParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ApplyPatchToolParam.TypeValue
        public var allowedCallers: [OpenAI.ApplyPatchToolParam.AllowedCallers]?

        public init(allowedCallers: [OpenAI.ApplyPatchToolParam.AllowedCallers]? = nil) {
            self.allowedCallers = allowedCallers
            self.type = .applyPatch
        }

        private init(type: OpenAI.ApplyPatchToolParam.TypeValue, allowedCallers: [OpenAI.ApplyPatchToolParam.AllowedCallers]?) {
            self.type = type
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.ApplyPatchToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ApplyPatchToolParam.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "programmatic": .programmatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .programmatic: "programmatic"
        case .other(let value): value
        }
    }
}

extension OpenAI.ApplyPatchToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatch = "apply_patch"
    }
}

extension OpenAI.ApplyPatchToolParam {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}
