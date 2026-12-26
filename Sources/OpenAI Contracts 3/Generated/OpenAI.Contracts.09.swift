public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts3.FineTuning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alpha: Alpha.Interface, Sendable {
        public protocol Interface {
            var graders: OpenAIContracts3.FineTuning.Alpha.Graders { get }
        }
    }
}

extension OpenAIContracts3.FineTuning.Alpha: HTTP.Interface {}
