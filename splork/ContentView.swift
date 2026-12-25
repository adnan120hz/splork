import SwiftUI

struct ContentView: View {
    @State private var logLines: [String] = []

    var body: some View {
        NavigationStack {
            List {
                Section("MobileGestalt (Splork asli)") {
                    Button("Read Cache Info") {
                        handle(hd_cache_read_info(), title: "read_info")
                    }

                    Button("RW Test (reversible)") {
                        handle(hd_cache_rw_test(), title: "rw_test")
                    }

                    Button("Write Region Code (persistent)") {
                        handle(hd_cache_write_region("ID"), title: "write_region")
                    }

                    Button("Restore MG Backup") {
                        handle(hd_cache_restore_backup(), title: "restore_mg")
                    }
                }

                Section("FeatureFlags (eksperimen)") {
                    Button("Probe FeatureFlags (Read-Only)") {
                        handle(hd_featureflags_probe_readonly(), title: "ff_probe")
                    }

                    Button("Test Write & Revert FeatureFlags") {
                        handle(hd_featureflags_write_and_revert("{\"test\":true}"), title: "ff_write_revert")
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

    private func handle(_ result: [AnyHashable: Any]?, title: String) {
        let dict = result ?? [:]
        let ok = (dict["ok"] as? Bool) ?? false

        var lines: [String] = []
        lines.append("=== \(title) ok=\(ok) ===")

        if let rawLines = dict["lines"] as? [String] {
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
            if let value = dict[key] {
                lines.append("\(key): \(value)")
            }
        }

        if let rootKeys = dict["plistRootKeys"] as? [String] {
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
