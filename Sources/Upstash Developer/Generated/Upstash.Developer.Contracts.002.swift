public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Redis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Database: Database.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: UpstashDeveloperContracts.API.Redis.Database.Request.GetQuery) async throws(Upstash.Developer.Failure) -> Upstash.Developer.Database
            func delete(id: String) async throws(Upstash.Developer.Failure) -> String
            func create(_ request: UpstashDeveloperContracts.API.Redis.Database.Request.Create) async throws(Upstash.Developer.Failure) -> Upstash.Developer.Database
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.Database: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.Database.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/redis/database"
        \.id
        HTTP.Query.form(UpstashDeveloperContracts.API.Redis.Database.Request.GetQuery.self)
    }
}

extension UpstashDeveloperContracts.API.Redis.Database.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/redis/database"
        \.id
    }
}

extension UpstashDeveloperContracts.API.Redis.Database.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/redis/database"
        HTTP.Body.json(UpstashDeveloperContracts.API.Redis.Database.Request.Create.self)
    }
}

extension UpstashDeveloperContracts.API.Redis.Database {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Redis.Database.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var credentials: String?

        public init(credentials: String? = nil) {
            self.credentials = credentials
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.Database.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var databaseName: String
        public var platform: UpstashDeveloperContracts.API.Redis.Database.Request.Create.Platform
        public var primaryRegion: UpstashDeveloperContracts.API.Redis.Database.Request.Create.PrimaryRegion
        public var readRegions: [UpstashDeveloperContracts.API.Redis.Database.Request.Create.ReadRegions]?
        public var plan: UpstashDeveloperContracts.API.Redis.Database.Request.Create.Plan?
        public var budget: Int64?
        public var eviction: Bool?
        public var tls: Bool?

        public init(
            databaseName: String,
            platform: UpstashDeveloperContracts.API.Redis.Database.Request.Create.Platform,
            primaryRegion: UpstashDeveloperContracts.API.Redis.Database.Request.Create.PrimaryRegion,
            readRegions: [UpstashDeveloperContracts.API.Redis.Database.Request.Create.ReadRegions]? = nil,
            plan: UpstashDeveloperContracts.API.Redis.Database.Request.Create.Plan? = nil,
            budget: Int64? = nil,
            eviction: Bool? = nil,
            tls: Bool? = nil
        ) {
            self.databaseName = databaseName
            self.platform = platform
            self.primaryRegion = primaryRegion
            self.readRegions = readRegions
            self.plan = plan
            self.budget = budget
            self.eviction = eviction
            self.tls = tls
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.Database.Request.Create.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "gcp": .gcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .gcp: "gcp"
        case .other(let value): value
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.Database.Request.Create.PrimaryRegion {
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

extension UpstashDeveloperContracts.API.Redis.Database.Request.Create.ReadRegions {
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
        case .other(let value): value
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.Database.Request.Create.Plan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free": .free
            case "payg": .payg
            case "fixed_250mb": .fixed250Mb
            case "fixed_1gb": .fixed1Gb
            case "fixed_5gb": .fixed5Gb
            case "fixed_10gb": .fixed10Gb
            case "fixed_50gb": .fixed50Gb
            case "fixed_100gb": .fixed100Gb
            case "fixed_500gb": .fixed500Gb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "free"
        case .payg: "payg"
        case .fixed250Mb: "fixed_250mb"
        case .fixed1Gb: "fixed_1gb"
        case .fixed5Gb: "fixed_5gb"
        case .fixed10Gb: "fixed_10gb"
        case .fixed50Gb: "fixed_50gb"
        case .fixed100Gb: "fixed_100gb"
        case .fixed500Gb: "fixed_500gb"
        case .other(let value): value
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.Database.Request.Create {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case gcp
        case other(String)
    }
}

extension UpstashDeveloperContracts.API.Redis.Database.Request.Create {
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

extension UpstashDeveloperContracts.API.Redis.Database.Request.Create {
    public enum ReadRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case other(String)
    }
}

extension UpstashDeveloperContracts.API.Redis.Database.Request.Create {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case payg
        case fixed250Mb
        case fixed1Gb
        case fixed5Gb
        case fixed10Gb
        case fixed50Gb
        case fixed100Gb
        case fixed500Gb
        case other(String)
    }
}
