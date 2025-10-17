import { useState, useEffect } from 'react';
import { Search } from 'lucide-react';
import { QuoteCard } from './components/QuoteCard';
import { FilterChip } from './components/FilterChip';
import { Button } from './components/Button';
import { LevelUpModal } from './components/LevelUpModal';
import { mockQuotes, categories, type Quote } from './data/mockQuotes';

// View imports
import { SplashView } from './views/SplashView';
import { OnboardingView } from './views/OnboardingView';
import { AuthEmailView } from './views/AuthEmailView';
import { AuthVerifyCodeView } from './views/AuthVerifyCodeView';
import { AuthGradeView } from './views/AuthGradeView';
import { QuoteDetailView } from './views/QuoteDetailView';
import { QuoteSearchView } from './views/QuoteSearchView';
import { SelectionView } from './views/SelectionView';
import { GenerationView } from './views/GenerationView';
import { GenerationResultView } from './views/GenerationResultView';
import { PracticeIntroView } from './views/PracticeIntroView';
import { PracticeSessionView } from './views/PracticeSessionView';
import { PracticeResultView } from './views/PracticeResultView';
import { SettingsView } from './views/SettingsView';
import { ProfileStatsView } from './views/ProfileStatsView';
import { MainTabView } from './views/MainTabView';

type AppView =
  | 'splash'
  | 'onboarding'
  | 'auth-email'
  | 'auth-verify'
  | 'auth-grade'
  | 'main'
  | 'quote-detail'
  | 'quote-search'
  | 'selection'
  | 'generating'
  | 'result'
  | 'practice-intro'
  | 'practice-session'
  | 'practice-result'
  | 'settings'
  | 'stats';

type Tab = 'quotes' | 'practice' | 'profile';

