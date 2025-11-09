import Foundation

// チェック対象のパス（今回はルート）
let path = "/"

// コマンドライン引数を確認
let args = CommandLine.arguments
let jsonOutput = args.contains("--json") || args.contains("-j")

// ファイルシステムの属性を取得
do {
    let attributes = try FileManager.default.attributesOfFileSystem(forPath: path)
    
    if let totalSpace = attributes[.systemSize] as? NSNumber,
       let freeSpace = attributes[.systemFreeSize] as? NSNumber {
        
        let totalGB = Double(truncating: totalSpace) / 1_000_000_000
        let freeGB = Double(truncating: freeSpace) / 1_000_000_000
        let usedGB = totalGB - freeGB
        let percentUsed = (usedGB / totalGB) * 100
        
        if jsonOutput {
            // JSON形式で出力
            let json: [String: Any] = [
                "path": path,
                "total_gb": round(totalGB*100)/100,
                "used_gb": round(usedGB*100)/100,
                "free_gb": round(freeGB*100)/100,
                "used_percent": round(percentUsed*10)/10
            ]
            
            if let jsonData = try? JSONSerialization.data(withJSONObject: json, options: [.prettyPrinted]),
               let jsonString = String(data: jsonData, encoding: .utf8) {
                print(jsonString)
            }
        } else {
            // 通常出力
            print("📂 ディスク容量情報")
            print("---------------------------")
            print(String(format: "総容量: %.2f GB", totalGB))
            print(String(format: "使用中: %.2f GB (%.1f%%)", usedGB, percentUsed))
            print(String(format: "空き容量: %.2f GB", freeGB))
        }
    } else {
        print("❌ 容量情報を取得できませんでした。")
    }
} catch {
    print("❌ ファイルシステム情報の取得に失敗しました: \(error.localizedDescription)")
}
