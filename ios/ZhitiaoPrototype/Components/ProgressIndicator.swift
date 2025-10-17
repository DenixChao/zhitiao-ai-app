import SwiftUI

struct ProgressIndicator: View {
    let totalSteps: Int
    let currentStep: Int
    
    @State private var isPulsing = false
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(1...totalSteps, id: \.self) { step in
                HStack(spacing: 0) {
                    // 圆点
                    ZStack {
                        // 外圈（仅当前步骤显示）
                        if step == currentStep {
                            Circle()
                                .stroke(Color.brandPrimary, lineWidth: 2)
                                .frame(width: 20, height: 20)
                                .scaleEffect(isPulsing ? 1.0 : 0.9)
                                .opacity(isPulsing ? 0.5 : 1.0)
                                .animation(
                                    .easeInOut(duration: 1.0)
                                    .repeatForever(autoreverses: true),
                                    value: isPulsing
                                )
                        }
                        
                        // 圆点
                        Circle()
                            .fill(dotColor(for: step))
                            .frame(width: 12, height: 12)
                            .scaleEffect(step == currentStep ? 1.1 : 1.0)
                            .animation(.easeInOut(duration: 0.3), value: currentStep)
                    }
                    
                    // 连接线（最后一个步骤不显示）
                    if step < totalSteps {
                        Rectangle()
                            .fill(lineColor(for: step))
                            .frame(width: 40, height: 2)
                            .animation(.easeInOut(duration: 0.3), value: currentStep)
                    }
                }
            }
        }
        .onAppear {
            isPulsing = true
        }
    }
    
    private func dotColor(for step: Int) -> Color {
        if step < currentStep {
            return .successBg  // 已完成：绿色
        } else if step == currentStep {
            return .brandPrimary  // 当前：品牌色
        } else {
            return .bgTertiary  // 未完成：灰色
        }
    }
    
    private func lineColor(for step: Int) -> Color {
        if step < currentStep {
            return .successBg  // 已完成的步骤之间：绿色
        } else {
            return .bgTertiary  // 其他：灰色
        }
    }
}

// MARK: - Preview
#Preview {
    VStack(spacing: Space.xl) {
        ProgressIndicator(totalSteps: 5, currentStep: 1)
        ProgressIndicator(totalSteps: 5, currentStep: 3)
        ProgressIndicator(totalSteps: 5, currentStep: 5)
    }
    .padding()
}

