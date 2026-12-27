import Coder_Macros
public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Database: Hashable, Sendable, JSON.Coded {
        public var databaseId: String?
        public var databaseName: String?
        public var databaseType: String?
        public var region: String?
        public var port: Int64?
        public var creationTime: Int64?
        public var state: Upstash.Developer.Database.State?
        public var endpoint: String?
        public var restToken: String?
        public var readOnlyRestToken: String?
        public var password: String?
        public var tls: Bool?
        public var dbDailyBandwidthLimit: Int64?
        public var dbMaxClients: Int64?
        public var dbMaxRequestSize: Int64?
        public var dbDiskThreshold: Int64?
        public var dbMaxEntrySize: Int64?
        public var dbMemoryThreshold: Int64?
        public var dbMaxCommandsPerSecond: Int64?
        public var dbRequestLimit: Int64?
        public var type: Upstash.Developer.Database.TypeValue?
        public var budget: Int64?
        public var primaryRegion: Upstash.Developer.Database.PrimaryRegion?
        public var primaryMembers: [String]?
        public var allMembers: [String]?
        public var eviction: Bool?
        public var autoUpgrade: Bool?
        public var consistent: Bool?
        public var modifyingState: String?
        public var dbResourceSize: Upstash.Developer.Database.DbResourceSize?
        public var dbType: Upstash.Developer.Database.DbType?
        public var dbConnIdleTimeout: Int64?
        public var dbLuaTimeout: Int64?
        public var dbLuaCreditsPerMin: Int64?
        public var dbStoreMaxIdle: Int64?
        public var dbMaxLoadsPerSec: Int64?
        public var dbAclEnabled: Upstash.Developer.Database.DbAclEnabled?
        public var dbAclDefaultUserStatus: Upstash.Developer.Database.DbAclDefaultUserStatus?
        public var dbEviction: Bool?
        public var lastPlanUpgradeTime: Int64?
        public var replicas: Int64?
        public var userEmail: String?
        public var dailyBackupEnabled: Bool?
        public var readRegions: [String]?
        @Named("securityAddons")
        public var securityAddons: Upstash.Developer.Database.SecurityAddons?
        public var prometheusEnabled: Upstash.Developer.Database.PrometheusEnabled?
        public var prodPackEnabled: Bool?

        public init(
            databaseId: String? = nil,
            databaseName: String? = nil,
            databaseType: String? = nil,
            region: String? = nil,
            port: Int64? = nil,
            creationTime: Int64? = nil,
            state: Upstash.Developer.Database.State? = nil,
            endpoint: String? = nil,
            restToken: String? = nil,
            readOnlyRestToken: String? = nil,
            password: String? = nil,
            tls: Bool? = nil,
            dbDailyBandwidthLimit: Int64? = nil,
            dbMaxClients: Int64? = nil,
            dbMaxRequestSize: Int64? = nil,
            dbDiskThreshold: Int64? = nil,
            dbMaxEntrySize: Int64? = nil,
            dbMemoryThreshold: Int64? = nil,
            dbMaxCommandsPerSecond: Int64? = nil,
            dbRequestLimit: Int64? = nil,
            type: Upstash.Developer.Database.TypeValue? = nil,
            budget: Int64? = nil,
            primaryRegion: Upstash.Developer.Database.PrimaryRegion? = nil,
            primaryMembers: [String]? = nil,
            allMembers: [String]? = nil,
            eviction: Bool? = nil,
            autoUpgrade: Bool? = nil,
            consistent: Bool? = nil,
            modifyingState: String? = nil,
            dbResourceSize: Upstash.Developer.Database.DbResourceSize? = nil,
            dbType: Upstash.Developer.Database.DbType? = nil,
            dbConnIdleTimeout: Int64? = nil,
            dbLuaTimeout: Int64? = nil,
            dbLuaCreditsPerMin: Int64? = nil,
            dbStoreMaxIdle: Int64? = nil,
            dbMaxLoadsPerSec: Int64? = nil,
            dbAclEnabled: Upstash.Developer.Database.DbAclEnabled? = nil,
            dbAclDefaultUserStatus: Upstash.Developer.Database.DbAclDefaultUserStatus? = nil,
            dbEviction: Bool? = nil,
            lastPlanUpgradeTime: Int64? = nil,
            replicas: Int64? = nil,
            userEmail: String? = nil,
            dailyBackupEnabled: Bool? = nil,
            readRegions: [String]? = nil,
            securityAddons: Upstash.Developer.Database.SecurityAddons? = nil,
            prometheusEnabled: Upstash.Developer.Database.PrometheusEnabled? = nil,
            prodPackEnabled: Bool? = nil
        ) {
            self.databaseId = databaseId
            self.databaseName = databaseName
            self.databaseType = databaseType
            self.region = region
            self.port = port
            self.creationTime = creationTime
            self.state = state
            self.endpoint = endpoint
            self.restToken = restToken
            self.readOnlyRestToken = readOnlyRestToken
            self.password = password
            self.tls = tls
            self.dbDailyBandwidthLimit = dbDailyBandwidthLimit
            self.dbMaxClients = dbMaxClients
            self.dbMaxRequestSize = dbMaxRequestSize
            self.dbDiskThreshold = dbDiskThreshold
            self.dbMaxEntrySize = dbMaxEntrySize
            self.dbMemoryThreshold = dbMemoryThreshold
            self.dbMaxCommandsPerSecond = dbMaxCommandsPerSecond
            self.dbRequestLimit = dbRequestLimit
            self.type = type
            self.budget = budget
            self.primaryRegion = primaryRegion
            self.primaryMembers = primaryMembers
            self.allMembers = allMembers
            self.eviction = eviction
            self.autoUpgrade = autoUpgrade
            self.consistent = consistent
            self.modifyingState = modifyingState
            self.dbResourceSize = dbResourceSize
            self.dbType = dbType
            self.dbConnIdleTimeout = dbConnIdleTimeout
            self.dbLuaTimeout = dbLuaTimeout
            self.dbLuaCreditsPerMin = dbLuaCreditsPerMin
            self.dbStoreMaxIdle = dbStoreMaxIdle
            self.dbMaxLoadsPerSec = dbMaxLoadsPerSec
            self.dbAclEnabled = dbAclEnabled
            self.dbAclDefaultUserStatus = dbAclDefaultUserStatus
            self.dbEviction = dbEviction
            self.lastPlanUpgradeTime = lastPlanUpgradeTime
            self.replicas = replicas
            self.userEmail = userEmail
            self.dailyBackupEnabled = dailyBackupEnabled
            self.readRegions = readRegions
            self.securityAddons = securityAddons
            self.prometheusEnabled = prometheusEnabled
            self.prodPackEnabled = prodPackEnabled
        }
    }
}

