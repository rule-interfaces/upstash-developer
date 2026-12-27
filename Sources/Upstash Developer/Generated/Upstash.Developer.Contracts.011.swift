public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Redis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateRegions: UpdateRegions.Interface, Sendable {
        public protocol Interface {
            func update(id: String, _ request: UpstashDeveloperContracts.API.Redis.UpdateRegions.Request.Update) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.UpdateRegions: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.UpdateRegions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/redis/update-regions"
        \.id
        HTTP.Body.json(UpstashDeveloperContracts.API.Redis.UpdateRegions.Request.Update.self)
    }
}

extension UpstashDeveloperContracts.API.Redis.UpdateRegions {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Redis.UpdateRegions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var readRegions: [UpstashDeveloperContracts.API.Redis.UpdateRegions.Request.Update.ReadRegions]

        public init(readRegions: [UpstashDeveloperContracts.API.Redis.UpdateRegions.Request.Update.ReadRegions]) {
            self.readRegions = readRegions
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.UpdateRegions.Request.Update.ReadRegions {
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

extension UpstashDeveloperContracts.API.Redis.UpdateRegions.Request.Update {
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
