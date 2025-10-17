import SwiftUI

struct CircularProgress: View {
    let score: Double
    let maxScore: Double
    let size: CGFloat
    let strokeWidth: CGFloat
    
    @State private var animatedScore: Double = 0
    
    init(score: Double, maxScore: Double = 100, size: CGFloat = 120, strokeWidth: CGFloat = 8) {
        self.score = score
        self.maxScore = maxScore
        self.size = size
        self.strokeWidth = strokeWidth
    }
    
    private var percentage: Double {
        min(animatedScore / maxScore, 1.0)
    }
    
    var body: some View {
        ZStack {
            // 背景圆圈
            Circle()
                .stroke(Color.bgTertiary, lineWidth: strokeWidth)
                .frame(width: size, height: size)
            
            // 进度圆圈（带渐变）
            Circle()
                .trim(from: 0, to: percentage)
                .stroke(
                    LinearGradient(
                        colors: [Color.brandPrimary, Color.brandAccent],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    style: StrokeStyle(lineWidth: strokeWidth, lineCap: .round)
                )
                .frame(width: size, height: size)
                .rotationEffect(.degrees(-90))  // 从顶部开始
                .animation(.easeOut(duration: 1.5), value: animatedScore)
            
            // 分数文字
            VStack(spacing: 2) {
                Text("\(Int(animatedScore))")
                    .font(.scoreLabel)  // 40pt Bold Rounded
                    .foregroundColor(.textPrimary)
                
                Text("/\(Int(maxScore))")
                    .font(.caption2)  // 11pt
                    .foregroundColor(.textTertiary)
            }
        }
        .onAppear {
            // 动画效果：从0增长到目标分数
            withAnimation {
                animatedScore = score
            }
        }
    }
}

// MARK: - Preview
#Preview {
    VStack(spacing: Space.xl) {
        CircularProgress(score: 85, maxScore: 100)
        CircularProgress(score: 72, maxScore: 100, size: 80, strokeWidth: 6)
        CircularProgress(score: 90, maxScore: 100, size: 160, strokeWidth: 10)
    }
    .padding()
}