export default function App() {
  const [currentView, setCurrentView] = useState<AppView>('splash');
  const [activeTab, setActiveTab] = useState<Tab>('quotes');
  const [selectedQuote, setSelectedQuote] = useState<Quote | null>(null);
  const [selectedCategory, setSelectedCategory] = useState('全部');
  const [searchQuery, setSearchQuery] = useState('');
  const [userEmail, setUserEmail] = useState('');
  const [userGrade, setUserGrade] = useState('初二');
  const [showLevelUpModal, setShowLevelUpModal] = useState(false);
  
  // Search Modal states
  const [showSearchModal, setShowSearchModal] = useState(false);
  const [searchModalView, setSearchModalView] = useState<'search' | 'detail' | 'selection' | 'generating' | 'result'>('search');
  const [searchSelectedQuote, setSearchSelectedQuote] = useState<Quote | null>(null);

  // Mock generated text
  const generatedText = `温暖的阳光洒在古老的书页上，李白的诗句跃然纸上："天生我材必有用，千金散尽还复来。"这句话如同一盏明灯，照亮了我迷茫的内心。\n\n每个人都是独一无二的存在，都有自己的价值和使命。就像李白所说，我们天生就被赋予了某种才能，只是需要时间去发现、去培养。即使在人生的低谷，即使遇到挫折和困难，我们也应该相信自己的价值，相信终有一天能够发光发热。\n\n这种积极乐观的人生态度，正是我们在成长道路上最需要的精神力量。让我们带着这份信念，勇敢地追求梦想，创造属于自己的精彩人生。`;

  // Mock practice units
  const practiceUnits = [
    {
      id: 1,
      original: '温暖的阳光洒在古老的书页上',
      options: [
        { text: '温暖的阳光洒在古老的书页上', quality: 1.0 },
        { text: '温暖的光线照在古老的书本上', quality: 0.75 },
        { text: '阳光照在书页上', quality: 0.5 },
        { text: '光线很温暖', quality: 0.25 },
      ],
    },
    {
      id: 2,
      original: '每个人都是独一无二的存在',
      options: [
        { text: '每个人都是独一无二的存在', quality: 1.0 },
        { text: '每个人都是特别的', quality: 0.75 },
        { text: '人人都不同', quality: 0.5 },
        { text: '大家都很特殊', quality: 0.25 },
      ],
    },
  ];

  // Initialize app
  useEffect(() => {
    const timer = setTimeout(() => {
      const hasSeenOnboarding = localStorage.getItem('hasSeenOnboarding');
      const isLoggedIn = localStorage.getItem('userEmail');
      
      if (!hasSeenOnboarding) {
        setCurrentView('onboarding');
      } else if (!isLoggedIn) {
        setCurrentView('auth-email');
      } else {
        setUserEmail(isLoggedIn);
        setCurrentView('main');
      }
    }, 2000); // Show splash for 2 seconds

    return () => clearTimeout(timer);
  }, []);

  // Filter quotes
  const filteredQuotes = mockQuotes.filter((quote) => {
    const matchesCategory = selectedCategory === '全部' || quote.category === selectedCategory;
    const matchesSearch =
      searchQuery === '' ||
      quote.quote.includes(searchQuery) ||
      quote.author.includes(searchQuery) ||
      quote.theme.includes(searchQuery);
    return matchesCategory && matchesSearch;
  });

  // Navigation handlers
  const handleOnboardingComplete = () => {
    localStorage.setItem('hasSeenOnboarding', 'true');
    setCurrentView('auth-email');
  };

  const handleEmailSubmit = (email: string) => {
    setUserEmail(email);
    setCurrentView('auth-verify');
  };

  const handleVerifyCode = (code: string) => {
    if (code === '123456') {
      const isNewUser = !localStorage.getItem('userEmail');
      localStorage.setItem('userEmail', userEmail);
      setCurrentView(isNewUser ? 'auth-grade' : 'main');
    }
  };

  const handleGradeSelect = (stage: string, grade: string) => {
    setUserGrade(grade);
    localStorage.setItem('userGrade', grade);
    setCurrentView('main');
  };

  const handleQuoteClick = (quote: Quote) => {
    setSelectedQuote(quote);
    setCurrentView('quote-detail');
  };

  const handleSelectionComplete = (selections: string[]) => {
    console.log('Selections:', selections);
    setCurrentView('generating');
  };

  const handleGenerationComplete = () => {
    setCurrentView('result');
  };

  const handleStartPractice = () => {
    setCurrentView('practice-intro');
  };

  const handlePracticeComplete = (answers: number[]) => {
    console.log('Practice answers:', answers);
    setCurrentView('practice-result');
    // Simulate level up
    setTimeout(() => setShowLevelUpModal(true), 1000);
  };

  const handleLogout = () => {
    localStorage.removeItem('userEmail');
    setCurrentView('auth-email');
  };

  const handleTabChange = (tab: Tab) => {
    setActiveTab(tab);
    if (tab === 'practice') {
      // Show practice intro or history
      alert('练习功能：显示练习历史或开始新练习');
    }
  };

  const handleOpenSearch = () => {
    setShowSearchModal(true);
    setSearchModalView('search');
  };

  const handleCloseSearch = () => {
    setShowSearchModal(false);
    setTimeout(() => {
      setSearchModalView('search');
      setSearchSelectedQuote(null);
    }, 300);
  };

  const handleSearchQuoteClick = (quote: Quote) => {
    setSearchSelectedQuote(quote);
    setSearchModalView('detail');
  };

  const handleSearchStartLearning = () => {
    if (searchSelectedQuote) {
      setSearchModalView('selection');
    }
  };

  const handleSearchSelectionComplete = (selections: string[]) => {
    console.log('Search modal selections:', selections);
    setSearchModalView('generating');
    setTimeout(() => {
      setSearchModalView('result');
    }, 2000);
  };

  // Render current view
  const renderView = () => {
    switch (currentView) {
      case 'splash':
        return <SplashView />;

      case 'onboarding':
        return <OnboardingView onComplete={handleOnboardingComplete} />;

      case 'auth-email':
        return (
          <AuthEmailView
            onContinue={handleEmailSubmit}
            onBack={currentView === 'main' ? () => setCurrentView('main') : undefined}
          />
        );

      case 'auth-verify':
        return (
          <AuthVerifyCodeView
            email={userEmail}
            onVerify={handleVerifyCode}
            onBack={() => setCurrentView('auth-email')}
          />
        );

      case 'auth-grade':
        return <AuthGradeView onComplete={handleGradeSelect} />;

      case 'quote-detail':
        return selectedQuote ? (
          <QuoteDetailView
            quote={selectedQuote}
            onBack={() => setCurrentView('main')}
            onStartLearning={() => setCurrentView('selection')}
          />
        ) : null;

      case 'quote-search':
        return (
          <QuoteSearchView
            onBack={() => setCurrentView('main')}
            onQuoteClick={handleQuoteClick}
          />
        );

      case 'selection':
        return selectedQuote ? (
          <SelectionView quote={selectedQuote} onComplete={handleSelectionComplete} />
        ) : null;

      case 'generating':
        return (
          <GenerationView
            onComplete={handleGenerationComplete}
            onCancel={() => setCurrentView('main')}
          />
        );

      case 'result':
        return (
          <GenerationResultView
            onRegenerate={() => setCurrentView('generating')}
            onPractice={handleStartPractice}
            remainingRegenerations={2}
          />
        );

      case 'practice-intro':
        return (
          <PracticeIntroView
            onStart={() => setCurrentView('practice-session')}
            onBack={() => setCurrentView('result')}
            generatedText={generatedText}
            wordCount={generatedText.replace(/\s/g, '').length}
          />
        );

      case 'practice-session':
        return (
          <PracticeSessionView
            units={practiceUnits}
            onComplete={handlePracticeComplete}
            onCancel={() => setCurrentView('main')}
          />
        );

      case 'practice-result':
        return (
          <PracticeResultView
            score={87}
            accuracy={88}
            quality={85}
            speed={90}
            totalUnits={8}
            correctUnits={7}
            timeSpent={204}
            mistakes={[
              {
                unit: 3,
                your: '光线很温暖',
                correct: '温暖的阳光洒在古老的书页上',
              },
            ]}
            onRetry={() => setCurrentView('practice-session')}
            onHome={() => setCurrentView('main')}
          />
        );

      case 'settings':
        return (
          <SettingsView
            userEmail={userEmail}
            currentGrade={userGrade}
            studyDays={12}
            onBack={() => setCurrentView('main')}
            onGradeChange={() => setCurrentView('auth-grade')}
            onViewStats={() => setCurrentView('stats')}
            onLogout={handleLogout}
          />
        );

      case 'stats':
        return (
          <ProfileStatsView
            onBack={() => setCurrentView('settings')}
            level={5}
            levelTitle="知识探索者"
            currentXP={480}
            nextLevelXP={500}
            totalQuotes={12}
            totalParagraphs={8}
            totalPractices={45}
            averageAccuracy={96}
            studyDays={12}
            streak={7}
          />
        );

      case 'main':
      default:
        // Main tab view with quotes list
        return (
          <MainTabView activeTab={activeTab} onTabChange={handleTabChange} onSearchClick={handleOpenSearch}>
            {activeTab === 'quotes' ? (
              <div className="min-h-screen bg-[var(--background-secondary)]">
                {/* Navigation Bar */}
                <header className="bg-white sticky top-0 z-10 shadow-[var(--shadow-sm)]">
                  <div className="max-w-screen-sm mx-auto px-4 py-4">
                    <h1 className="text-[var(--text-primary)]">名句库</h1>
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
                <main className="max-w-screen-sm mx-auto px-4 py-4 pb-20">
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
                    <div className="flex flex-col items-center justify-center py-16 px-4">
                      <div className="w-40 h-40 mb-6 flex items-center justify-center">
                        <svg viewBox="0 0 160 160" fill="none" className="w-full h-full">
                          <circle cx="80" cy="80" r="60" stroke="var(--background-tertiary)" strokeWidth="2" fill="none" />
                          <path d="M60 70 L80 90 L100 70" stroke="var(--text-tertiary)" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round" fill="none" />
                          <circle cx="60" cy="60" r="3" fill="var(--text-tertiary)" />
                          <circle cx="100" cy="60" r="3" fill="var(--text-tertiary)" />
                        </svg>
                      </div>
                      <h3 className="text-[var(--text-secondary)] mb-2">未找到相关名句</h3>
                      <p className="text-[var(--text-tertiary)] text-sm text-center mb-6">试试其他关键词或浏览不同分类</p>
                      <Button variant="primary" onClick={() => setSearchQuery('')}>
                        清除搜索
                      </Button>
                    </div>
                  )}
                </main>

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
            ) : activeTab === 'profile' ? (
              <SettingsView
                userEmail={userEmail}
                currentGrade={userGrade}
                studyDays={12}
                onBack={() => setActiveTab('quotes')}
                onGradeChange={() => setCurrentView('auth-grade')}
                onViewStats={() => setCurrentView('stats')}
                onLogout={handleLogout}
              />
            ) : (
              <div className="min-h-screen bg-[var(--background-secondary)] flex items-center justify-center">
                <p className="text-[var(--text-secondary)]">练习功能开发中...</p>
              </div>
            )}
          </MainTabView>
        );
    }
  };

  return (
    <>
      {renderView()}
      
      {/* Level Up Modal */}
      <LevelUpModal
        isOpen={showLevelUpModal}
        level={6}
        levelTitle="知识追求者"
        currentXP={20}
        nextLevelXP={600}
        rewards={['解锁新的名句主题', '每日生成次数 +1']}
        onClose={() => setShowLevelUpModal(false)}
      />

      {/* Search Modal */}
      {showSearchModal && (
        <div 
          className="fixed inset-0 bg-black/40 z-50 flex items-end"
          onClick={handleCloseSearch}
        >
          <div 
            className="w-full h-[90vh] bg-[var(--background-secondary)] rounded-t-3xl shadow-2xl overflow-hidden flex flex-col"
            onClick={(e) => e.stopPropagation()}
          >
            {/* Drag Indicator */}
            <div className="flex justify-center pt-3 pb-2 bg-white">
              <div className="w-10 h-1 bg-gray-300 rounded-full" />
            </div>
            
            {/* Modal Content */}
            <div className="flex-1 overflow-hidden">
              {searchModalView === 'search' && (
                <QuoteSearchView
                  isModal={true}
                  onQuoteClick={handleSearchQuoteClick}
                />
              )}
              
              {searchModalView === 'detail' && searchSelectedQuote && (
                <QuoteDetailView
                  quote={searchSelectedQuote}
                  onBack={() => setSearchModalView('search')}
                  onStartLearning={handleSearchStartLearning}
                />
              )}
              
              {searchModalView === 'selection' && searchSelectedQuote && (
                <SelectionView
                  quote={searchSelectedQuote}
                  onComplete={handleSearchSelectionComplete}
                />
              )}
              
              {searchModalView === 'generating' && (
                <GenerationView
                  onComplete={() => setSearchModalView('result')}
                  onCancel={handleCloseSearch}
                />
              )}
              
              {searchModalView === 'result' && (
                <GenerationResultView
                  onRegenerate={() => setSearchModalView('generating')}
                  onPractice={handleCloseSearch}
                  remainingRegenerations={2}
                />
              )}
            </div>
          </div>
        </div>
      )}
    </>
  );
}
