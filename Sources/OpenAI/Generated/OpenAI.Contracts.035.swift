public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FineTuning: FineTuning.Interface, Sendable {
        public protocol Interface {
            var alpha: OpenAI.API.FineTuning.Alpha { get }
            var checkpoints: OpenAI.API.FineTuning.Checkpoints { get }
            var jobs: OpenAI.API.FineTuning.Jobs { get }
        }
    }
}

extension OpenAI.API.FineTuning: HTTP.Interface {}
