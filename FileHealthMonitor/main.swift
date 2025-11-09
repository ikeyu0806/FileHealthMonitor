import Foundation

// チェック対象のパス（今回はルート）
let path = "/"

// ファイルシステムの属性を取得
do {
    let attributes = try FileManager.default.attributesOfFileSystem(forPath: path)
    
    // 総容量と空き容量を取得
    if let totalSpace = attributes[.systemSize] as? NSNumber,
       let freeSpace = attributes[.systemFreeSize] as? NSNumber {
        
        let totalGB = Double(truncating: totalSpace) / 1_000_000_000
        let freeGB = Double(truncating: freeSpace) / 1_000_000_000
        let usedGB = totalGB - freeGB
        let percentUsed = (usedGB / totalGB) * 100
        
        print("📂 ディスク容量情報")
        print("---------------------------")
        print(String(format: "総容量: %.2f GB", totalGB))
        print(String(format: "使用中: %.2f GB (%.1f%%)", usedGB, percentUsed))
        print(String(format: "空き容量: %.2f GB", freeGB))
    } else {
        print("❌ 容量情報を取得できませんでした。")
    }
} catch {
    print("❌ ファイルシステム情報の取得に失敗しました: \(error.localizedDescription)")
}
