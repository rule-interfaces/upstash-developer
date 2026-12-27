public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Vector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Index: Index.Interface, Sendable {
        public protocol Interface {
            var stats: UpstashDeveloperContracts.API.Vector.Index.Stats { get }
            func list() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.VectorIndex]
            func create(_ request: UpstashDeveloperContracts.API.Vector.Index.Request.Create) async throws(Upstash.Developer.Failure) -> Upstash.Developer.VectorIndex
            func get(id: String) async throws(Upstash.Developer.Failure) -> Upstash.Developer.VectorIndex
            func delete(id: String) async throws(Upstash.Developer.Failure) -> String
            func rename(id: String, _ request: UpstashDeveloperContracts.API.Vector.Index.Request.Rename) async throws(Upstash.Developer.Failure) -> String
            func resetPassword(id: String) async throws(Upstash.Developer.Failure) -> String
            func setPlan(id: String, _ request: UpstashDeveloperContracts.API.Vector.Index.Request.SetPlan) async throws(Upstash.Developer.Failure) -> String
            func transfer(id: String, _ request: UpstashDeveloperContracts.API.Vector.Index.Request.Transfer) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Vector.Index: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Vector.Index.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/vector/index"
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vector/index"
        HTTP.Body.json(UpstashDeveloperContracts.API.Vector.Index.Request.Create.self)
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/vector/index/stats")
        "v2/vector/index"
        \.id
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/vector/index"
        \.id
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Rename: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vector/index"
        \.id
        "rename"
        HTTP.Body.json(UpstashDeveloperContracts.API.Vector.Index.Request.Rename.self)
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.ResetPassword: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vector/index"
        \.id
        "reset-password"
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.SetPlan: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vector/index"
        \.id
        "setplan"
        HTTP.Body.json(UpstashDeveloperContracts.API.Vector.Index.Request.SetPlan.self)
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Transfer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/vector/index"
        \.id
        "transfer"
        HTTP.Body.json(UpstashDeveloperContracts.API.Vector.Index.Request.Transfer.self)
    }
}

extension UpstashDeveloperContracts.API.Vector.Index {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Vector.Index.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var region: UpstashDeveloperContracts.API.Vector.Index.Request.Create.Region
        public var similarityFunction: UpstashDeveloperContracts.API.Vector.Index.Request.Create.SimilarityFunction
        public var dimensionCount: Double
        public var type: UpstashDeveloperContracts.API.Vector.Index.Request.Create.TypeValue?
        public var embeddingModel: UpstashDeveloperContracts.API.Vector.Index.Request.Create.EmbeddingModel?
        public var indexType: UpstashDeveloperContracts.API.Vector.Index.Request.Create.IndexType?
        public var sparseEmbeddingModel: UpstashDeveloperContracts.API.Vector.Index.Request.Create.SparseEmbeddingModel?

        public init(
            name: String,
            region: UpstashDeveloperContracts.API.Vector.Index.Request.Create.Region,
            similarityFunction: UpstashDeveloperContracts.API.Vector.Index.Request.Create.SimilarityFunction,
            dimensionCount: Double,
            type: UpstashDeveloperContracts.API.Vector.Index.Request.Create.TypeValue? = nil,
            embeddingModel: UpstashDeveloperContracts.API.Vector.Index.Request.Create.EmbeddingModel? = nil,
            indexType: UpstashDeveloperContracts.API.Vector.Index.Request.Create.IndexType? = nil,
            sparseEmbeddingModel: UpstashDeveloperContracts.API.Vector.Index.Request.Create.SparseEmbeddingModel? = nil
        ) {
            self.name = name
            self.region = region
            self.similarityFunction = similarityFunction
            self.dimensionCount = dimensionCount
            self.type = type
            self.embeddingModel = embeddingModel
            self.indexType = indexType
            self.sparseEmbeddingModel = sparseEmbeddingModel
        }
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rename: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetPlan: Hashable, Sendable, JSON.Coded {
        public var targetPlan: UpstashDeveloperContracts.API.Vector.Index.Request.SetPlan.TargetPlan

        public init(targetPlan: UpstashDeveloperContracts.API.Vector.Index.Request.SetPlan.TargetPlan) {
            self.targetPlan = targetPlan
        }
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transfer: Hashable, Sendable, JSON.Coded {
        public var targetAccount: String

        public init(targetAccount: String) {
            self.targetAccount = targetAccount
        }
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Request.Create.Region {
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

extension UpstashDeveloperContracts.API.Vector.Index.Request.Create.SimilarityFunction {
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

extension UpstashDeveloperContracts.API.Vector.Index.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "payg": .payg
            case "fixed": .fixed
            case "paid": .paid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .payg: "payg"
        case .fixed: "fixed"
        case .paid: "paid"
        case .other(let value): value
        }
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Request.Create.EmbeddingModel {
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

extension UpstashDeveloperContracts.API.Vector.Index.Request.Create.IndexType {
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

extension UpstashDeveloperContracts.API.Vector.Index.Request.Create.SparseEmbeddingModel {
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

extension UpstashDeveloperContracts.API.Vector.Index.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euWest1
        case usEast1
        case usCentral1
        case other(String)
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Request.Create {
    public enum SimilarityFunction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cosine
        case euclidean
        case dotProduct
        case other(String)
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case payg
        case fixed
        case paid
        case other(String)
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Request.Create {
    public enum EmbeddingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bgeSmallEnV15
        case bgeBaseEnV15
        case bgeLargeEnV15
        case bgeM3
        case other(String)
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Request.Create {
    public enum IndexType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dense
        case sparse
        case hybrid
        case other(String)
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Request.Create {
    public enum SparseEmbeddingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bm25
        case bgeM3
        case other(String)
    }
}

extension UpstashDeveloperContracts.API.Vector.Index.Request.SetPlan.TargetPlan {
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

extension UpstashDeveloperContracts.API.Vector.Index.Request.SetPlan {
    public enum TargetPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case payg
        case fixed
        case other(String)
    }
}
