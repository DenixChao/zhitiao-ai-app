import SwiftUI

enum ErrorType {
    case network
    case server
    case notFound
    case permission
    
    var config: (title: String, message: String, code: String) {
        switch self {
        case .network:
            return ("网络连接失败", "请检查你的网络设置", "NET-001")
        case .server:
            return ("服务器繁忙", "服务器正在维护，请稍后再试", "SVR-500")
        case .notFound:
            return ("内容不存在", "你查找的内容可能已被删除", "ERR-404")
        case .permission:
            return ("访问受限", "你没有权限访问此内容", "ERR-403")
        }
    }
}

struct ErrorView: View {
    var type: ErrorType = .server
    var title: String? = nil
    var message: String? = nil
    var errorCode: String? = nil
    var onRetry: (() -> Void)? = nil
    var onBack: (() -> Void)? = nil
    
    private var config: (title: String, message: String, code: String) {
        (
            title ?? type.config.title,
            message ?? type.config.message,
            errorCode ?? type.config.code
        )
    }
    
    var body: some View {
        VStack(spacing: Space.xl) {
            // 错误图标
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 64, weight: .thin))
                .foregroundColor(.dangerText)
                .frame(height: 160)
            
            // 错误信息
            VStack(spacing: Space.m) {
                Text(config.title)
                    .font(.title3)
                    .foregroundColor(.textPrimary)
                    .multilineTextAlignment(.center)
                
                Text(config.message)
                    .font(.body)
                    .foregroundColor(.textSecondary)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: 320)
                
                Text("错误代码: \(config.code)")
                    .font(.caption2)
                    .foregroundColor(.textTertiary)
            }
            
            // 操作按钮
            VStack(spacing: Space.m) {
                if let retry = onRetry {
                    DesignButton("重试") {
                        retry()
                    }
                    .frame(maxWidth: 300)
                }
                
                if let back = onBack {
                    DesignButton("返回", style: .secondary) {
                        back()
                    }
                    .frame(maxWidth: 300)
                }
            }
        }
        .padding(Space.l)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.bgPrimary)
    }
}

#Preview {
    VStack(spacing: 0) {
        ErrorView(
            type: .server,
            onRetry: { print("Retry") },
            onBack: { print("Back") }
        )
    }
}

