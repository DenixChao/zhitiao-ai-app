import SwiftUI

struct QuoteSearchView: View {
    @Binding var navigationPath: NavigationPath
    @State private var searchQuery: String = ""
    @State private var searchHistory: [String] = ["天生我材必有用", "苏轼"]
    @FocusState private var isSearchFocused: Bool
    
    let hotSearches = ["李白", "苏轼", "励志", "人生哲理", "自然"]
    
    var searchResults: [Quote] {
        guard !searchQuery.isEmpty else { return [] }
        return MockData.quotes.filter { quote in
            quote.content.contains(searchQuery) ||
            quote.author.contains(searchQuery) ||
            quote.theme.contains(searchQuery)
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // 搜索栏
            HStack(spacing: Space.m) {
                // 搜索框
                HStack(spacing: Space.s) {
                    Image(systemName: "magnifyingglass")
                        .font(.body)
                        .foregroundColor(.textTertiary)
                    
                    TextField("搜索名句、作者或主题...", text: $searchQuery)
                        .font(.body)
                        .foregroundColor(.textPrimary)
                        .focused($isSearchFocused)
                    
                    if !searchQuery.isEmpty {
                        Button(action: { searchQuery = "" }) {
                            Image(systemName: "xmark.circle.fill")
                                .font(.body)
                                .foregroundColor(.textTertiary)
                        }
                    }
                }
                .padding(.horizontal, Space.m)
                .padding(.vertical, 10)
                .background(Color.bgSecondary)
                .cornerRadius(Radius.m)
            }
            .padding(Space.l)
            .background(Color.bgPrimary)
            .shadow(color: Color.black.opacity(0.05), radius: 2, y: 1)
            
            // 内容区域
            ScrollView {
                if searchQuery.isEmpty {
                    // 默认状态：热门搜索 + 历史
                    VStack(alignment: .leading, spacing: Space.xl) {
                        // 热门搜索
                        VStack(alignment: .leading, spacing: Space.m) {
                            Text("热门搜索")
                                .font(.headline)
                                .foregroundColor(.textPrimary)
                            
                            FlowLayout(spacing: Space.s) {
                                ForEach(hotSearches, id: \.self) { term in
                                    Button(action: { performSearch(term) }) {
                                        Text(term)
                                            .font(.body)
                                            .foregroundColor(.textSecondary)
                                            .padding(.horizontal, Space.l)
                                            .padding(.vertical, Space.s)
                                            .background(Color.bgSecondary)
                                            .cornerRadius(Radius.pill)
                                    }
                                }
                            }
                        }
                        
                        // 搜索历史
                        if !searchHistory.isEmpty {
                            VStack(alignment: .leading, spacing: Space.m) {
                                HStack {
                                    Text("搜索历史")
                                        .font(.headline)
                                        .foregroundColor(.textPrimary)
                                    
                                    Spacer()
                                    
                                    Button(action: { searchHistory.removeAll() }) {
                                        Text("清空")
                                            .font(.footnote)
                                            .foregroundColor(.brandPrimary)
                                    }
                                }
                                
                                VStack(spacing: 0) {
                                    ForEach(Array(searchHistory.enumerated()), id: \.offset) { index, item in
                                        HStack {
                                            Button(action: { performSearch(item) }) {
                                                Text(item)
                                                    .font(.body)
                                                    .foregroundColor(.textPrimary)
                                                    .frame(maxWidth: .infinity, alignment: .leading)
                                            }
                                            
                                            Button(action: { deleteHistoryItem(item) }) {
                                                Image(systemName: "xmark")
                                                    .font(.caption1)
                                                    .foregroundColor(.textTertiary)
                                                    .frame(width: 32, height: 32)
                                            }
                                        }
                                        .padding(.horizontal, Space.l)
                                        .frame(height: 44)
                                        
                                        if index < searchHistory.count - 1 {
                                            Divider()
                                                .padding(.leading, Space.l)
                                        }
                                    }
                                }
                                .background(Color.bgPrimary)
                                .cornerRadius(Radius.m)
                            }
                        }
                    }
                    .padding(Space.l)
                } else if !searchResults.isEmpty {
                    // 搜索结果
                    VStack(alignment: .leading, spacing: Space.l) {
                        Text("搜索结果 (\(searchResults.count)条)")
                            .font(.headline)
                            .foregroundColor(.textPrimary)
                            .padding(.horizontal, Space.l)
                        
                        LazyVStack(spacing: Space.m) {
                            ForEach(searchResults) { quote in
                                QuoteCard(quote: quote)
                                    .onTapGesture {
                                        navigationPath.append(Route.quoteDetail(quote))
                                    }
                            }
                        }
                        .padding(.horizontal, Space.l)
                    }
                    .padding(.top, Space.l)
                } else {
                    // 空状态
                    VStack(spacing: Space.l) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 64))
                            .foregroundColor(.textTertiary)
                        
                        Text("未找到相关名句")
                            .font(.headline)
                            .foregroundColor(.textSecondary)
                        
                        Text("试试其他关键词")
                            .font(.footnote)
                            .foregroundColor(.textTertiary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 100)
                }
            }
            .background(Color.bgSecondary)
        }
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            isSearchFocused = true
        }
    }
    
    private func performSearch(_ query: String) {
        searchQuery = query
        if !searchHistory.contains(query) {
            searchHistory.insert(query, at: 0)
            if searchHistory.count > 5 {
                searchHistory.removeLast()
            }
        }
    }
    
    private func deleteHistoryItem(_ item: String) {
        searchHistory.removeAll { $0 == item }
    }
}

#Preview {
    NavigationStack {
        QuoteSearchView(navigationPath: .constant(NavigationPath()))
    }
}

