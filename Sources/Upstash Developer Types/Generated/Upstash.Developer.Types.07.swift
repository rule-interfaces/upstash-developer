public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMember: Hashable, Sendable, JSON.Coded {
        public var teamId: String?
        public var teamName: String?
        public var memberEmail: String?
        public var memberRole: Upstash.Developer.TeamMember.MemberRole?
        public var copyCc: Bool?

        public init(teamId: String? = nil, teamName: String? = nil, memberEmail: String? = nil, memberRole: Upstash.Developer.TeamMember.MemberRole? = nil, copyCc: Bool? = nil) {
            self.teamId = teamId
            self.teamName = teamName
            self.memberEmail = memberEmail
            self.memberRole = memberRole
            self.copyCc = copyCc
        }
    }
}

extension Upstash.Developer.TeamMember.MemberRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "admin": .admin
            case "dev": .dev
            case "finance": .finance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .admin: "admin"
        case .dev: "dev"
        case .finance: "finance"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.TeamMember {
    public enum MemberRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case admin
        case dev
        case finance
        case other(String)
    }
}
