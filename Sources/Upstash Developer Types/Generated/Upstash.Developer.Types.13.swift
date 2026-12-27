public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchIndex: Hashable, Sendable, JSON.Coded {
        public var customerId: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var endpoint: String?
        public var type: Upstash.Developer.SearchIndex.TypeValue?
        public var region: Upstash.Developer.SearchIndex.Region?
        public var vercelEmail: String?
        public var token: String?
        public var readOnlyToken: String?
        public var maxVectorCount: Int64?
        public var maxMonthlyReranks: Int64?
        public var maxDailyUpdates: Int64?
        public var maxDailyQueries: Int64?
        public var maxMonthlyBandwidth: Int64?
        public var maxWritesPerSecond: Int64?
        public var maxQueryPerSecond: Int64?
        public var maxReadsPerRequest: Int64?
        public var maxWritesPerRequest: Int64?
        public var creationTime: Int64?
        public var inputEnrichmentEnabled: Bool?
        public var throughputVector: [Upstash.Developer.TimeSeriesData]?

        public init(
            customerId: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            endpoint: String? = nil,
            type: Upstash.Developer.SearchIndex.TypeValue? = nil,
            region: Upstash.Developer.SearchIndex.Region? = nil,
            vercelEmail: String? = nil,
            token: String? = nil,
            readOnlyToken: String? = nil,
            maxVectorCount: Int64? = nil,
            maxMonthlyReranks: Int64? = nil,
            maxDailyUpdates: Int64? = nil,
            maxDailyQueries: Int64? = nil,
            maxMonthlyBandwidth: Int64? = nil,
            maxWritesPerSecond: Int64? = nil,
            maxQueryPerSecond: Int64? = nil,
            maxReadsPerRequest: Int64? = nil,
            maxWritesPerRequest: Int64? = nil,
            creationTime: Int64? = nil,
            inputEnrichmentEnabled: Bool? = nil,
            throughputVector: [Upstash.Developer.TimeSeriesData]? = nil
        ) {
            self.customerId = customerId
            self.id = id
            self.name = name
            self.endpoint = endpoint
            self.type = type
            self.region = region
            self.vercelEmail = vercelEmail
            self.token = token
            self.readOnlyToken = readOnlyToken
            self.maxVectorCount = maxVectorCount
            self.maxMonthlyReranks = maxMonthlyReranks
            self.maxDailyUpdates = maxDailyUpdates
            self.maxDailyQueries = maxDailyQueries
            self.maxMonthlyBandwidth = maxMonthlyBandwidth
            self.maxWritesPerSecond = maxWritesPerSecond
            self.maxQueryPerSecond = maxQueryPerSecond
            self.maxReadsPerRequest = maxReadsPerRequest
            self.maxWritesPerRequest = maxWritesPerRequest
            self.creationTime = creationTime
            self.inputEnrichmentEnabled = inputEnrichmentEnabled
            self.throughputVector = throughputVector
        }
    }
}

extension Upstash.Developer.SearchIndex.TypeValue {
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

extension Upstash.Developer.SearchIndex.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu-west-1": .euWest1
            case "us-central1": .usCentral1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .euWest1: "eu-west-1"
        case .usCentral1: "us-central1"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.SearchIndex {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case payg
        case fixed
        case other(String)
    }
}

extension Upstash.Developer.SearchIndex {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euWest1
        case usCentral1
        case other(String)
    }
}
