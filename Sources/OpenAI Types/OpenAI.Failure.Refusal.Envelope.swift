import JSON
import JSON_Macros

extension OpenAI.Failure.Refusal {
    @Coded(keys: .snake, nulls: .omitted)
    struct Envelope: Hashable, Sendable, JSON.Coded {
        var error: OpenAI.ErrorDetail
    }
}
