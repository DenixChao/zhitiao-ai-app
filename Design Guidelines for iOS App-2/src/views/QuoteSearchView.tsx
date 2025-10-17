import { useState } from 'react';
import { Search, X, ArrowLeft } from 'lucide-react';
import { QuoteCard } from '../components/QuoteCard';
import { mockQuotes, type Quote } from '../data/mockQuotes';

interface QuoteSearchViewProps {
  onBack?: () => void;
  onQuoteClick: (quote: Quote) => void;
  isModal?: boolean;
}

const hotSearches = ['李白', '苏轼', '励志', '人生哲理', '自然'];

export function QuoteSearchView({ onBack, onQuoteClick, isModal = false }: QuoteSearchViewProps) {
  const [searchQuery, setSearchQuery] = useState('');
  const [searchHistory, setSearchHistory] = useState<string[]>([
    '天生我材必有用',
    '苏轼',
  ]);

  const results = searchQuery
    ? mockQuotes.filter(
        (quote) =>
          quote.quote.includes(searchQuery) ||
          quote.author.includes(searchQuery) ||
          quote.theme.includes(searchQuery) ||
          quote.category.includes(searchQuery)
      )
    : [];

  const handleSearch = (query: string) => {
    setSearchQuery(query);
    if (query && !searchHistory.includes(query)) {
      setSearchHistory([query, ...searchHistory.slice(0, 4)]);
    }
  };

  const handleClearHistory = () => {
    setSearchHistory([]);
  };

  const handleDeleteHistoryItem = (item: string) => {
    setSearchHistory(searchHistory.filter((h) => h !== item));
  };

  return (
    <div className="min-h-screen bg-[var(--background-secondary)]">
      {/* Navigation Bar with Search */}
      <header className="bg-white sticky top-0 z-10 shadow-[var(--shadow-sm)]">
        <div className="max-w-screen-sm mx-auto px-4 py-3">
          <div className="flex items-center gap-3">
            {!isModal && onBack && (
              <button
                onClick={onBack}
                className="w-10 h-10 flex items-center justify-center rounded-full hover:bg-[var(--background-secondary)]"
              >
                <ArrowLeft className="w-5 h-5 text-[var(--text-secondary)]" />
              </button>
            )}
            
            <div className="flex-1 relative">
              <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-[var(--text-tertiary)]" />
              <input
                type="text"
                autoFocus
                placeholder="搜索名句、作者或主题..."
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
                className="w-full h-[44px] pl-10 pr-10 bg-[var(--background-secondary)] rounded-xl text-[var(--text-primary)] placeholder:text-[var(--text-tertiary)] focus:outline-none"
              />
              {searchQuery && (
                <button
                  onClick={() => setSearchQuery('')}
                  className="absolute right-3 top-1/2 -translate-y-1/2"
                >
                  <X className="w-4 h-4 text-[var(--text-tertiary)]" />
                </button>
              )}
            </div>
          </div>
        </div>
      </header>

      <div className="max-w-screen-sm mx-auto px-4 py-4">
        {!searchQuery ? (
          // Default State: Hot Searches & History
          <div className="space-y-6">
            {/* Hot Searches */}
            <div>
              <h3 className="text-[var(--text-primary)] mb-3">热门搜索</h3>
              <div className="flex flex-wrap gap-2">
                {hotSearches.map((term) => (
                  <button
                    key={term}
                    onClick={() => handleSearch(term)}
                    className="px-4 py-2 bg-[var(--background-secondary)] text-[var(--text-secondary)] rounded-2xl hover:bg-[var(--background-tertiary)] transition-colors"
                  >
                    {term}
                  </button>
                ))}
              </div>
            </div>

            {/* Search History */}
            {searchHistory.length > 0 && (
              <div>
                <div className="flex items-center justify-between mb-3">
                  <h3 className="text-[var(--text-primary)]">搜索历史</h3>
                  <button
                    onClick={handleClearHistory}
                    className="text-sm text-[var(--brand-primary)]"
                  >
                    清空
                  </button>
                </div>
                <div className="bg-white rounded-xl overflow-hidden">
                  {searchHistory.map((item, index) => (
                    <div
                      key={index}
                      className="flex items-center justify-between h-11 px-4 border-b border-[var(--background-tertiary)] last:border-0"
                    >
                      <button
                        onClick={() => handleSearch(item)}
                        className="flex-1 text-left text-[var(--text-primary)]"
                      >
                        {item}
                      </button>
                      <button
                        onClick={() => handleDeleteHistoryItem(item)}
                        className="w-8 h-8 flex items-center justify-center"
                      >
                        <X className="w-4 h-4 text-[var(--text-tertiary)]" />
                      </button>
                    </div>
                  ))}
                </div>
              </div>
            )}
          </div>
        ) : results.length > 0 ? (
          // Search Results
          <div>
            <h3 className="text-[var(--text-primary)] mb-4">
              搜索结果 ({results.length}条)
            </h3>
            <div className="space-y-3">
              {results.map((quote) => (
                <QuoteCard
                  key={quote.id}
                  author={quote.author}
                  dynasty={quote.dynasty}
                  quote={quote.quote}
                  difficulty={quote.difficulty}
                  theme={quote.theme}
                  onStart={() => onQuoteClick(quote)}
                />
              ))}
            </div>
          </div>
        ) : (
          // Empty Results
          <div className="flex flex-col items-center justify-center py-16">
            <Search className="w-16 h-16 text-[var(--text-tertiary)] mb-4" />
            <h3 className="text-[var(--text-secondary)] mb-2">未找到相关名句</h3>
            <p className="text-[var(--text-tertiary)] text-sm">试试其他关键词</p>
          </div>
        )}
      </div>
    </div>
  );
}
