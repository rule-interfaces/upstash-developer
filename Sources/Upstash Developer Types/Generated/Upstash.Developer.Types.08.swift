public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public var teamId: String?
        public var teamName: String?
        public var copyCc: Bool?

        public init(teamId: String? = nil, teamName: String? = nil, copyCc: Bool? = nil) {
            self.teamId = teamId
            self.teamName = teamName
            self.copyCc = copyCc
        }
    }
}
