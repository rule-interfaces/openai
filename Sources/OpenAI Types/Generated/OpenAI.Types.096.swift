public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    public enum CreateEvalItem: Hashable, Sendable, JSON.Coded {
        indirect case simpleInputMessage(OpenAI.CreateEvalItem.SimpleInputMessage)
        indirect case evalItem(OpenAI.EvalItem)
        case other(JSON)
    }
}

extension OpenAI.CreateEvalItem {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["role", "content"]) {
                    do throws(JSON.Error) {
                        return .simpleInputMessage(try OpenAI.CreateEvalItem.SimpleInputMessage.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && OpenAI.has(json, ["role", "content"]) { return .evalItem(try OpenAI.EvalItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .simpleInputMessage(let value): try OpenAI.CreateEvalItem.SimpleInputMessage.coder.json(value)
                case .evalItem(let value): try OpenAI.EvalItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CreateEvalItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimpleInputMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: String

        public init(role: String, content: String) {
            self.role = role
            self.content = content
        }
    }
}
