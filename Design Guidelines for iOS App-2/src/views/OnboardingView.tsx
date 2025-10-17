import { useState } from 'react';
import { BookOpen, Sparkles, Target } from 'lucide-react';
import { Button } from '../components/Button';
import { cn } from '../components/ui/utils';

interface OnboardingViewProps {
  onComplete: () => void;
}

const pages = [
  {
    icon: BookOpen,
    title: '海量名句库',
    description: '精选古诗文名句，涵盖小学到高中全年级，每句都有详细背景故事和适用场景',
  },
  {
    icon: Sparkles,
    title: 'AI智能生成',
    description: '根据你的选择，AI帮你生成个性化段落，让作文更有深度和文采',
  },
  {
    icon: Target,
    title: '回忆练习',
    description: '通过互动练习巩固记忆，让好句子真正成为你的写作素材',
  },
];

export function OnboardingView({ onComplete }: OnboardingViewProps) {
  const [currentPage, setCurrentPage] = useState(0);
  const [agreedToTerms, setAgreedToTerms] = useState(false);

  const CurrentIcon = pages[currentPage].icon;
  const isLastPage = currentPage === pages.length - 1;

  const handleNext = () => {
    if (isLastPage && agreedToTerms) {
      onComplete();
    } else if (!isLastPage) {
      setCurrentPage(currentPage + 1);
    }
  };

  return (
    <div className="min-h-screen bg-white flex flex-col">
      {/* Page Indicator */}
      <div className="flex items-center justify-center gap-2 pt-5 pb-8">
        {pages.map((_, index) => (
          <div
            key={index}
            className={cn(
              'rounded-full transition-all duration-300',
              index === currentPage
                ? 'w-3 h-3 bg-[var(--brand-primary)]'
                : 'w-2 h-2 bg-[var(--background-tertiary)]'
            )}
          />
        ))}
      </div>

      {/* Content */}
      <div className="flex-1 flex flex-col items-center justify-center px-8">
        {/* Feature Image */}
        <div className="w-[200px] h-[200px] flex items-center justify-center mb-6">
          <CurrentIcon className="w-32 h-32 text-[var(--brand-primary)]" strokeWidth={1.5} />
        </div>

        {/* Title */}
        <h2 className="text-[var(--text-primary)] text-center mb-3">
          {pages[currentPage].title}
        </h2>

        {/* Description */}
        <p className="text-[var(--text-secondary)] text-center leading-[1.6] max-w-[280px]">
          {pages[currentPage].description}
        </p>

        {/* Privacy Agreement (Last Page Only) */}
        {isLastPage && (
          <div className="mt-8">
            <label className="flex items-start gap-3 cursor-pointer">
              <input
                type="checkbox"
                checked={agreedToTerms}
                onChange={(e) => setAgreedToTerms(e.target.checked)}
                className="mt-1 w-5 h-5 rounded-md border-2 border-[var(--background-tertiary)] checked:bg-[var(--brand-primary)] checked:border-[var(--brand-primary)] cursor-pointer"
              />
              <span className="text-sm text-[var(--text-secondary)]">
                我已阅读并同意
                <a href="#" className="text-[var(--brand-primary)] underline mx-1">
                  《隐私政策》
                </a>
                和
                <a href="#" className="text-[var(--brand-primary)] underline ml-1">
                  《用户协议》
                </a>
              </span>
            </label>
          </div>
        )}
      </div>

      {/* Bottom Action */}
      <div className="p-4 pb-8">
        {isLastPage ? (
          <Button
            variant="primary"
            className="w-full"
            disabled={!agreedToTerms}
            onClick={handleNext}
          >
            开始使用
          </Button>
        ) : (
          <div className="flex items-center justify-between">
            <button
              onClick={() => setCurrentPage(pages.length - 1)}
              className="text-[var(--text-tertiary)] text-sm"
            >
              跳过
            </button>
            <div className="flex gap-2">
              {currentPage > 0 && (
                <Button
                  variant="tertiary"
                  onClick={() => setCurrentPage(currentPage - 1)}
                >
                  上一步
                </Button>
              )}
              <Button variant="primary" onClick={handleNext}>
                下一步
              </Button>
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
