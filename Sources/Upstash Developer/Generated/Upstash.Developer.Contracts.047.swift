public import Upstash_Developer_Types

extension Upstash.Developer {
    public struct Path: Sendable {
        package let contract: UpstashDeveloperContracts.API

        public init(_ api: UpstashDeveloperContracts.API) { contract = api }
    }
}
