#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Upstash_Developer

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("UpstashDeveloperContracts.API.Redis.Databases.List.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.Databases.List.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.Database.Get.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.Database.Get.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.Database.Delete.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.Database.Delete.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.Database.Create.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.Database.Create.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.Rename.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.Rename.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.ResetPassword.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.ResetPassword.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.EnableTls.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.EnableTls.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.EnableEviction.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.EnableEviction.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.DisableEviction.Update.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.DisableEviction.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.EnableAutoupgrade.Update.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.EnableAutoupgrade.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.DisableAutoupgrade.Update.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.DisableAutoupgrade.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.UpdateBudget.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.UpdateBudget.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.UpdateRegions.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.UpdateRegions.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.MoveToTeam.Create.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.MoveToTeam.Create.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.Stats.Get.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.Stats.Get.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.Traffic.Get.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.Traffic.Get.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.Insights.Get.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.Insights.Get.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.BackupAnalysis.Get.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.BackupAnalysis.Get.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.BackupAnalysis.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.BackupAnalysis.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.ListBackup.List.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.ListBackup.List.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.CreateBackup.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.CreateBackup.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.DeleteBackup.Delete.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.DeleteBackup.Delete.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.RestoreBackup.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.RestoreBackup.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.EnableDailybackup.Update.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.EnableDailybackup.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.DisableDailybackup.Update.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.DisableDailybackup.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Redis.ChangePlan.route", expected: 4) { Benchmark.consume(UpstashDeveloperContracts.API.Redis.ChangePlan.route) }
            Self.record("UpstashDeveloperContracts.API.Teams.Member.Create.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Teams.Member.Create.route) }
            Self.record("UpstashDeveloperContracts.API.Teams.Member.Delete.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Teams.Member.Delete.route) }
            Self.record("UpstashDeveloperContracts.API.Teams.List.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Teams.List.route) }
            Self.record("UpstashDeveloperContracts.API.Teams.Members.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Teams.Members.route) }
            Self.record("UpstashDeveloperContracts.API.Auditlogs.List.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Auditlogs.List.route) }
            Self.record("UpstashDeveloperContracts.API.Team.Create.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Team.Create.route) }
            Self.record("UpstashDeveloperContracts.API.Team.Delete.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Team.Delete.route) }
            Self.record("UpstashDeveloperContracts.API.Vector.Index.Stats.Get.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Vector.Index.Stats.Get.route) }
            Self.record("UpstashDeveloperContracts.API.Vector.Index.Stats.GetId.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Vector.Index.Stats.GetId.route) }
            Self.record("UpstashDeveloperContracts.API.Vector.Index.List.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Vector.Index.List.route) }
            Self.record("UpstashDeveloperContracts.API.Vector.Index.Create.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Vector.Index.Create.route) }
            Self.record("UpstashDeveloperContracts.API.Vector.Index.Get.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Vector.Index.Get.route) }
            Self.record("UpstashDeveloperContracts.API.Vector.Index.Delete.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Vector.Index.Delete.route) }
            Self.record("UpstashDeveloperContracts.API.Vector.Index.Rename.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Vector.Index.Rename.route) }
            Self.record("UpstashDeveloperContracts.API.Vector.Index.ResetPassword.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Vector.Index.ResetPassword.route) }
            Self.record("UpstashDeveloperContracts.API.Vector.Index.SetPlan.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Vector.Index.SetPlan.route) }
            Self.record("UpstashDeveloperContracts.API.Vector.Index.Transfer.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Vector.Index.Transfer.route) }
            Self.record("UpstashDeveloperContracts.API.Search.Stats.Get.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Search.Stats.Get.route) }
            Self.record("UpstashDeveloperContracts.API.Search.Stats.GetId.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Search.Stats.GetId.route) }
            Self.record("UpstashDeveloperContracts.API.Search.List.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Search.List.route) }
            Self.record("UpstashDeveloperContracts.API.Search.Create.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Search.Create.route) }
            Self.record("UpstashDeveloperContracts.API.Search.Get.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Search.Get.route) }
            Self.record("UpstashDeveloperContracts.API.Search.Delete.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Search.Delete.route) }
            Self.record("UpstashDeveloperContracts.API.Search.ResetPassword.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Search.ResetPassword.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("UpstashDeveloperContracts.API.Search.Transfer.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Search.Transfer.route) }
            Self.record("UpstashDeveloperContracts.API.Search.Rename.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Search.Rename.route) }
            Self.record("UpstashDeveloperContracts.API.Qstash.Users.List.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Qstash.Users.List.route) }
            Self.record("UpstashDeveloperContracts.API.Qstash.User.Get.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Qstash.User.Get.route) }
            Self.record("UpstashDeveloperContracts.API.Qstash.RotateToken.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Qstash.RotateToken.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Qstash.NextToken.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Qstash.NextToken.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Qstash.RollToken.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Qstash.RollToken.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Qstash.SetPlan.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Qstash.SetPlan.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Qstash.Stats.Get.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Qstash.Stats.Get.route) }
            Self.record("UpstashDeveloperContracts.API.Qstash.Ipv4.List.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Qstash.Ipv4.List.route) }
            Self.record("UpstashDeveloperContracts.API.Qstash.MoveToTeam.Create.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Qstash.MoveToTeam.Create.route) }
            Self.record("UpstashDeveloperContracts.API.Qstash.UpdateBudget.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Qstash.UpdateBudget.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Qstash.EnableProdpack.Update.route", expected: 2) { Benchmark.consume(UpstashDeveloperContracts.API.Qstash.EnableProdpack.Update.route) }
            Self.record("UpstashDeveloperContracts.API.Qstash.DisableProdpack.Update.route", expected: 3) { Benchmark.consume(UpstashDeveloperContracts.API.Qstash.DisableProdpack.Update.route) }
        }
    }
#endif
