public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMisalignmentErrorDetailsResource: Hashable, Sendable, JSON.Coded {
        public var reviewTarget: String?
        public var errorType: OpenAI.BetaMisalignmentErrorType?
        public var detailedExplanation: String?
        public var steer: OpenAI.BetaMisalignmentSteer?

        public init(reviewTarget: String? = nil, errorType: OpenAI.BetaMisalignmentErrorType? = nil, detailedExplanation: String? = nil, steer: OpenAI.BetaMisalignmentSteer? = nil) {
            self.reviewTarget = reviewTarget
            self.errorType = errorType
            self.detailedExplanation = detailedExplanation
            self.steer = steer
        }
    }
}
