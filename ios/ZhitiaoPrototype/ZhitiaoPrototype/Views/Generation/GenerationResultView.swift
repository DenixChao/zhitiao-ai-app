import SwiftUI

struct GenerationResultView: View {
    let paragraph: GeneratedParagraph
    @Binding var navigationPath: NavigationPath
    
    @State private var animatedScore: Int = 0
    
    var body: some View {
        ScrollView {
            VStack(spacing: Space.xl) {
                // 整体评分
                VStack(spacing: Space.m) {
                    Text("综合评分")
                        .font(.headline)
                        .foregroundColor(.textSecondary)
                    
                    Text("\(animatedScore)")
                        .font(.system(size: 60, weight: .bold))
                        .foregroundColor(scoreColor)
                        .onAppear {
                            withAnimation(.easeOut(duration: 1.0)) {
                                animatedScore = paragraph.overallScore
                            }
                        }
                    
                    Text(scoreLevel)
                        .font(.callout)
                        .foregroundColor(.textSecondary)
                }
                .frame(maxWidth: .infinity)
                .padding(Space.xl)
                .background(scoreColor.opacity(0.1))
                .cornerRadius(Radius.l)
                
                // 四维度评分
                VStack(alignment: .leading, spacing: Space.l) {
                    Text("分项评分")
                        .font(.headline)
                        .foregroundColor(.textPrimary)
                    
                    DimensionScore(title: "思想深刻", score: paragraph.dimensions.ideaDepth, maxScore: 25)
                    DimensionScore(title: "表达准确", score: paragraph.dimensions.expressionAccuracy, maxScore: 25)
                    DimensionScore(title: "内容充实", score: paragraph.dimensions.contentRichness, maxScore: 25)
                    DimensionScore(title: "结构完整", score: paragraph.dimensions.structureCompleteness, maxScore: 25)
                }
                .padding(Space.xl)
                .background(Color.bgSecondary)
                .cornerRadius(Radius.m)
                
                // 生成的文段
                VStack(alignment: .leading, spacing: Space.m) {
                    HStack {
                        Text("生成的文段")
                            .font(.headline)
                            .foregroundColor(.textPrimary)
                        
                        Spacer()
                        
                        Text("\(paragraph.wordCount) 字")
                            .font(.caption1)
                            .foregroundColor(.textSecondary)
                    }
                    
                    Text(paragraph.content)
                        .font(.body)
                        .foregroundColor(.textPrimary)
                        .lineSpacing(8)
                }
                .padding(Space.xl)
                .background(Color.bgSecondary)
                .cornerRadius(Radius.m)
                
                // 改进建议
                VStack(alignment: .leading, spacing: Space.m) {
                    Text("改进建议")
                        .font(.headline)
                        .foregroundColor(.textPrimary)
                    
                    ForEach(Array(paragraph.suggestions.enumerated()), id: \.offset) { index, suggestion in
                        HStack(alignment: .top, spacing: Space.m) {
                            Text("\(index + 1).")
                                .font(.body)
                                .foregroundColor(.textSecondary)
                            
                            Text(suggestion)
                                .font(.body)
                                .foregroundColor(.textPrimary)
                            
                            Spacer()
                        }
                    }
                }
                .padding(Space.xl)
                .background(Color.bgSecondary)
                .cornerRadius(Radius.m)
                
                // 底部按钮
                VStack(spacing: Space.m) {
                    DesignButton("再次生成", icon: "arrow.clockwise") {
                        // 返回上一页重新选择
                        navigationPath.removeLast()
                    }
                    
                    DesignButton("返回名句库", style: .secondary) {
                        // 返回到根视图
                        navigationPath = NavigationPath()
                    }
                }
            }
            .padding(Space.xl)
        }
        .navigationTitle("生成结果")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private var scoreColor: Color {
        if paragraph.overallScore >= 85 {
            return .successText
        } else if paragraph.overallScore >= 70 {
            return .brandPrimary
        } else if paragraph.overallScore >= 60 {
            return .warningText
        } else {
            return .dangerText
        }
    }
    
    private var scoreLevel: String {
        if paragraph.overallScore >= 85 {
            return "优秀"
        } else if paragraph.overallScore >= 70 {
            return "良好"
        } else if paragraph.overallScore >= 60 {
            return "及格"
        } else {
            return "待提升"
        }
    }
}

// MARK: - Dimension Score View
struct DimensionScore: View {
    let title: String
    let score: Int
    let maxScore: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: Space.s) {
            HStack {
                Text(title)
                    .font(.body)
                    .foregroundColor(.textPrimary)
                
                Spacer()
                
                Text("\(score)/\(maxScore)")
                    .font(.body)
                    .foregroundColor(.textSecondary)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: Radius.s)
                        .fill(Color.borderDefault)
                        .frame(height: 8)
                    
                    RoundedRectangle(cornerRadius: Radius.s)
                        .fill(Color.brandPrimary)
                        .frame(width: geometry.size.width * CGFloat(score) / CGFloat(maxScore), height: 8)
                }
            }
            .frame(height: 8)
        }
    }
}

#Preview {
    NavigationStack {
        GenerationResultView(paragraph: MockData.generatedParagraph, navigationPath: .constant(NavigationPath()))
    }
}

