import SwiftUI

struct ContentView: View {
    @State private var logLines: [String] = []

    var body: some View {
        NavigationStack {
            List {
                Section("MobileGestalt (Splork asli)") {
                    Button("Read Cache Info") {
                        let result = hd_cache_read_info()
                        handle(result, title: "read_info")
                    }

                    Button("RW Test (reversible)") {
                        let result = hd_cache_rw_test()
                        handle(result, title: "rw_test")
                    }

                    Button("Write Region Code (persistent)") {
                        let result = hd_cache_write_region("ID")
                        handle(result, title: "write_region")
                    }

                    Button("Restore MG Backup") {
                        let result = hd_cache_restore_backup()
                        handle(result, title: "restore_mg")
                    }
                }

                Section("FeatureFlags (eksperimen)") {
                    Button("Probe FeatureFlags (Read-Only)") {
                        let result = hd_featureflags_probe_readonly()
                        handle(result, title: "ff_probe")
                    }

                    Button("Test Write & Revert FeatureFlags") {
                        let result = hd_featureflags_write_and_revert("{\"test\":true}")
                        handle(result, title: "ff_write_revert")
                    }
                }

                Section("Log") {
                    if logLines.isEmpty {
                        Text("Belum ada log. Tekan salah satu tombol di atas.")
                            .foregroundStyle(.secondary)
                            .font(.caption)
                    } else {
                        ForEach(Array(logLines.enumerated()), id: \.offset) { _, line in
                            Text(line)
                                .font(.system(.caption, design: .monospaced))
                                .textSelection(.enabled)
                        }
                    }
                }
            }
            .navigationTitle("Splork FF Probe")
        }
    }

    private func handle(_ result: NSDictionary, title: String) {
        let ok = (result["ok"] as? Bool) ?? false

        var lines: [String] = []
        lines.append("=== \(title) ok=\(ok) ===")

        if let rawLines = result["lines"] as? [String] {
            lines.append(contentsOf: rawLines)
        }

        let keys = [
            "os", "mode", "group", "canRace", "parentGrant",
            "raceWin", "legacyWin", "attempts", "raceDelay",
            "dirExists", "dirErrno", "dirReadable",
            "plistExists", "plistSize", "plistErrno",
            "plistReadable", "plistAccessErrno", "readBytes",
            "writeTestOK", "cleanupOK", "cachesWritable"
        ]

        for key in keys {
            if let value = result[key] {
                lines.append("\(key): \(value)")
            }
        }

        if let rootKeys = result["plistRootKeys"] as? [String] {
            lines.append("plistRootKeys: \(rootKeys.joined(separator: ", "))")
        }

        lines.append("")

        DispatchQueue.main.async {
            logLines.append(contentsOf: lines)
        }
    }
}

#Preview {
    ContentView()
}
