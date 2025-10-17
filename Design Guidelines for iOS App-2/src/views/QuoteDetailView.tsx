import { ArrowLeft, Star, BookOpen, Lightbulb } from 'lucide-react';
import { Button } from '../components/Button';
import { Quote } from '../data/mockQuotes';

interface QuoteDetailViewProps {
  quote: Quote;
  onBack: () => void;
  onStartLearning: () => void;
}

export function QuoteDetailView({ quote, onBack, onStartLearning }: QuoteDetailViewProps) {
  const backgroundStory = `${quote.author}是${quote.dynasty}著名诗人，这句诗出自其代表作品。当时正值人生低谷时期，通过这句诗表达了积极向上的人生态度和对未来的信心。这种精神至今仍能激励我们面对困难时保持乐观。`;

  const scenarios = ['议论文开头', '写人记事', '抒情段落', '结尾升华'];
  const difficulty = quote.difficulty === '小学' ? 1 : quote.difficulty === '初中' ? 2 : 3;

  return (
    <div className="min-h-screen bg-[var(--background-secondary)] pb-24">
      {/* Navigation Bar */}
      <header className="bg-white sticky top-0 z-10 shadow-[var(--shadow-sm)]">
        <div className="max-w-screen-sm mx-auto px-4 py-4 flex items-center justify-between">
          <button
            onClick={onBack}
            className="w-10 h-10 flex items-center justify-center rounded-full hover:bg-[var(--background-secondary)] transition-colors"
          >
            <ArrowLeft className="w-5 h-5 text-[var(--text-secondary)]" />
          </button>
          <button className="w-10 h-10 flex items-center justify-center rounded-full hover:bg-[var(--background-secondary)] transition-colors">
            <Star className="w-5 h-5 text-[var(--text-secondary)]" />
          </button>
        </div>
      </header>

      {/* Content */}
      <main className="max-w-screen-sm mx-auto px-4 py-4 space-y-5">
        {/* Quote Card */}
        <div className="bg-white rounded-[var(--radius-lg)] shadow-[var(--shadow-md)] p-4">
          <div className="flex items-center gap-2 mb-3">
            <div className="w-8 h-8 rounded-full bg-gradient-to-br from-[var(--brand-primary)] to-[var(--brand-accent)] flex items-center justify-center shrink-0">
              <span className="text-white text-sm">{quote.author.charAt(0)}</span>
            </div>
            <div className="flex-1 min-w-0">
              <div className="text-[var(--text-primary)]">{quote.author}</div>
              <div className="text-[var(--text-tertiary)] text-sm">{quote.dynasty}</div>
            </div>
          </div>
          <p className="text-[var(--text-primary)] text-lg leading-[1.6] tracking-[-0.3px] mb-3">
            {quote.quote}
          </p>
          <div className="flex items-center gap-2">
            <span className="px-2 py-1.5 bg-[var(--background-secondary)] text-[var(--text-secondary)] text-xs rounded-lg">
              {quote.difficulty}
            </span>
            <span className="px-2 py-1.5 bg-[var(--background-secondary)] text-[var(--text-secondary)] text-xs rounded-lg">
              {quote.theme}
            </span>
          </div>
        </div>

        {/* Background Story */}
        <div className="bg-[var(--background-secondary)] rounded-xl p-5 mx-4">
          <div className="flex items-center gap-2 mb-3">
            <BookOpen className="w-5 h-5 text-[var(--brand-primary)]" />
            <h3 className="text-[var(--text-primary)]">背景故事</h3>
          </div>
          <p className="text-[var(--text-secondary)] leading-[1.8]">{backgroundStory}</p>
        </div>

        {/* Usage Scenarios */}
        <div className="bg-white rounded-xl p-5 mx-4">
          <div className="flex items-center gap-2 mb-3">
            <Lightbulb className="w-5 h-5 text-[var(--brand-primary)]" />
            <h3 className="text-[var(--text-primary)]">适用场景</h3>
          </div>
          <div className="flex flex-wrap gap-2">
            {scenarios.map((scenario) => (
              <span
                key={scenario}
                className="px-3 py-2 bg-white border border-[var(--background-tertiary)] text-[var(--text-secondary)] rounded-lg text-sm"
              >
                {scenario}
              </span>
            ))}
          </div>
        </div>

        {/* Difficulty Indicator */}
        <div className="bg-white rounded-xl p-5 mx-4">
          <h3 className="text-[var(--text-secondary)] mb-3">难度等级</h3>
          <div className="flex items-center gap-1">
            {[1, 2, 3].map((level) => (
              <Star
                key={level}
                className={`w-5 h-5 ${
                  level <= difficulty
                    ? 'fill-[var(--brand-accent)] text-[var(--brand-accent)]'
                    : 'text-[var(--background-tertiary)]'
                }`}
              />
            ))}
          </div>
        </div>
      </main>

      {/* Bottom Action */}
      <div className="fixed bottom-0 left-0 right-0 bg-white/80 backdrop-blur-md border-t border-[var(--background-tertiary)] z-10">
        <div className="max-w-screen-sm mx-auto p-4">
          <Button variant="primary" className="w-full" onClick={onStartLearning}>
            开始学习
          </Button>
        </div>
      </div>
    </div>
  );
}
