public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct MoveToTeam: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var moveToTeam: Upstash.Developer.Path.Redis.MoveToTeam { .init(contract: contract) }
}

extension Upstash.Developer.Path.Redis.MoveToTeam {
    public func create(teamId: String, databaseId: String) async throws(Upstash.Developer.Failure) -> String {
        try await self.contract.redis.moveToTeam.create(UpstashDeveloperContracts.API.Redis.MoveToTeam.Request.Create(teamId: teamId, databaseId: databaseId))
    }
}
