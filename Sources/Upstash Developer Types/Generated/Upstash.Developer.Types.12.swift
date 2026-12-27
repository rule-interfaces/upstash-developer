public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorIndex: Hashable, Sendable, JSON.Coded {
        public var customerId: String?
        public var id: String?
        public var name: String?
        public var similarityFunction: Upstash.Developer.VectorIndex.SimilarityFunction?
        public var dimensionCount: Double?
        public var embeddingModel: Upstash.Developer.VectorIndex.EmbeddingModel?
        public var sparseEmbeddingModel: Upstash.Developer.VectorIndex.SparseEmbeddingModel?
        public var endpoint: String?
        public var token: String?
        public var readOnlyToken: String?
        public var type: Upstash.Developer.VectorIndex.TypeValue?
        public var region: Upstash.Developer.VectorIndex.Region?
        public var maxVectorCount: Double?
        public var maxDailyUpdates: Double?
        public var maxDailyQueries: Double?
        public var maxMonthlyBandwidth: Double?
        public var maxWritesPerSecond: Double?
        public var maxQueryPerSecond: Double?
        public var maxReadsPerRequest: Double?
        public var maxWritesPerRequest: Double?
        public var maxTotalMetadataSize: Double?
        public var reservedPrice: Double?
        public var creationTime: Double?
        public var indexType: Upstash.Developer.VectorIndex.IndexType?
        public var throughputVector: [Upstash.Developer.TimeSeriesData]?

        public init(
            customerId: String? = nil,
            id: String? = nil,
            name: String? = nil,
            similarityFunction: Upstash.Developer.VectorIndex.SimilarityFunction? = nil,
            dimensionCount: Double? = nil,
            embeddingModel: Upstash.Developer.VectorIndex.EmbeddingModel? = nil,
            sparseEmbeddingModel: Upstash.Developer.VectorIndex.SparseEmbeddingModel? = nil,
            endpoint: String? = nil,
            token: String? = nil,
            readOnlyToken: String? = nil,
            type: Upstash.Developer.VectorIndex.TypeValue? = nil,
            region: Upstash.Developer.VectorIndex.Region? = nil,
            maxVectorCount: Double? = nil,
            maxDailyUpdates: Double? = nil,
            maxDailyQueries: Double? = nil,
            maxMonthlyBandwidth: Double? = nil,
            maxWritesPerSecond: Double? = nil,
            maxQueryPerSecond: Double? = nil,
            maxReadsPerRequest: Double? = nil,
            maxWritesPerRequest: Double? = nil,
            maxTotalMetadataSize: Double? = nil,
            reservedPrice: Double? = nil,
            creationTime: Double? = nil,
            indexType: Upstash.Developer.VectorIndex.IndexType? = nil,
            throughputVector: [Upstash.Developer.TimeSeriesData]? = nil
        ) {
            self.customerId = customerId
            self.id = id
            self.name = name
            self.similarityFunction = similarityFunction
            self.dimensionCount = dimensionCount
            self.embeddingModel = embeddingModel
            self.sparseEmbeddingModel = sparseEmbeddingModel
            self.endpoint = endpoint
            self.token = token
            self.readOnlyToken = readOnlyToken
            self.type = type
            self.region = region
            self.maxVectorCount = maxVectorCount
            self.maxDailyUpdates = maxDailyUpdates
            self.maxDailyQueries = maxDailyQueries
            self.maxMonthlyBandwidth = maxMonthlyBandwidth
            self.maxWritesPerSecond = maxWritesPerSecond
            self.maxQueryPerSecond = maxQueryPerSecond
            self.maxReadsPerRequest = maxReadsPerRequest
            self.maxWritesPerRequest = maxWritesPerRequest
            self.maxTotalMetadataSize = maxTotalMetadataSize
            self.reservedPrice = reservedPrice
            self.creationTime = creationTime
            self.indexType = indexType
            self.throughputVector = throughputVector
        }
    }
}

extension Upstash.Developer.VectorIndex.SimilarityFunction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COSINE": .cosine
            case "EUCLIDEAN": .euclidean
            case "DOT_PRODUCT": .dotProduct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cosine: "COSINE"
        case .euclidean: "EUCLIDEAN"
        case .dotProduct: "DOT_PRODUCT"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.VectorIndex.EmbeddingModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BGE_SMALL_EN_V1_5": .bgeSmallEnV15
            case "BGE_BASE_EN_V1_5": .bgeBaseEnV15
            case "BGE_LARGE_EN_V1_5": .bgeLargeEnV15
            case "BGE_M3": .bgeM3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bgeSmallEnV15: "BGE_SMALL_EN_V1_5"
        case .bgeBaseEnV15: "BGE_BASE_EN_V1_5"
        case .bgeLargeEnV15: "BGE_LARGE_EN_V1_5"
        case .bgeM3: "BGE_M3"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.VectorIndex.SparseEmbeddingModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BM25": .bm25
            case "BGE_M3": .bgeM3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bm25: "BM25"
        case .bgeM3: "BGE_M3"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.VectorIndex.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free": .free
            case "payg": .payg
            case "fixed": .fixed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "free"
        case .payg: "payg"
        case .fixed: "fixed"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.VectorIndex.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu-west-1": .euWest1
            case "us-east-1": .usEast1
            case "us-central1": .usCentral1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .euWest1: "eu-west-1"
        case .usEast1: "us-east-1"
        case .usCentral1: "us-central1"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.VectorIndex.IndexType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DENSE": .dense
            case "SPARSE": .sparse
            case "HYBRID": .hybrid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dense: "DENSE"
        case .sparse: "SPARSE"
        case .hybrid: "HYBRID"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.VectorIndex {
    public enum SimilarityFunction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case euclidean
        case dotProduct
        case other(String)
    }
}

extension Upstash.Developer.VectorIndex {
    public enum EmbeddingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bgeSmallEnV15
        case bgeBaseEnV15
        case bgeLargeEnV15
        case bgeM3
        case other(String)
    }
}

extension Upstash.Developer.VectorIndex {
    public enum SparseEmbeddingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bm25
        case bgeM3
        case other(String)
    }
}

extension Upstash.Developer.VectorIndex {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case payg
        case fixed
        case other(String)
    }
}

extension Upstash.Developer.VectorIndex {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euWest1
        case usEast1
        case usCentral1
        case other(String)
    }
}

extension Upstash.Developer.VectorIndex {
    public enum IndexType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dense
        case sparse
        case hybrid
        case other(String)
    }
}
