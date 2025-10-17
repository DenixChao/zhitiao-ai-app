import SwiftUI

struct AuthGradeView: View {
    @State private var selectedStage: String = "middle"
    @State private var selectedGrade: String = "初一"
    var onComplete: (String, String) -> Void
    
    private let stages = [
        (id: "elementary", label: "小学", grades: ["1年级", "2年级", "3年级", "4年级", "5年级", "6年级"]),
        (id: "middle", label: "初中", grades: ["初一", "初二", "初三"]),
        (id: "high", label: "高中", grades: ["高一", "高二", "高三"])
    ]
    
    private var currentStage: (id: String, label: String, grades: [String]) {
        stages.first { $0.id == selectedStage } ?? stages[1]
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // 导航栏
            Text("选择年级")
                .font(.headline)
                .foregroundColor(.textPrimary)
                .padding(.vertical, Space.l)
            
            Spacer()
            
            // 内容区域
            VStack(spacing: Space.xl) {
                // 欢迎文字
                VStack(spacing: Space.m) {
                    Text("欢迎加入纸条作文AI")
                        .font(.title3)
                        .foregroundColor(.textPrimary)
                    
                    Text("选择你的年级，我们将为你推荐合适的内容")
                        .font(.body)
                        .foregroundColor(.textSecondary)
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                }
                
                // 学段选择器
                HStack(spacing: Space.m) {
                    ForEach(stages, id: \.id) { stage in
                        FilterChip(stage.label, isActive: selectedStage == stage.id) {
                            handleStageChange(stage.id)
                        }
                    }
                }
                
                // 年级选择器
                VStack(spacing: Space.m) {
                    Text(currentStage.label)
                        .font(.caption2)
                        .foregroundColor(.textTertiary)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: Space.m) {
                            ForEach(currentStage.grades, id: \.self) { grade in
                                gradeButton(grade)
                            }
                        }
                        .padding(.horizontal, Space.l)
                        .padding(.vertical, Space.xs)
                    }
                }
            }
            
            Spacer()
            
            // 底部按钮
            VStack(spacing: Space.m) {
                DesignButton("继续") {
                    onComplete(selectedStage, selectedGrade)
                }
                
                Button(action: {
                    onComplete("middle", "初一")
                }) {
                    Text("跳过")
                        .font(.body)
                        .foregroundColor(.textSecondary)
                }
            }
            .padding(Space.l)
        }
        .background(Color.bgPrimary)
    }
    
    private func gradeButton(_ grade: String) -> some View {
        Button(action: {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                selectedGrade = grade
            }
        }) {
            Text(shortGradeName(grade))
                .font(.body)
                .foregroundColor(selectedGrade == grade ? .white : .textSecondary)
                .frame(width: 56, height: 56)
                .background(selectedGrade == grade ? Color.brandPrimary : Color.bgSecondary)
                .clipShape(Circle())
                .scaleEffect(selectedGrade == grade ? 1.1 : 1.0)
        }
        .buttonStyle(.plain)
    }
    
    private func shortGradeName(_ grade: String) -> String {
        grade.replacingOccurrences(of: "年级", with: "")
            .replacingOccurrences(of: "初", with: "")
            .replacingOccurrences(of: "高", with: "")
    }
    
    private func handleStageChange(_ stageId: String) {
        selectedStage = stageId
        if let stage = stages.first(where: { $0.id == stageId }) {
            selectedGrade = stage.grades[0]
        }
    }
}

#Preview {
    AuthGradeView { stage, grade in
        print("Selected: \(stage) - \(grade)")
    }
}

