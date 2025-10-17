import SwiftUI

struct NoConnectionView: View {
    var onRetry: (() -> Void)? = nil
    var autoRetry: Bool = true
    
    @State private var isRetrying = false
    @State private var countdown: Int = 5
    
    var body: some View {
        VStack(spacing: Space.xl) {
            // 无网络图标
            Image(systemName: "wifi.slash")
                .font(.system(size: 64, weight: .thin))
                .foregroundColor(.textTertiary)
                .frame(height: 160)
            
            // 提示信息
            VStack(spacing: Space.m) {
                Text("网络连接失败")
                    .font(.title3)
                    .foregroundColor(.textSecondary)
                    .multilineTextAlignment(.center)
                
                Text("请检查你的网络设置")
                    .font(.body)
                    .foregroundColor(.textTertiary)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: 320)
            }
            
            // 操作按钮
            VStack(spacing: Space.l) {
                DesignButton(
                    isRetrying ? "连接中..." : "重新连接",
                    isDisabled: isRetrying
                ) {
                    handleRetry()
                }
                .frame(maxWidth: 300)
                
                if autoRetry && !isRetrying {
                    Text("\(countdown)秒后自动重试")
                        .font(.caption2)
                        .foregroundColor(.textTertiary)
                }
            }
        }
        .padding(Space.l)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.bgPrimary)
        .onAppear {
            if autoRetry {
                startCountdown()
            }
        }
    }
    
    private func handleRetry() {
        guard let retry = onRetry, !isRetrying else { return }
        isRetrying = true
        retry()
        countdown = 5
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            isRetrying = false
        }
    }
    
    private func startCountdown() {
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            if countdown > 1 {
                countdown -= 1
            } else {
                // 自动重试
                if !isRetrying, let retry = onRetry {
                    isRetrying = true
                    retry()
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        isRetrying = false
                    }
                }
                countdown = 5
            }
        }
    }
}

#Preview {
    NoConnectionView(
        onRetry: {
            print("Retrying...")
        },
        autoRetry: true
    )
}

