public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI.API.FineTuning.Alpha {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Graders: Graders.Interface, Sendable {
        public protocol Interface {
            var run: OpenAI.API.FineTuning.Alpha.Graders.Run { get }
            var validate: OpenAI.API.FineTuning.Alpha.Graders.Validate { get }
        }
    }
}

extension OpenAI.API.FineTuning.Alpha.Graders: HTTP.Interface {}

extension OpenAI.API.FineTuning {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alpha: Alpha.Interface, Sendable {
        public protocol Interface {
            var graders: OpenAI.API.FineTuning.Alpha.Graders { get }
        }
    }
}

extension OpenAI.API.FineTuning.Alpha: HTTP.Interface {}
