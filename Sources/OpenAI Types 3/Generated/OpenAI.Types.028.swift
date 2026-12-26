public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunOutputItem: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.EvalRunOutputItem.Object
        public var id: String
        public var runId: String
        public var evalId: String
        public var createdAt: Int64
        public var status: String
        public var datasourceItemId: Int64
        public var datasourceItem: JSON
        public var results: [OpenAI.EvalRunOutputItemResult]
        public var sample: OpenAI.EvalRunOutputItem.Sample

        public init(
            id: String,
            runId: String,
            evalId: String,
            createdAt: Int64,
            status: String,
            datasourceItemId: Int64,
            datasourceItem: JSON,
            results: [OpenAI.EvalRunOutputItemResult],
            sample: OpenAI.EvalRunOutputItem.Sample
        ) {
            self.id = id
            self.runId = runId
            self.evalId = evalId
            self.createdAt = createdAt
            self.status = status
            self.datasourceItemId = datasourceItemId
            self.datasourceItem = datasourceItem
            self.results = results
            self.sample = sample
            self.object = .evalRunOutputItem
        }

        private init(
            object: OpenAI.EvalRunOutputItem.Object,
            id: String,
            runId: String,
            evalId: String,
            createdAt: Int64,
            status: String,
            datasourceItemId: Int64,
            datasourceItem: JSON,
            results: [OpenAI.EvalRunOutputItemResult],
            sample: OpenAI.EvalRunOutputItem.Sample
        ) {
            self.object = object
            self.id = id
            self.runId = runId
            self.evalId = evalId
            self.createdAt = createdAt
            self.status = status
            self.datasourceItemId = datasourceItemId
            self.datasourceItem = datasourceItem
            self.results = results
            self.sample = sample
        }
    }
}

extension OpenAI.EvalRunOutputItem.Object {
    public var description: String { rawValue }
}

extension OpenAI.EvalRunOutputItem.Sample {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: String

        public init(role: String, content: String) {
            self.role = role
            self.content = content
        }
    }
}

extension OpenAI.EvalRunOutputItem.Sample {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var role: String?
        public var content: String?

        public init(role: String? = nil, content: String? = nil) {
            self.role = role
            self.content = content
        }
    }
}

extension OpenAI.EvalRunOutputItem.Sample {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var totalTokens: Int64
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var cachedTokens: Int64

        public init(totalTokens: Int64, completionTokens: Int64, promptTokens: Int64, cachedTokens: Int64) {
            self.totalTokens = totalTokens
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.cachedTokens = cachedTokens
        }
    }
}

extension OpenAI.EvalRunOutputItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evalRunOutputItem = "eval.run.output_item"
    }
}

extension OpenAI.EvalRunOutputItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sample: Hashable, Sendable, JSON.Coded {
        public var input: [OpenAI.EvalRunOutputItem.Sample.Input]
        public var output: [OpenAI.EvalRunOutputItem.Sample.Output]
        public var finishReason: String
        public var model: String
        public var usage: OpenAI.EvalRunOutputItem.Sample.Usage
        public var temperature: Double
        public var maxCompletionTokens: Int64
        public var topP: Double
        public var seed: Int64
        public var error: OpenAI.EvalApiError?

        public init(
            input: [OpenAI.EvalRunOutputItem.Sample.Input],
            output: [OpenAI.EvalRunOutputItem.Sample.Output],
            finishReason: String,
            model: String,
            usage: OpenAI.EvalRunOutputItem.Sample.Usage,
            temperature: Double,
            maxCompletionTokens: Int64,
            topP: Double,
            seed: Int64,
            error: OpenAI.EvalApiError? = nil
        ) {
            self.input = input
            self.output = output
            self.finishReason = finishReason
            self.model = model
            self.usage = usage
            self.temperature = temperature
            self.maxCompletionTokens = maxCompletionTokens
            self.topP = topP
            self.seed = seed
            self.error = error
        }
    }
}
