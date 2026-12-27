public import Upstash_Developer_Types

extension Upstash.Developer.Path.Vector {
    public struct Index: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Vector {
    public var index: Upstash.Developer.Path.Vector.Index { .init(contract: contract) }
}

extension Upstash.Developer.Path.Vector.Index {
    public func list() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.VectorIndex] { try await self.contract.vector.index.list() }

    public func create(
        name: String,
        region: UpstashDeveloperContracts.API.Vector.Index.Request.Create.Region,
        similarityFunction: UpstashDeveloperContracts.API.Vector.Index.Request.Create.SimilarityFunction,
        dimensionCount: Double,
        type: UpstashDeveloperContracts.API.Vector.Index.Request.Create.TypeValue? = nil,
        embeddingModel: UpstashDeveloperContracts.API.Vector.Index.Request.Create.EmbeddingModel? = nil,
        indexType: UpstashDeveloperContracts.API.Vector.Index.Request.Create.IndexType? = nil,
        sparseEmbeddingModel: UpstashDeveloperContracts.API.Vector.Index.Request.Create.SparseEmbeddingModel? = nil
    ) async throws(Upstash.Developer.Failure) -> Upstash.Developer.VectorIndex {
        try await self.contract.vector.index.create(
            UpstashDeveloperContracts.API.Vector.Index.Request.Create(
                name: name,
                region: region,
                similarityFunction: similarityFunction,
                dimensionCount: dimensionCount,
                type: type,
                embeddingModel: embeddingModel,
                indexType: indexType,
                sparseEmbeddingModel: sparseEmbeddingModel
            )
        )
    }
}
