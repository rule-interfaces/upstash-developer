public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var stats: UpstashDeveloperContracts.API.Search.Stats { get }
            func list() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.SearchIndex]
            func create(_ request: UpstashDeveloperContracts.API.Search.Request.Create) async throws(Upstash.Developer.Failure) -> Upstash.Developer.SearchIndex
            func get(id: String) async throws(Upstash.Developer.Failure) -> Upstash.Developer.SearchIndex
            func delete(id: String) async throws(Upstash.Developer.Failure) -> String
            func resetPassword(id: String) async throws(Upstash.Developer.Failure) -> String
            func transfer(id: String, _ request: UpstashDeveloperContracts.API.Search.Request.Transfer) async throws(Upstash.Developer.Failure) -> String
            func rename(id: String, _ request: UpstashDeveloperContracts.API.Search.Request.Rename) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Search: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/search"
    }
}

extension UpstashDeveloperContracts.API.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/search"
        HTTP.Body.json(UpstashDeveloperContracts.API.Search.Request.Create.self)
    }
}

extension UpstashDeveloperContracts.API.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/search/stats")
        "v2/search"
        \.id
    }
}

extension UpstashDeveloperContracts.API.Search.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/search"
        \.id
    }
}

extension UpstashDeveloperContracts.API.Search.ResetPassword: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/search"
        \.id
        "reset-password"
    }
}

extension UpstashDeveloperContracts.API.Search.Transfer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/search"
        \.id
        "transfer"
        HTTP.Body.json(UpstashDeveloperContracts.API.Search.Request.Transfer.self)
    }
}

extension UpstashDeveloperContracts.API.Search.Rename: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/search"
        \.id
        "rename"
        HTTP.Body.json(UpstashDeveloperContracts.API.Search.Request.Rename.self)
    }
}

extension UpstashDeveloperContracts.API.Search {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var region: UpstashDeveloperContracts.API.Search.Request.Create.Region
        public var type: UpstashDeveloperContracts.API.Search.Request.Create.TypeValue

        public init(name: String, region: UpstashDeveloperContracts.API.Search.Request.Create.Region, type: UpstashDeveloperContracts.API.Search.Request.Create.TypeValue) {
            self.name = name
            self.region = region
            self.type = type
        }
    }
}

extension UpstashDeveloperContracts.API.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transfer: Hashable, Sendable, JSON.Coded {
        public var targetAccount: String

        public init(targetAccount: String) {
            self.targetAccount = targetAccount
        }
    }
}

extension UpstashDeveloperContracts.API.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rename: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension UpstashDeveloperContracts.API.Search.Request.Create.Region {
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

extension UpstashDeveloperContracts.API.Search.Request.Create.TypeValue {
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

extension UpstashDeveloperContracts.API.Search.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case euWest1
        case usCentral1
        case other(String)
    }
}

extension UpstashDeveloperContracts.API.Search.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case payg
        case fixed
        case other(String)
    }
}