extension Upstash.Developer.Database.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "suspended": .suspended
            case "passive": .passive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .suspended: "suspended"
        case .passive: "passive"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.Database.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free": .free
            case "payg": .payg
            case "pro": .pro
            case "paid": .paid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "free"
        case .payg: "payg"
        case .pro: "pro"
        case .paid: "paid"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.Database.PrimaryRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us-east-1": .usEast1
            case "us-east-2": .usEast2
            case "us-west-1": .usWest1
            case "us-west-2": .usWest2
            case "ca-central-1": .caCentral1
            case "eu-central-1": .euCentral1
            case "eu-west-1": .euWest1
            case "eu-west-2": .euWest2
            case "sa-east-1": .saEast1
            case "ap-south-1": .apSouth1
            case "ap-northeast-1": .apNortheast1
            case "ap-southeast-1": .apSoutheast1
            case "ap-southeast-2": .apSoutheast2
            case "af-south-1": .afSouth1
            case "us-central1": .usCentral1
            case "us-east4": .usEast4
            case "europe-west1": .europeWest1
            case "asia-northeast1": .asiaNortheast1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usEast1: "us-east-1"
        case .usEast2: "us-east-2"
        case .usWest1: "us-west-1"
        case .usWest2: "us-west-2"
        case .caCentral1: "ca-central-1"
        case .euCentral1: "eu-central-1"
        case .euWest1: "eu-west-1"
        case .euWest2: "eu-west-2"
        case .saEast1: "sa-east-1"
        case .apSouth1: "ap-south-1"
        case .apNortheast1: "ap-northeast-1"
        case .apSoutheast1: "ap-southeast-1"
        case .apSoutheast2: "ap-southeast-2"
        case .afSouth1: "af-south-1"
        case .usCentral1: "us-central1"
        case .usEast4: "us-east4"
        case .europeWest1: "europe-west1"
        case .asiaNortheast1: "asia-northeast1"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.Database.DbResourceSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "S": .s
            case "M": .m
            case "L": .l
            case "XL": .xl
            case "XXL": .xxl
            case "3XL": ._3Xl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s: "S"
        case .m: "M"
        case .l: "L"
        case .xl: "XL"
        case .xxl: "XXL"
        case ._3Xl: "3XL"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.Database.DbType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bolt": .bolt
            case "badger": .badger
            case "pebble": .pebble
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bolt: "bolt"
        case .badger: "badger"
        case .pebble: "pebble"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.Database.DbAclEnabled {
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

extension Upstash.Developer.Database.DbAclDefaultUserStatus {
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

extension Upstash.Developer.Database.PrometheusEnabled {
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

extension Upstash.Developer.Database {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suspended
        case passive
        case other(String)
    }
}

extension Upstash.Developer.Database {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case payg
        case pro
        case paid
        case other(String)
    }
}

extension Upstash.Developer.Database {
    public enum PrimaryRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usEast1
        case usEast2
        case usWest1
        case usWest2
        case caCentral1
        case euCentral1
        case euWest1
        case euWest2
        case saEast1
        case apSouth1
        case apNortheast1
        case apSoutheast1
        case apSoutheast2
        case afSouth1
        case usCentral1
        case usEast4
        case europeWest1
        case asiaNortheast1
        case other(String)
    }
}

extension Upstash.Developer.Database {
    public enum DbResourceSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s
        case m
        case l
        case xl
        case xxl
        case _3Xl
        case other(String)
    }
}

extension Upstash.Developer.Database {
    public enum DbType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bolt
        case badger
        case pebble
        case other(String)
    }
}

extension Upstash.Developer.Database {
    public enum DbAclEnabled: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Upstash.Developer.Database {
    public enum DbAclDefaultUserStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Upstash.Developer.Database {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAddons: Hashable, Sendable, JSON.Coded {
        @Named("ipWhitelisting")
        public var ipWhitelisting: Bool?
        @Named("vpcPeering")
        public var vpcPeering: Bool?
        @Named("privateLink")
        public var privateLink: Bool?
        @Named("tlsMutualAuth")
        public var tlsMutualAuth: Bool?
        @Named("encryptionAtRest")
        public var encryptionAtRest: Bool?

        public init(ipWhitelisting: Bool? = nil, vpcPeering: Bool? = nil, privateLink: Bool? = nil, tlsMutualAuth: Bool? = nil, encryptionAtRest: Bool? = nil) {
            self.ipWhitelisting = ipWhitelisting
            self.vpcPeering = vpcPeering
            self.privateLink = privateLink
            self.tlsMutualAuth = tlsMutualAuth
            self.encryptionAtRest = encryptionAtRest
        }
    }
}

extension Upstash.Developer.Database {
    public enum PrometheusEnabled: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}
