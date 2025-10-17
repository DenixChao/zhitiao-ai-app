import { useState } from 'react';
import { ChevronDown, ChevronUp } from 'lucide-react';
import { Button } from '../components/Button';
import { CircularProgress } from '../components/CircularProgress';
import { cn } from '../components/ui/utils';

interface GenerationResultViewProps {
  onRegenerate?: () => void;
  onPractice: () => void;
  remainingRegenerations?: number;
}

export function GenerationResultView({
  onRegenerate,
  onPractice,
  remainingRegenerations = 2,
}: GenerationResultViewProps) {
  const [showSuggestions, setShowSuggestions] = useState(false);

  const overallScore = 87;
  const dimensionScores = [
    { icon: '💭', label: '思想深刻', score: 22, max: 25 },
    { icon: '🎨', label: '表达优美', score: 21, max: 25 },
    { icon: '🔗', label: '逻辑连贯', score: 23, max: 25 },
    { icon: '✨', label: '文采飞扬', score: 21, max: 25 },
  ];

  const generatedText = `温暖的阳光洒在古老的书页上，李白的诗句跃然纸上："天生我材必有用，千金散尽还复来。"这句话如同一盏明灯，照亮了我迷茫的内心。

每个人都是独一无二的存在，都有自己的价值和使命。就像李白所说，我们天生就被赋予了某种才能，只是需要时间去发现、去培养。即使在人生的低谷，即使遇到挫折和困难，我们也应该相信自己的价值，相信终有一天能够发光发热。

这种积极乐观的人生态度，正是我们在成长道路上最需要的精神力量。让我们带着这份信念，勇敢地追求梦想，创造属于自己的精彩人生。`;

  const suggestions = [
    '可以增加更多个人经历的具体例子',
    '结尾部分可以进一步升华主题',
    '适当运用修辞手法增强表现力',
  ];

  const wordCount = generatedText.replace(/\s/g, '').length;

  return (
    <div className="min-h-screen bg-[var(--background-secondary)] pb-32">
      <div className="max-w-screen-sm mx-auto px-4 py-6 space-y-5">
        {/* Score Section */}
        <div className="bg-white rounded-[var(--radius-lg)] shadow-[var(--shadow-md)] p-6">
          {/* Overall Score */}
          <div className="flex flex-col items-center mb-6">
            <CircularProgress score={overallScore} size={120} />
          </div>

          {/* Dimension Scores */}
          <div className="grid grid-cols-2 gap-3">
            {dimensionScores.map((dimension) => (
              <div key={dimension.label} className="flex flex-col items-center text-center">
                <span className="text-2xl mb-1">{dimension.icon}</span>
                <span className="text-xs text-[var(--text-secondary)] mb-1">{dimension.label}</span>
                <span className="text-sm text-[var(--text-primary)]">
                  {dimension.score}
                  <span className="text-[var(--text-tertiary)] text-xs">/{dimension.max}</span>
                </span>
              </div>
            ))}
          </div>
        </div>

        {/* Generated Content */}
        <div className="bg-gradient-to-b from-white to-[var(--background-secondary)]/5 rounded-2xl shadow-[var(--shadow-sm)] p-5">
          <div className="space-y-4">
            {generatedText.split('\n\n').map((paragraph, index) => (
              <p
                key={index}
                className="text-[var(--text-primary)] leading-[1.8] first:indent-8"
              >
                {paragraph}
              </p>
            ))}
          </div>
          
          <div className="mt-4 text-right">
            <span className="text-xs text-[var(--text-tertiary)]">共 {wordCount} 字</span>
          </div>
        </div>

        {/* Suggestions Section */}
        <div className="bg-white rounded-2xl shadow-[var(--shadow-sm)] overflow-hidden">
          <button
            onClick={() => setShowSuggestions(!showSuggestions)}
            className="w-full px-5 py-4 flex items-center justify-between hover:bg-[var(--background-secondary)] transition-colors"
          >
            <div className="flex items-center gap-2">
              <span>💡</span>
              <span className="text-[var(--text-primary)]">改进建议</span>
            </div>
            {showSuggestions ? (
              <ChevronUp className="w-5 h-5 text-[var(--text-secondary)]" />
            ) : (
              <ChevronDown className="w-5 h-5 text-[var(--text-secondary)]" />
            )}
          </button>

          {showSuggestions && (
            <div className="px-5 pb-4 space-y-2 animate-in slide-in-from-top duration-300">
              {suggestions.map((suggestion, index) => (
                <div key={index} className="flex gap-2 text-[var(--text-secondary)] text-sm">
                  <span>•</span>
                  <span>{suggestion}</span>
                </div>
              ))}
            </div>
          )}
        </div>
      </div>

      {/* Bottom Actions */}
      <div className="fixed bottom-0 left-0 right-0 bg-white border-t border-[var(--background-tertiary)] z-10">
        <div className="max-w-screen-sm mx-auto p-4 space-y-3">
          {remainingRegenerations > 0 && onRegenerate && (
            <Button variant="secondary" className="w-full" onClick={onRegenerate}>
              重新生成 (剩余 {remainingRegenerations} 次)
            </Button>
          )}
          <Button variant="primary" className="w-full" onClick={onPractice}>
            开始练习
          </Button>
        </div>
      </div>
    </div>
  );
}
