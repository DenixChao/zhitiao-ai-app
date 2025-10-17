import SwiftUI

struct LoadingView: View {
    var message: String = "加载中..."
    var progress: Double? = nil  // 0-1, nil表示不确定进度
    
    @State private var isRotating = false
    
    var body: some View {
        VStack(spacing: Space.xl) {
            // Loading动画
            ZStack {
                Circle()
                    .stroke(Color.brandPrimary.opacity(0.2), lineWidth: 4)
                    .frame(width: 64, height: 64)
                
                Circle()
                    .trim(from: 0, to: 0.75)
                    .stroke(Color.brandPrimary, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                    .frame(width: 64, height: 64)
                    .rotationEffect(.degrees(isRotating ? 360 : 0))
                    .animation(.linear(duration: 1).repeatForever(autoreverses: false), value: isRotating)
            }
            .frame(height: 128)
            
            // Loading文字
            Text(message)
                .font(.body)
                .foregroundColor(.textSecondary)
                .multilineTextAlignment(.center)
            
            // 进度条（如果有确定进度）
            if let progressValue = progress {
                VStack(spacing: Space.s) {
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: Radius.pill)
                                .fill(Color.bgTertiary)
                                .frame(height: 4)
                            
                            RoundedRectangle(cornerRadius: Radius.pill)
                                .fill(Color.brandPrimary)
                                .frame(width: geometry.size.width * min(1, max(0, progressValue)), height: 4)
                                .animation(.easeOut(duration: 0.3), value: progressValue)
                        }
                    }
                    .frame(width: 200, height: 4)
                    
                    Text("\(Int(progressValue * 100))%")
                        .font(.caption2)
                        .foregroundColor(.textTertiary)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.bgPrimary)
        .onAppear {
            isRotating = true
        }
    }
}

#Preview {
    VStack(spacing: 40) {
        LoadingView()
        LoadingView(message: "正在加载内容...", progress: 0.65)
    }
}

