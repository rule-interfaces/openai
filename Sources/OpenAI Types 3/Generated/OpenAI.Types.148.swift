public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MisalignmentErrorDetailsResource: Hashable, Sendable, JSON.Coded {
        public var reviewTarget: String?
        public var errorType: OpenAI.MisalignmentErrorType?
        public var detailedExplanation: String?
        public var steer: OpenAI.MisalignmentSteer?

        public init(reviewTarget: String? = nil, errorType: OpenAI.MisalignmentErrorType? = nil, detailedExplanation: String? = nil, steer: OpenAI.MisalignmentSteer? = nil) {
            self.reviewTarget = reviewTarget
            self.errorType = errorType
            self.detailedExplanation = detailedExplanation
            self.steer = steer
        }
    }
}
