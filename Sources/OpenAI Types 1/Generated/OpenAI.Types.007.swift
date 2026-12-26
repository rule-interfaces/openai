public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaBackgroundOptionsParam: Hashable, Sendable, JSON.Coded {
        public var completionWindow: OpenAI.BetaBackgroundOptionsParam.CompletionWindow?
        public var continuationId: String?

        public init(completionWindow: OpenAI.BetaBackgroundOptionsParam.CompletionWindow? = nil, continuationId: String? = nil) {
            self.completionWindow = completionWindow
            self.continuationId = continuationId
        }
    }
}

extension OpenAI.BetaBackgroundOptionsParam.CompletionWindow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "soonest": .soonest
            case "2h": ._2H
            case "8h": ._8H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .soonest: "soonest"
        case ._2H: "2h"
        case ._8H: "8h"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaBackgroundOptionsParam {
    public enum CompletionWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case soonest
        case _2H
        case _8H
        case other(String)
    }
}
