import SwiftUI

struct PracticeIntroView: View {
    let generatedText: String
    let wordCount: Int
    @Binding var navigationPath: NavigationPath
    
    private let rules = [
        "文段将被拆分为 5-10 个单元",
        "每个单元有 4 个质量选项",
        "选择最接近原文的选项",
        "根据准确率和速度评分"
    ]
    
    private let metrics = [
        (icon: "checkmark.circle", label: "准确率", weight: "25%"),
        (icon: "star", label: "质量分", weight: "25%"),
        (icon: "timer", label: "速度分", weight: "25%"),
        (icon: "chart.bar", label: "综合分", weight: "25%")
    ]
    
    private var preview: String {
        let firstParagraph = generatedText.components(separatedBy: "\n\n").first ?? generatedText
        let truncated = String(firstParagraph.prefix(50))
        return truncated + "..."
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(spacing: Space.xl) {
                    // Hero Section
                    VStack(spacing: Space.l) {
                        Image(systemName: "brain")
                            .font(.system(size: 80, weight: .thin))
                            .foregroundColor(.brandPrimary)
                        
                        Text("回忆练习")
                            .font(.title2)
                            .foregroundColor(.textPrimary)
                        
                        Text("测试你对这段文字的记忆")
                            .font(.body)
                            .foregroundColor(.textSecondary)
                    }
                    .padding(.top, Space.xl)
                    
                    // Practice Info Card
                    VStack(alignment: .trailing, spacing: Space.m) {
                        Text(preview)
                            .font(.body)
                            .foregroundColor(.textPrimary)
                            .lineSpacing(6)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Text("共 \(wordCount) 字")
                            .font(.footnote)
                            .foregroundColor(.textTertiary)
                    }
                    .padding(Space.l)
                    .background(Color.bgPrimary)
                    .cornerRadius(Radius.l)
                    .applyShadow(Shadow.sm)
                    
                    // Rules Section
                    VStack(alignment: .leading, spacing: Space.l) {
                        Text("练习规则")
                            .font(.headline)
                            .foregroundColor(.textPrimary)
                        
                        VStack(spacing: Space.m) {
                            ForEach(Array(rules.enumerated()), id: \.offset) { index, rule in
                                HStack(alignment: .top, spacing: Space.m) {
                                    ZStack {
                                        Circle()
                                            .fill(Color.brandPrimary)
                                            .frame(width: 24, height: 24)
                                        
                                        Text("\(index + 1)")
                                            .font(.caption1)
                                            .foregroundColor(.white)
                                    }
                                    
                                    Text(rule)
                                        .font(.body)
                                        .foregroundColor(.textSecondary)
                                        .fixedSize(horizontal: false, vertical: true)
                                    
                                    Spacer()
                                }
                            }
                        }
                    }
                    .padding(Space.l)
                    .background(Color.bgPrimary)
                    .cornerRadius(Radius.l)
                    
                    // Scoring Preview
                    VStack(alignment: .leading, spacing: Space.l) {
                        Text("评分标准")
                            .font(.headline)
                            .foregroundColor(.textPrimary)
                        
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: Space.m) {
                            ForEach(Array(metrics.enumerated()), id: \.offset) { _, metric in
                                VStack(spacing: Space.s) {
                                    Image(systemName: metric.icon)
                                        .font(.title3)
                                        .foregroundColor(.brandPrimary)
                                    
                                    Text(metric.label)
                                        .font(.footnote)
                                        .foregroundColor(.textSecondary)
                                    
                                    Text(metric.weight)
                                        .font(.caption2)
                                        .foregroundColor(.textTertiary)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(Space.m)
                                .background(Color.bgSecondary)
                                .cornerRadius(Radius.m)
                            }
                        }
                    }
                    .padding(Space.l)
                    .background(Color.bgPrimary)
                    .cornerRadius(Radius.l)
                    
                    // 底部空白（为固定按钮留空间）
                    Color.clear.frame(height: 100)
                }
                .padding(Space.l)
            }
            .background(Color.bgSecondary)
            
            // 底部固定按钮
            VStack(spacing: Space.xs) {
                Divider()
                    .background(Color.bgTertiary)
                
                VStack(spacing: Space.s) {
                    DesignButton("开始练习") {
                        // TODO: 导航到练习页面
                    }
                    
                    Text("预计需要 3-5 分钟")
                        .font(.caption2)
                        .foregroundColor(.textTertiary)
                }
                .padding(Space.l)
            }
            .background(Color.bgPrimary)
        }
        .navigationTitle("开始练习")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        PracticeIntroView(
            generatedText: "这是一段示例文本，用于展示练习功能。这段文字将被拆分成多个单元进行练习。",
            wordCount: 150,
            navigationPath: .constant(NavigationPath())
        )
    }
}

