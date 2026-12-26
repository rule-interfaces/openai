public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts3.FineTuning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Checkpoints: Checkpoints.Interface, Sendable {
        public protocol Interface {
            var permissions: OpenAIContracts3.FineTuning.Checkpoints.Permissions { get }
        }
    }
}

extension OpenAIContracts3.FineTuning.Checkpoints: HTTP.Interface {}
