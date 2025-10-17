import SwiftUI

struct DesignModal<Content: View>: View {
    @Binding var isPresented: Bool
    let title: String?
    let showCloseButton: Bool
    let content: () -> Content
    
    @State private var offsetY: CGFloat = 0
    
    init(
        isPresented: Binding<Bool>,
        title: String? = nil,
        showCloseButton: Bool = true,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self._isPresented = isPresented
        self.title = title
        self.showCloseButton = showCloseButton
        self.content = content
    }
    
    var body: some View {
        ZStack {
            // 遮罩层
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    dismiss()
                }
            
            // 内容区
            VStack(spacing: 0) {
                // 标题栏
                if let title = title {
                    HStack {
                        Text(title)
                            .font(.headline)
                            .foregroundColor(.textPrimary)
                        
                        Spacer()
                        
                        if showCloseButton {
                            Button(action: dismiss) {
                                Image(systemName: "xmark.circle.fill")
                                    .font(.headline)
                                    .foregroundColor(.textSecondary)
                            }
                        }
                    }
                    .padding(Space.l)
                    .background(.ultraThinMaterial)
                }
                
                // 内容
                ScrollView {
                    content()
                        .padding(Space.l)
                }
                .background(Color.bgPrimary)
            }
            .frame(maxWidth: .infinity, maxHeight: UIScreen.main.bounds.height * 0.8)
            .cornerRadius(Radius.xl)
            .shadow(color: .black.opacity(0.2), radius: 20, y: 10)
            .offset(y: offsetY)
            .gesture(
                DragGesture()
                    .onChanged { value in
                        if value.translation.height > 0 {
                            offsetY = value.translation.height
                        }
                    }
                    .onEnded { value in
                        if value.translation.height > 100 {
                            dismiss()
                        } else {
                            withAnimation(.spring()) {
                                offsetY = 0
                            }
                        }
                    }
            )
            .transition(.move(edge: .bottom))
        }
        .animation(.spring(), value: isPresented)
    }
    
    private func dismiss() {
        withAnimation {
            isPresented = false
        }
    }
}

// MARK: - Preview
#Preview {
    DesignModal(isPresented: .constant(true), title: "测试弹窗") {
        VStack(spacing: Space.l) {
            Text("这是一个测试弹窗")
                .font(.body)  // 17pt regular
            
            DesignButton("确定") { }
        }
    }
}

