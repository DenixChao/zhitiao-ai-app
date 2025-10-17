import SwiftUI

struct PracticeResultView: View {
    let score: Int
    let accuracy: Int
    let quality: Int
    let speed: Int
    let totalUnits: Int
    let correctUnits: Int
    let timeSpent: Int
    @Binding var navigationPath: NavigationPath
    
    private var grade: (label: String, color: Color) {
        if score >= 85 { return ("优秀", .successText) }
        if score >= 70 { return ("良好", .blue) }
        if score >= 60 { return ("及格", .warningText) }
        return ("待提升", .dangerText)
    }
    
    private var encouragement: String {
        if score >= 85 { return "太棒了，继续保持！" }
        if score >= 70 { return "不错，再接再厉！" }
        if score >= 60 { return "继续努力，你会更好！" }
        return "加油，相信你能进步！"
    }
    
    private var timeString: String {
        let minutes = timeSpent / 60
        let seconds = timeSpent % 60
        return "\(minutes) 分 \(seconds) 秒"
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: Space.l) {
                // 整体评分
                VStack(spacing: Space.l) {
                    // 圆形进度
                    VStack(spacing: Space.m) {
                        CircularProgress(score: Double(score), size: 100, strokeWidth: 8)
                        
                        Text(grade.label)
                            .font(.footnote)
                            .foregroundColor(grade.color)
                    }
                    
                    // 四维度评分
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: Space.m) {
                        dimensionCard(icon: "checkmark", label: "准确率", score: accuracy)
                        dimensionCard(icon: "star", label: "质量分", score: quality)
                        dimensionCard(icon: "bolt.fill", label: "速度分", score: speed)
                        dimensionCard(icon: "chart.bar.fill", label: "综合分", score: score)
                    }
                }
                .padding(Space.xl)
                .background(
                    LinearGradient(
                        colors: [Color.bgPrimary, Color.bgSecondary.opacity(0.5)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .cornerRadius(Radius.l)
                .applyShadow(Shadow.md)
                
                // 练习详情
                VStack(alignment: .leading, spacing: Space.l) {
                    Text("练习详情")
                        .font(.headline)
                        .foregroundColor(.textPrimary)
                    
                    VStack(spacing: Space.m) {
                        detailRow(label: "共完成", value: "\(totalUnits) 个单元")
                        detailRow(label: "答对", value: "\(correctUnits) 个", valueColor: .successText)
                        detailRow(label: "用时", value: timeString)
                        detailRow(label: "平均质量", value: String(format: "%.3f", Double(quality) / 100.0))
                    }
                }
                .padding(Space.l)
                .background(Color.bgPrimary)
                .cornerRadius(Radius.m)
                
                // 鼓励信息
                HStack(spacing: Space.m) {
                    Image(systemName: "star.fill")
                        .font(.title2)
                        .foregroundColor(.brandAccent)
                    
                    Text(encouragement)
                        .font(.body)
                        .foregroundColor(.textPrimary)
                }
                .padding(Space.l)
                .frame(maxWidth: .infinity)
                .background(
                    LinearGradient(
                        colors: [Color.brandAccent.opacity(0.1), Color.brandPrimary.opacity(0.05)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(Radius.m)
                
                // 底部按钮
                VStack(spacing: Space.m) {
                    DesignButton("再练一次", icon: "arrow.clockwise") {
                        navigationPath.removeLast()
                    }
                    
                    DesignButton("返回首页", style: .secondary) {
                        navigationPath = NavigationPath()
                    }
                }
            }
            .padding(Space.l)
        }
        .background(Color.bgSecondary)
        .navigationTitle("练习结果")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func dimensionCard(icon: String, label: String, score: Int) -> some View {
        VStack(spacing: Space.s) {
            Text(iconEmoji(for: icon))
                .font(.title)
            
            Text(label)
                .font(.caption2)
                .foregroundColor(.textSecondary)
            
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text("\(score)")
                    .font(.title3)
                    .foregroundColor(.textPrimary)
                
                Text("/100")
                    .font(.caption2)
                    .foregroundColor(.textTertiary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(Space.l)
        .background(Color.bgPrimary)
        .cornerRadius(Radius.m)
        .overlay(
            RoundedRectangle(cornerRadius: Radius.m)
                .stroke(Color.bgTertiary, lineWidth: 1)
        )
    }
    
    private func detailRow(label: String, value: String, valueColor: Color = .textPrimary) -> some View {
        HStack {
            Text(label)
                .font(.body)
                .foregroundColor(.textSecondary)
            
            Spacer()
            
            Text(value)
                .font(.body)
                .foregroundColor(valueColor)
        }
    }
    
    private func iconEmoji(for icon: String) -> String {
        switch icon {
        case "checkmark": return "✓"
        case "star": return "★"
        case "bolt.fill": return "⚡"
        case "chart.bar.fill": return "📊"
        default: return "•"
        }
    }
}

#Preview {
    NavigationStack {
        PracticeResultView(
            score: 85,
            accuracy: 90,
            quality: 88,
            speed: 78,
            totalUnits: 10,
            correctUnits: 9,
            timeSpent: 245,
            navigationPath: .constant(NavigationPath())
        )
    }
}

