#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OpenAI_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OpenAIContracts5.Organization.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts5.Organization.Get.route) }
            Self.record("OpenAIContracts5.Organization.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts5.Organization.Update.route) }
        }
    }
#endif
