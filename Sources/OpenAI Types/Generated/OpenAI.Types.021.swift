public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRun: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.EvalRun.Object
        public var id: String
        public var evalId: String
        public var status: String
        public var createdAt: Int64
        public var reportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var resultCounts: OpenAI.EvalRun.ResultCounts
        public var dataSource: OpenAI.EvalRun.DataSource
        public var model: String?
        public var name: String?
        public var perModelUsage: [OpenAI.EvalRun.PerModelUsage]?
        public var perTestingCriteriaResults: [OpenAI.EvalRun.PerTestingCriteriaResults]?
        public var metadata: [String: String]?
        public var error: OpenAI.EvalApiError?

        public init(
            id: String,
            evalId: String,
            status: String,
            createdAt: Int64,
            reportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resultCounts: OpenAI.EvalRun.ResultCounts,
            dataSource: OpenAI.EvalRun.DataSource,
            model: String? = nil,
            name: String? = nil,
            perModelUsage: [OpenAI.EvalRun.PerModelUsage]? = nil,
            perTestingCriteriaResults: [OpenAI.EvalRun.PerTestingCriteriaResults]? = nil,
            metadata: [String: String]? = nil,
            error: OpenAI.EvalApiError? = nil
        ) {
            self.id = id
            self.evalId = evalId
            self.status = status
            self.createdAt = createdAt
            self.reportUrl = reportUrl
            self.resultCounts = resultCounts
            self.dataSource = dataSource
            self.model = model
            self.name = name
            self.perModelUsage = perModelUsage
            self.perTestingCriteriaResults = perTestingCriteriaResults
            self.metadata = metadata
            self.error = error
            self.object = .evalRun
        }

        private init(
            object: OpenAI.EvalRun.Object,
            id: String,
            evalId: String,
            status: String,
            createdAt: Int64,
            reportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resultCounts: OpenAI.EvalRun.ResultCounts,
            dataSource: OpenAI.EvalRun.DataSource,
            model: String?,
            name: String?,
            perModelUsage: [OpenAI.EvalRun.PerModelUsage]?,
            perTestingCriteriaResults: [OpenAI.EvalRun.PerTestingCriteriaResults]?,
            metadata: [String: String]?,
            error: OpenAI.EvalApiError?
        ) {
            self.object = object
            self.id = id
            self.evalId = evalId
            self.status = status
            self.createdAt = createdAt
            self.reportUrl = reportUrl
            self.resultCounts = resultCounts
            self.dataSource = dataSource
            self.model = model
            self.name = name
            self.perModelUsage = perModelUsage
            self.perTestingCriteriaResults = perTestingCriteriaResults
            self.metadata = metadata
            self.error = error
        }
    }
}

extension OpenAI.EvalRun.Object {
    public var description: String { rawValue }
}

extension OpenAI.EvalRun.DataSource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("jsonl") { return .createEvalJsonlRunDataSource(try OpenAI.CreateEvalJsonlRunDataSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("completions") { return .createEvalCompletionsRunDataSource(try OpenAI.CreateEvalCompletionsRunDataSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("responses") { return .createEvalResponsesRunDataSource(try OpenAI.CreateEvalResponsesRunDataSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createEvalJsonlRunDataSource(let value): try OpenAI.CreateEvalJsonlRunDataSource.coder.json(value)
                case .createEvalCompletionsRunDataSource(let value): try OpenAI.CreateEvalCompletionsRunDataSource.coder.json(value)
                case .createEvalResponsesRunDataSource(let value): try OpenAI.CreateEvalResponsesRunDataSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.EvalRun {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evalRun = "eval.run"
    }
}

extension OpenAI.EvalRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultCounts: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var errored: Int64
        public var failed: Int64
        public var passed: Int64

        public init(total: Int64, errored: Int64, failed: Int64, passed: Int64) {
            self.total = total
            self.errored = errored
            self.failed = failed
            self.passed = passed
        }
    }
}

extension OpenAI.EvalRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerModelUsage: Hashable, Sendable, JSON.Coded {
        public var modelName: String
        public var invocationCount: Int64
        public var promptTokens: Int64
        public var completionTokens: Int64
        public var totalTokens: Int64
        public var cachedTokens: Int64

        public init(modelName: String, invocationCount: Int64, promptTokens: Int64, completionTokens: Int64, totalTokens: Int64, cachedTokens: Int64) {
            self.modelName = modelName
            self.invocationCount = invocationCount
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.totalTokens = totalTokens
            self.cachedTokens = cachedTokens
        }
    }
}

extension OpenAI.EvalRun {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerTestingCriteriaResults: Hashable, Sendable, JSON.Coded {
        public var testingCriteria: String
        public var passed: Int64
        public var failed: Int64

        public init(testingCriteria: String, passed: Int64, failed: Int64) {
            self.testingCriteria = testingCriteria
            self.passed = passed
            self.failed = failed
        }
    }
}

extension OpenAI.EvalRun {
    public enum DataSource: Hashable, Sendable, JSON.Coded {
        indirect case createEvalJsonlRunDataSource(OpenAI.CreateEvalJsonlRunDataSource)
        indirect case createEvalCompletionsRunDataSource(OpenAI.CreateEvalCompletionsRunDataSource)
        indirect case createEvalResponsesRunDataSource(OpenAI.CreateEvalResponsesRunDataSource)
        case other(JSON)
    }
}
