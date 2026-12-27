public import Upstash_Developer_Types

extension Upstash.Developer.Path.Redis {
    public struct Database: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Redis {
    public var database: Upstash.Developer.Path.Redis.Database { .init(contract: contract) }
}

extension Upstash.Developer.Path.Redis.Database {
    public func create(
        databaseName: String,
        platform: UpstashDeveloperContracts.API.Redis.Database.Request.Create.Platform,
        primaryRegion: UpstashDeveloperContracts.API.Redis.Database.Request.Create.PrimaryRegion,
        readRegions: [UpstashDeveloperContracts.API.Redis.Database.Request.Create.ReadRegions]? = nil,
        plan: UpstashDeveloperContracts.API.Redis.Database.Request.Create.Plan? = nil,
        budget: Int64? = nil,
        eviction: Bool? = nil,
        tls: Bool? = nil
    ) async throws(Upstash.Developer.Failure) -> Upstash.Developer.Database {
        try await self.contract.redis.database.create(
            UpstashDeveloperContracts.API.Redis.Database.Request.Create(
                databaseName: databaseName,
                platform: platform,
                primaryRegion: primaryRegion,
                readRegions: readRegions,
                plan: plan,
                budget: budget,
                eviction: eviction,
                tls: tls
            )
        )
    }
}
