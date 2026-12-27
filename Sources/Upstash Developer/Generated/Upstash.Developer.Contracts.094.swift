public import Upstash_Developer_Types

extension Upstash.Developer.Path {
    public struct Auditlogs: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path {
    public var auditlogs: Upstash.Developer.Path.Auditlogs { .init(contract: contract) }
}

extension Upstash.Developer.Path.Auditlogs {
    public func list() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.AuditLog] { try await self.contract.auditlogs.list() }
}
