public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts3.FineTuning.Alpha {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Graders: Graders.Interface, Sendable {
        public protocol Interface {
            var run: OpenAIContracts3.FineTuning.Alpha.Graders.Run { get }
            var validate: OpenAIContracts3.FineTuning.Alpha.Graders.Validate { get }
        }
    }
}

extension OpenAIContracts3.FineTuning.Alpha.Graders: HTTP.Interface {}
