public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupAnalysis: Hashable, Sendable, JSON.Coded {
        public var analysisState: String?
        public var report: JSON?

        public init(analysisState: String? = nil, report: JSON? = nil) {
            self.analysisState = analysisState
            self.report = report
        }
    }
}
