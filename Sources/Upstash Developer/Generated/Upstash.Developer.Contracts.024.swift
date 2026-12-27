public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Teams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Member: Member.Interface, Sendable {
        public protocol Interface {
            func create(_ request: UpstashDeveloperContracts.API.Teams.Member.Request.Create) async throws(Upstash.Developer.Failure) -> Upstash.Developer.TeamMember
            func delete(_ request: UpstashDeveloperContracts.API.Teams.Member.Request.Delete) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Teams.Member: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Teams.Member.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/teams/member"
        HTTP.Body.json(UpstashDeveloperContracts.API.Teams.Member.Request.Create.self)
    }
}

extension UpstashDeveloperContracts.API.Teams.Member.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/teams/member"
        HTTP.Body.json(UpstashDeveloperContracts.API.Teams.Member.Request.Delete.self)
    }
}

extension UpstashDeveloperContracts.API.Teams.Member {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Teams.Member.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var teamId: String
        public var memberEmail: String
        public var memberRole: UpstashDeveloperContracts.API.Teams.Member.Request.Create.MemberRole

        public init(teamId: String, memberEmail: String, memberRole: UpstashDeveloperContracts.API.Teams.Member.Request.Create.MemberRole) {
            self.teamId = teamId
            self.memberEmail = memberEmail
            self.memberRole = memberRole
        }
    }
}

extension UpstashDeveloperContracts.API.Teams.Member.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var teamId: String
        public var memberEmail: String

        public init(teamId: String, memberEmail: String) {
            self.teamId = teamId
            self.memberEmail = memberEmail
        }
    }
}

extension UpstashDeveloperContracts.API.Teams.Member.Request.Create.MemberRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "dev": .dev
            case "finance": .finance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .dev: "dev"
        case .finance: "finance"
        case .other(let value): value
        }
    }
}

extension UpstashDeveloperContracts.API.Teams.Member.Request.Create {
    public enum MemberRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case dev
        case finance
        case other(String)
    }
}
