# openai-api

OpenAI's chat completions API as a typed interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

The API description in `Tests/Fixtures/openapi.yaml` keeps its own licence, MIT (`Tests/Fixtures/LICENSE-MIT`, with `Tests/Fixtures/NOTICE.md`). Our AGPL and commercial licence cover only what we add.

## Install

- `.package(url: "https://github.com/rule-interfaces/openai-api", branch: "main")`
- `.product(name: "OpenAI", package: "openai-api")`
- `.product(name: "OpenAI HTTP Client", package: "openai-api")`
- `.product(name: "OpenAI Language Model", package: "openai-api")`
- `.product(name: "OpenAI Test Support", package: "openai-api")`

## Products

- `OpenAI` (library)
- `OpenAI HTTP Client` (library)
- `OpenAI Language Model` (library)
- `OpenAI Test Support` (library)

## Traits

- `HTTPClient`
- `LanguageModel`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### OpenAI

- `OpenAI` (enum)
- `OpenAI.API` (struct)
- `OpenAI.API.Interface` (protocol)
- `OpenAI.Chat` (enum)
- `OpenAI.Chat.API` (struct)
- `OpenAI.Chat.API.Interface` (protocol)
- `OpenAI.Chat.Completions` (struct)
- `OpenAI.Chat.Completions.Chunk` (struct)
- `OpenAI.Chat.Completions.Chunk.Choice` (struct)
- `OpenAI.Chat.Completions.Chunk.Delta` (struct)
- `OpenAI.Chat.Completions.Chunks` (struct)
- `OpenAI.Chat.Completions.Chunks.Element` (typealias)
- `OpenAI.Chat.Completions.Chunks.Failure` (typealias)
- `OpenAI.Chat.Completions.Chunks.Iterator` (struct)
- `OpenAI.Chat.Completions.Chunks.Iterator.Element` (typealias)
- `OpenAI.Chat.Completions.Chunks.Iterator.Failure` (typealias)
- `OpenAI.Chat.Completions.Completion` (struct)
- `OpenAI.Chat.Completions.Completion.Choice` (struct)
- `OpenAI.Chat.Completions.Finish` (struct)
- `OpenAI.Chat.Completions.Format` (enum)
- `OpenAI.Chat.Completions.Interface` (protocol)
- `OpenAI.Chat.Completions.Message` (enum)
- `OpenAI.Chat.Completions.Message.Assistant` (struct)
- `OpenAI.Chat.Completions.Message.Content` (enum)
- `OpenAI.Chat.Completions.Message.Content.Part` (enum)
- `OpenAI.Chat.Completions.Message.Role` (enum)
- `OpenAI.Chat.Completions.Request` (struct)
- `OpenAI.Chat.Completions.Request.Body` (struct)
- `OpenAI.Chat.Completions.Request.Body.Buffer` (typealias)
- `OpenAI.Chat.Completions.Request.Body.Failure` (typealias)
- `OpenAI.Chat.Completions.Request.Body.Input` (typealias)
- `OpenAI.Chat.Completions.Request.Body.Output` (typealias)
- `OpenAI.Chat.Completions.Stream.Event` (enum)
- `OpenAI.Chat.Completions.Stream.Options` (struct)
- `OpenAI.Chat.Completions.Tool` (struct)
- `OpenAI.Chat.Completions.Tool.Call` (struct)
- `OpenAI.Chat.Completions.Tool.Call.Delta` (struct)
- `OpenAI.Chat.Completions.Tool.Choice` (enum)
- `OpenAI.Chat.Completions.Tool.Result` (struct)
- `OpenAI.Chat.Completions.Usage` (struct)
- `OpenAI.Coder` (struct)
- `OpenAI.Coder.Buffer` (typealias)
- `OpenAI.Coder.Failure` (typealias)
- `OpenAI.Coder.Input` (typealias)
- `OpenAI.Coder.Output` (typealias)
- `OpenAI.Decode` (enum)
- `OpenAI.Decode.Error` (enum)
- `OpenAI.Document` (protocol)
- `OpenAI.Error` (struct)
- `OpenAI.Failure` (enum)
- `OpenAI.Failure.Refusal` (struct)
- `OpenAI.Failure.Refusal.Body` (typealias)
- `OpenAI.Failure.Refusal.Buffer` (typealias)
- `OpenAI.Failure.Refusal.Failure` (typealias)
- `OpenAI.Failure.Refusal.Input` (typealias)
- `OpenAI.Failure.Refusal.Output` (typealias)
- `OpenAI.Key` (struct)
- `OpenAI.Key.Error` (enum)

### OpenAI_Language_Model

- `OpenAI.Chat.Completions.Settings` (struct)

### OpenAI_Test_Support

- `OpenAI.API.Laws` (enum)

## Operations

### `OpenAI.Chat.Completions`

- `stream(_:)`: `POST /`
- `create(_:)`: `POST /`

## Laws

- `OpenAI.API.Laws.reads(_:)`
