public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QStashUser: Hashable, Sendable, JSON.Coded {
        public var customerId: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var token: String?
        public var readOnlyToken: String?
        public var hasNextToken: Bool?
        public var active: Bool?
        public var state: String?
        public var modifyingState: String?
        public var lastPlanUpgradeTime: Int64?
        public var maxMessageSize: Int64?
        public var maxRequestsPerDay: Int64?
        public var maxRequestsPerDayHard: Int64?
        public var maxEndpointsPerTopic: Int64?
        public var maxRequestsPerSecond: Int64?
        public var maxDlqSize: Int64?
        public var maxRetries: Int64?
        public var maxTopics: Int64?
        public var maxSchedules: Int64?
        public var maxEventsSize: Int64?
        public var maxDlqRetentionTimeMilis: Int64?
        public var maxDelay: Int64?
        public var maxParallelism: Int64?
        public var maxGlobalParallelism: Int64?
        public var maxQueues: Int64?
        public var maxBandwidthPerSecond: Int64?
        public var prodPackEnabled: Bool?
        public var prometheusEnabled: Upstash.Developer.QStashUser.PrometheusEnabled?
        public var timeout: Int64?
        public var type: Upstash.Developer.QStashUser.TypeValue?
        public var region: Upstash.Developer.QStashUser.Region?
        public var reservedType: String?
        public var reservedPrice: Int64?
        public var createdBy: String?
        public var creationTime: Int64?
        public var deletionTime: Int64?
        public var budget: Int64?
        public var enterprise: Upstash.Developer.QStashUser.Enterprise?

        public init(
            customerId: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            token: String? = nil,
            readOnlyToken: String? = nil,
            hasNextToken: Bool? = nil,
            active: Bool? = nil,
            state: String? = nil,
            modifyingState: String? = nil,
            lastPlanUpgradeTime: Int64? = nil,
            maxMessageSize: Int64? = nil,
            maxRequestsPerDay: Int64? = nil,
            maxRequestsPerDayHard: Int64? = nil,
            maxEndpointsPerTopic: Int64? = nil,
            maxRequestsPerSecond: Int64? = nil,
            maxDlqSize: Int64? = nil,
            maxRetries: Int64? = nil,
            maxTopics: Int64? = nil,
            maxSchedules: Int64? = nil,
            maxEventsSize: Int64? = nil,
            maxDlqRetentionTimeMilis: Int64? = nil,
            maxDelay: Int64? = nil,
            maxParallelism: Int64? = nil,
            maxGlobalParallelism: Int64? = nil,
            maxQueues: Int64? = nil,
            maxBandwidthPerSecond: Int64? = nil,
            prodPackEnabled: Bool? = nil,
            prometheusEnabled: Upstash.Developer.QStashUser.PrometheusEnabled? = nil,
            timeout: Int64? = nil,
            type: Upstash.Developer.QStashUser.TypeValue? = nil,
            region: Upstash.Developer.QStashUser.Region? = nil,
            reservedType: String? = nil,
            reservedPrice: Int64? = nil,
            createdBy: String? = nil,
            creationTime: Int64? = nil,
            deletionTime: Int64? = nil,
            budget: Int64? = nil,
            enterprise: Upstash.Developer.QStashUser.Enterprise? = nil
        ) {
            self.customerId = customerId
            self.id = id
            self.token = token
            self.readOnlyToken = readOnlyToken
            self.hasNextToken = hasNextToken
            self.active = active
            self.state = state
            self.modifyingState = modifyingState
            self.lastPlanUpgradeTime = lastPlanUpgradeTime
            self.maxMessageSize = maxMessageSize
            self.maxRequestsPerDay = maxRequestsPerDay
            self.maxRequestsPerDayHard = maxRequestsPerDayHard
            self.maxEndpointsPerTopic = maxEndpointsPerTopic
            self.maxRequestsPerSecond = maxRequestsPerSecond
            self.maxDlqSize = maxDlqSize
            self.maxRetries = maxRetries
            self.maxTopics = maxTopics
            self.maxSchedules = maxSchedules
            self.maxEventsSize = maxEventsSize
            self.maxDlqRetentionTimeMilis = maxDlqRetentionTimeMilis
            self.maxDelay = maxDelay
            self.maxParallelism = maxParallelism
            self.maxGlobalParallelism = maxGlobalParallelism
            self.maxQueues = maxQueues
            self.maxBandwidthPerSecond = maxBandwidthPerSecond
            self.prodPackEnabled = prodPackEnabled
            self.prometheusEnabled = prometheusEnabled
            self.timeout = timeout
            self.type = type
            self.region = region
            self.reservedType = reservedType
            self.reservedPrice = reservedPrice
            self.createdBy = createdBy
            self.creationTime = creationTime
            self.deletionTime = deletionTime
            self.budget = budget
            self.enterprise = enterprise
        }
    }
}

extension Upstash.Developer.QStashUser.PrometheusEnabled {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.QStashUser.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free": .free
            case "paid": .paid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "free"
        case .paid: "paid"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.QStashUser.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu-central-1": .euCentral1
            case "us-east-1": .usEast1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .euCentral1: "eu-central-1"
        case .usEast1: "us-east-1"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.QStashUser {
    public enum PrometheusEnabled: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Upstash.Developer.QStashUser {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case paid
        case other(String)
    }
}

extension Upstash.Developer.QStashUser {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euCentral1
        case usEast1
        case other(String)
    }
}

extension Upstash.Developer.QStashUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enterprise: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
