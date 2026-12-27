public import Upstash_Developer_Types

extension Upstash.Developer.Path {
    public struct Search: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path {
    public var search: Upstash.Developer.Path.Search { .init(contract: contract) }
}

extension Upstash.Developer.Path.Search {
    public func list() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.SearchIndex] { try await self.contract.search.list() }

    public func create(
        name: String,
        region: UpstashDeveloperContracts.API.Search.Request.Create.Region,
        type: UpstashDeveloperContracts.API.Search.Request.Create.TypeValue
    ) async throws(Upstash.Developer.Failure) -> Upstash.Developer.SearchIndex {
        try await self.contract.search.create(UpstashDeveloperContracts.API.Search.Request.Create(name: name, region: region, type: type))
    }
}
