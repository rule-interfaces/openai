public import JSON
public import JSON_Macros

extension OpenAI {
    public enum HostedEnvironmentFileResource: Hashable, Sendable, JSON.Coded {
        indirect case hostedEnvironmentFileResourceFileId(OpenAI.HostedEnvironmentFileResourceFileId)
        indirect case hostedEnvironmentFileResourceInline(OpenAI.HostedEnvironmentFileResourceInline)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("file_id") { return .hostedEnvironmentFileResourceFileId(try OpenAI.HostedEnvironmentFileResourceFileId.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("inline") { return .hostedEnvironmentFileResourceInline(try OpenAI.HostedEnvironmentFileResourceInline.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .hostedEnvironmentFileResourceFileId(let value): try OpenAI.HostedEnvironmentFileResourceFileId.coder.json(value)
                    case .hostedEnvironmentFileResourceInline(let value): try OpenAI.HostedEnvironmentFileResourceInline.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    public enum HostedSkillResource: Hashable, Sendable, JSON.Coded {
        indirect case hostedSkillResourceSkillReference(OpenAI.HostedSkillResourceSkillReference)
        indirect case hostedSkillResourceInline(OpenAI.HostedSkillResourceInline)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("skill_reference") { return .hostedSkillResourceSkillReference(try OpenAI.HostedSkillResourceSkillReference.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("inline") { return .hostedSkillResourceInline(try OpenAI.HostedSkillResourceInline.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .hostedSkillResourceSkillReference(let value): try OpenAI.HostedSkillResourceSkillReference.coder.json(value)
                    case .hostedSkillResourceInline(let value): try OpenAI.HostedSkillResourceInline.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemoryNoteMetadataResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var path: String
        public var revision: Int64
        public var createdAt: Int64
        public var updatedAt: Int64

        public init(id: String, path: String, revision: Int64, createdAt: Int64, updatedAt: Int64) {
            self.id = id
            self.path = path
            self.revision = revision
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
