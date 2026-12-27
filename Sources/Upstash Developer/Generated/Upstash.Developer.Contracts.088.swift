public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct BackupAnalysisStep: Sendable {
        package let contract: UpstashDeveloperContracts.API
        package let id: String
        package let backupid: String
    }
}

extension Upstash.Developer.Path.Redis {
    public func backupAnalysis(_ id: String, _ backupid: String) -> Upstash.Developer.Path.Redis.BackupAnalysisStep { .init(contract: contract, id: id, backupid: backupid) }
}

extension Upstash.Developer.Path.Redis.BackupAnalysisStep {
    public func get() async throws(Upstash.Developer.Failure) -> Upstash.Developer.BackupAnalysis { try await self.contract.redis.backupAnalysis.get(id: self.id, backupid: self.backupid) }

    public func update() async throws(Upstash.Developer.Failure) -> UpstashDeveloperContracts.API.Redis.BackupAnalysis.Reply.Update {
        try await self.contract.redis.backupAnalysis.update(id: self.id, backupid: self.backupid)
    }
}
