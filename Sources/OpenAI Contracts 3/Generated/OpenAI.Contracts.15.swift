public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FineTuning: FineTuning.Interface, Sendable {
        public protocol Interface {
            var alpha: OpenAIContracts3.FineTuning.Alpha { get }
            var checkpoints: OpenAIContracts3.FineTuning.Checkpoints { get }
            var jobs: OpenAIContracts3.FineTuning.Jobs { get }
        }
    }
}

extension OpenAIContracts3.FineTuning: HTTP.Interface {}
