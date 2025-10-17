import SwiftUI

struct SelectionView: View {
    let quote: Quote
    @Binding var navigationPath: NavigationPath
    
    @State private var currentRound: Int = 0
    @State private var selectedOptions: [SelectionOption] = []
    @State private var isGenerating: Bool = false
    
    private let totalRounds = 3
    private let rounds = MockData.selectionRounds
    
    var body: some View {
        VStack(spacing: Space.xl) {
            // 进度指示器
            ProgressBar(current: currentRound + 1, total: totalRounds)
                .padding(.horizontal, Space.l)
            
            // 名句展示
            VStack(spacing: Space.s) {
                Text(quote.content)
                    .font(.headline)
                    .foregroundColor(.textPrimary)
                    .multilineTextAlignment(.center)
                
                Text(quote.author)
                    .font(.body)
                    .foregroundColor(.textSecondary)
            }
            .padding(Space.l)
            .background(Color.bgSecondary)
            .cornerRadius(Radius.m)
            .padding(.horizontal, Space.l)
            
            // 选择维度标题
            Text(currentRoundOptions.first?.dimension ?? "")
                .font(.headline)
                .foregroundColor(.textPrimary)
                .padding(.horizontal, Space.l)
            
            // 选项列表
            ScrollView {
                VStack(spacing: Space.m) {
                    ForEach(currentRoundOptions) { option in
                        SelectionOptionCard(
                            option: option,
                            isSelected: selectedOptions.contains(where: { $0.id == option.id })
                        ) {
                            selectOption(option)
                        }
                    }
                }
                .padding(.horizontal, Space.l)
            }
            
            Spacer()
            
            // 底部按钮
            VStack(spacing: Space.m) {
                if currentRound < totalRounds - 1 {
                    DesignButton("下一步", isDisabled: currentRoundSelection == nil) {
                        nextRound()
                    }
                } else {
                    DesignButton("生成文段", isLoading: isGenerating, isDisabled: currentRoundSelection == nil) {
                        generateParagraph()
                    }
                }
                
                if currentRound > 0 {
                    DesignButton("上一步", style: .secondary) {
                        previousRound()
                    }
                }
            }
            .padding(Space.l)
        }
        .navigationTitle("选择方向")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private var currentRoundOptions: [SelectionOption] {
        rounds[safe: currentRound] ?? []
    }
    
    private var currentRoundSelection: SelectionOption? {
        selectedOptions.first(where: { $0.dimension == currentRoundOptions.first?.dimension })
    }
    
    private func selectOption(_ option: SelectionOption) {
        // 移除同维度的旧选择
        selectedOptions.removeAll(where: { $0.dimension == option.dimension })
        // 添加新选择
        selectedOptions.append(option)
    }
    
    private func nextRound() {
        withAnimation {
            currentRound += 1
        }
    }
    
    private func previousRound() {
        withAnimation {
            currentRound -= 1
        }
    }
    
    private func generateParagraph() {
        isGenerating = true
        
        // Mock 生成（2 秒延迟）
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            isGenerating = false
            navigationPath.append(Route.generationResult(MockData.generatedParagraph))
        }
    }
}

// MARK: - Progress Bar
struct ProgressBar: View {
    let current: Int
    let total: Int
    
    var body: some View {
        HStack(spacing: Space.s8) {
            ForEach(1...total, id: \.self) { index in
                RoundedRectangle(cornerRadius: Radius.sm)
                    .fill(index <= current ? Color.brandPrimary : Color.borderDefault)
                    .frame(height: 4)
            }
        }
    }
}

// MARK: - Selection Option Card
struct SelectionOptionCard: View {
    let option: SelectionOption
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: Space.s) {
                Text(option.level)
                    .font(.callout)
                    .foregroundColor(isSelected ? .brandPrimary : .textPrimary)
                
                if let description = option.description {
                    Text(description)
                        .font(.footnote)
                        .foregroundColor(.textSecondary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Space.l)
            .background(isSelected ? Color.brandPrimary.opacity(0.1) : Color.bgSecondary)
            .cornerRadius(Radius.m)
            .overlay(
                RoundedRectangle(cornerRadius: Radius.m)
                    .stroke(isSelected ? Color.brandPrimary : Color.borderDefault, lineWidth: isSelected ? 2 : 1)
            )
        }
    }
}

// MARK: - Array Extension
extension Array {
    subscript(safe index: Int) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}

#Preview {
    NavigationStack {
        SelectionView(quote: MockData.quotes[0], navigationPath: .constant(NavigationPath()))
    }
}

