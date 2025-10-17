import SwiftUI

struct PracticeUnit {
    let id: Int
    let original: String
    let options: [(text: String, quality: Double)]
}

struct PracticeSessionView: View {
    let units: [PracticeUnit]
    @Binding var navigationPath: NavigationPath
    
    @State private var currentUnit: Int = 0
    @State private var selectedOption: Int? = nil
    @State private var answers: [Int] = []
    @State private var timeElapsed: Int = 0
    @State private var isPaused: Bool = false
    @State private var timer: Timer? = nil
    
    private var progress: Double {
        Double(currentUnit + 1) / Double(units.count)
    }
    
    private var isLastUnit: Bool {
        currentUnit == units.count - 1
    }
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                // 顶部导航栏
                HStack {
                    Button(action: { isPaused = true }) {
                        Image(systemName: "pause.fill")
                            .font(.headline)
                            .foregroundColor(.textSecondary)
                            .frame(width: 44, height: 44)
                    }
                    
                    Spacer()
                    
                    Text("\(currentUnit + 1) / \(units.count)")
                        .font(.footnote)
                        .foregroundColor(.textSecondary)
                    
                    Spacer()
                    
                    Button(action: {
                        navigationPath.removeLast()
                    }) {
                        Image(systemName: "xmark")
                            .font(.headline)
                            .foregroundColor(.textSecondary)
                            .frame(width: 44, height: 44)
                    }
                }
                .padding(.horizontal, Space.l)
                .padding(.vertical, Space.m)
                .background(.ultraThinMaterial)
                
                // 进度条
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(Color.bgTertiary)
                        
                        Rectangle()
                            .fill(Color.brandPrimary)
                            .frame(width: geometry.size.width * progress)
                            .animation(.easeOut(duration: 0.3), value: progress)
                    }
                }
                .frame(height: 6)
                
                // 主内容区域
                ScrollView {
                    VStack(spacing: Space.xl) {
                        Spacer(minLength: 40)
                        
                        // 单元显示
                        if currentUnit < units.count {
                            VStack(alignment: .leading, spacing: Space.s) {
                                Text("第 \(currentUnit + 1) 单元")
                                    .font(.footnote)
                                    .foregroundColor(.textSecondary)
                                
                                Text(units[currentUnit].original)
                                    .font(.quoteBody)
                                    .foregroundColor(.textPrimary)
                                    .lineSpacing(6)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .padding(Space.l)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.bgSecondary)
                            .cornerRadius(Radius.m)
                            
                            // 指令
                            Text("选择最接近原文的选项")
                                .font(.footnote)
                                .foregroundColor(.textSecondary)
                            
                            // 选项
                            VStack(spacing: Space.m) {
                                ForEach(Array(units[currentUnit].options.enumerated()), id: \.offset) { index, option in
                                    optionButton(index: index, option: option)
                                }
                            }
                        }
                        
                        Spacer(minLength: 40)
                    }
                    .padding(Space.l)
                }
                .background(Color.bgSecondary)
                
                // 底部计时器和按钮
                VStack(spacing: Space.l) {
                    HStack(spacing: Space.s) {
                        Image(systemName: "timer")
                            .font(.body)
                            .foregroundColor(.textSecondary)
                        
                        Text(timeString)
                            .font(.body)
                            .foregroundColor(.textPrimary)
                    }
                    
                    DesignButton(isLastUnit ? "完成练习" : "下一题", isDisabled: selectedOption == nil) {
                        handleNext()
                    }
                }
                .padding(Space.l)
                .background(.ultraThinMaterial)
            }
            
            // 暂停模态框
            if isPaused {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .onTapGesture {
                        isPaused = false
                    }
                
                VStack(spacing: Space.l) {
                    Text("练习已暂停")
                        .font(.title3)
                        .foregroundColor(.textPrimary)
                    
                    Text("已完成 \(currentUnit) / \(units.count) 单元")
                        .font(.body)
                        .foregroundColor(.textSecondary)
                    
                    VStack(spacing: Space.m) {
                        DesignButton("继续练习") {
                            isPaused = false
                        }
                        
                        DesignButton("退出练习", style: .secondary) {
                            navigationPath.removeLast()
                        }
                    }
                }
                .padding(Space.xl)
                .background(Color.bgPrimary)
                .cornerRadius(Radius.xl)
                .padding(Space.l)
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            startTimer()
        }
        .onDisappear {
            timer?.invalidate()
        }
    }
    
    private func optionButton(index: Int, option: (text: String, quality: Double)) -> some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.1)) {
                selectedOption = index
            }
        }) {
            HStack(spacing: Space.l) {
                // 质量评分圆圈
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: qualityColors(option.quality),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 32, height: 32)
                    
                    Text(String(format: "%.2f", option.quality))
                        .font(.caption2)
                        .foregroundColor(.white)
                }
                
                Text(option.text)
                    .font(.body)
                    .foregroundColor(.textPrimary)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                
                Spacer()
            }
            .padding(Space.l)
            .background(selectedOption == index ? Color.brandPrimary.opacity(0.1) : Color.bgPrimary)
            .cornerRadius(Radius.m)
            .overlay(
                RoundedRectangle(cornerRadius: Radius.m)
                    .stroke(
                        selectedOption == index ? Color.brandPrimary : Color.bgTertiary,
                        lineWidth: selectedOption == index ? 2 : 1
                    )
            )
        }
        .buttonStyle(.plain)
        .scaleEffect(selectedOption == index ? 0.97 : 1.0)
        .animation(.easeOut(duration: 0.1), value: selectedOption)
    }
    
    private func qualityColors(_ quality: Double) -> [Color] {
        if quality >= 0.9 {
            return [Color.successBg, Color.successText]
        } else if quality >= 0.7 {
            return [Color.blue, Color.successBg]
        } else if quality >= 0.5 {
            return [Color.warningText, Color.blue]
        } else {
            return [Color.dangerText, Color.warningText]
        }
    }
    
    private var timeString: String {
        let minutes = timeElapsed / 60
        let seconds = timeElapsed % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            if !isPaused {
                timeElapsed += 1
            }
        }
    }
    
    private func handleNext() {
        guard let selected = selectedOption else { return }
        
        let newAnswers = answers + [selected]
        
        if isLastUnit {
            // TODO: 导航到结果页面
            navigationPath.removeLast()
        } else {
            answers = newAnswers
            currentUnit += 1
            selectedOption = nil
        }
    }
}

#Preview {
    let mockUnits = [
        PracticeUnit(
            id: 0,
            original: "春眠不觉晓，处处闻啼鸟",
            options: [
                ("春眠不觉晓，处处闻啼鸟", 1.0),
                ("春眠不知晓，处处闻鸟鸣", 0.75),
                ("春天睡觉不觉天亮，到处听到鸟叫", 0.5),
                ("春天睡懒觉，周围都是鸟", 0.3)
            ]
        )
    ]
    
    NavigationStack {
        PracticeSessionView(units: mockUnits, navigationPath: .constant(NavigationPath()))
    }
}

