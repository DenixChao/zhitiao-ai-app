import { useState } from 'react';
import { Search } from 'lucide-react';
import { QuoteCard } from './components/QuoteCard';
import { FilterChip } from './components/FilterChip';
import { Button } from './components/Button';
import { mockQuotes, categories, type Quote } from './data/mockQuotes';
import { QuoteDetailView } from './views/QuoteDetailView';
import { SelectionView } from './views/SelectionView';
import { GenerationView } from './views/GenerationView';
import { GenerationResultView } from './views/GenerationResultView';

type View = 'list' | 'detail' | 'selection' | 'generating' | 'result';

export default function App() {
  const [currentView, setCurrentView] = useState<View>('list');
  const [selectedQuote, setSelectedQuote] = useState<Quote | null>(null);
  const [selectedCategory, setSelectedCategory] = useState('全部');
  const [searchQuery, setSearchQuery] = useState('');

  // Filter quotes based on selected category and search query
  const filteredQuotes = mockQuotes.filter((quote) => {
    const matchesCategory = selectedCategory === '全部' || quote.category === selectedCategory;
    const matchesSearch =
      searchQuery === '' ||
      quote.quote.includes(searchQuery) ||
      quote.author.includes(searchQuery) ||
      quote.theme.includes(searchQuery);
    return matchesCategory && matchesSearch;
  });

  const handleQuoteClick = (quote: Quote) => {
    setSelectedQuote(quote);
    setCurrentView('detail');
  };

  const handleStartLearning = () => {
    setCurrentView('selection');
  };

  const handleSelectionComplete = (selections: string[]) => {
    console.log('Selections:', selections);
    setCurrentView('generating');
  };

  const handleGenerationComplete = () => {
    setCurrentView('result');
  };

  const handleBackToList = () => {
    setCurrentView('list');
    setSelectedQuote(null);
  };

  const handlePractice = () => {
    alert('练习功能即将推出！');
    handleBackToList();
  };

  const handleRegenerate = () => {
    setCurrentView('generating');
  };

  // Render different views based on current state
  if (currentView === 'detail' && selectedQuote) {
    return (
      <QuoteDetailView
        quote={selectedQuote}
        onBack={handleBackToList}
        onStartLearning={handleStartLearning}
      />
    );
  }

  if (currentView === 'selection' && selectedQuote) {
    return (
      <SelectionView
        quote={selectedQuote}
        onComplete={handleSelectionComplete}
      />
    );
  }

  if (currentView === 'generating') {
    return (
      <GenerationView
        onComplete={handleGenerationComplete}
        onCancel={handleBackToList}
      />
    );
  }

  if (currentView === 'result') {
    return (
      <GenerationResultView
        onRegenerate={handleRegenerate}
        onPractice={handlePractice}
        remainingRegenerations={2}
      />
    );
  }

  // Default: Quote List View
  return (
    <div className="min-h-screen bg-[var(--background-secondary)]">
      {/* Navigation Bar */}
      <header className="bg-white sticky top-0 z-10 shadow-[var(--shadow-sm)]">
        <div className="max-w-screen-sm mx-auto px-4 py-4">
          <div className="flex items-center justify-between">
            <h1 className="text-[var(--text-primary)]">名句库</h1>
            <Button
              variant="icon"
              onClick={() => {
                const input = document.getElementById('search-input');
                if (input) input.focus();
              }}
            >
              <Search className="w-5 h-5" />
            </Button>
          </div>
        </div>

        {/* Search Bar */}
        <div className="max-w-screen-sm mx-auto px-4 pb-4">
          <div className="relative">
            <input
              id="search-input"
              type="text"
              placeholder="搜索名句、作者或主题..."
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              className="w-full h-[44px] px-4 pl-10 bg-[var(--background-secondary)] border border-[var(--background-tertiary)] rounded-[var(--radius-md)] text-[var(--text-primary)] placeholder:text-[var(--text-tertiary)] focus:outline-none focus:border-[var(--brand-primary)] focus:border-2 transition-all"
            />
            <Search className="w-4 h-4 text-[var(--text-tertiary)] absolute left-3 top-1/2 -translate-y-1/2" />
          </div>
        </div>

        {/* Filter Bar */}
        <div className="max-w-screen-sm mx-auto">
          <div className="flex gap-2 overflow-x-auto px-4 pb-3 scrollbar-hide">
            {categories.map((category) => (
              <FilterChip
                key={category}
                label={category}
                active={selectedCategory === category}
                onClick={() => setSelectedCategory(category)}
              />
            ))}
          </div>
        </div>
      </header>

      {/* Content Area */}
      <main className="max-w-screen-sm mx-auto px-4 py-4">
        {/* Quote List */}
        {filteredQuotes.length > 0 ? (
          <div className="space-y-3">
            {filteredQuotes.map((quote) => (
              <QuoteCard
                key={quote.id}
                author={quote.author}
                dynasty={quote.dynasty}
                quote={quote.quote}
                difficulty={quote.difficulty}
                theme={quote.theme}
                onStart={() => handleQuoteClick(quote)}
              />
            ))}
          </div>
        ) : (
          // Empty State
          <div className="flex flex-col items-center justify-center py-16 px-4">
            <div className="w-40 h-40 mb-6 flex items-center justify-center">
              <svg
                viewBox="0 0 160 160"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
                className="w-full h-full"
              >
                <circle
                  cx="80"
                  cy="80"
                  r="60"
                  stroke="var(--background-tertiary)"
                  strokeWidth="2"
                  fill="none"
                />
                <path
                  d="M60 70 L80 90 L100 70"
                  stroke="var(--text-tertiary)"
                  strokeWidth="3"
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  fill="none"
                />
                <circle cx="60" cy="60" r="3" fill="var(--text-tertiary)" />
                <circle cx="100" cy="60" r="3" fill="var(--text-tertiary)" />
              </svg>
            </div>
            <h3 className="text-[var(--text-secondary)] mb-2">未找到相关名句</h3>
            <p className="text-[var(--text-tertiary)] text-sm text-center mb-6">
              试试其他关键词或浏览不同分类
            </p>
            <Button variant="primary" onClick={() => setSearchQuery('')}>
              清除搜索
            </Button>
          </div>
        )}
      </main>

      {/* Bottom Safe Area Spacer */}
      <div className="h-8"></div>

      {/* Custom scrollbar hiding */}
      <style>{`
        .scrollbar-hide::-webkit-scrollbar {
          display: none;
        }
        .scrollbar-hide {
          -ms-overflow-style: none;
          scrollbar-width: none;
        }
      `}</style>
    </div>
  );
}
