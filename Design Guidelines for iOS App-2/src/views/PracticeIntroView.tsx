import { Brain, CheckCircle, Star, Timer, BarChart3 } from 'lucide-react';
import { Button } from '../components/Button';
import { ArrowLeft } from 'lucide-react';

interface PracticeIntroViewProps {
  onStart: () => void;
  onBack: () => void;
  generatedText: string;
  wordCount: number;
}

export function PracticeIntroView({ onStart, onBack, generatedText, wordCount }: PracticeIntroViewProps) {
  const preview = generatedText.split('\n\n')[0].slice(0, 50) + '...';

  const rules = [
    '文段将被拆分为 5-10 个单元',
    '每个单元有 4 个质量选项',
    '选择最接近原文的选项',
    '根据准确率和速度评分',
  ];

  const metrics = [
    { icon: CheckCircle, label: '准确率', weight: '25%' },
    { icon: Star, label: '质量分', weight: '25%' },
    { icon: Timer, label: '速度分', weight: '25%' },
    { icon: BarChart3, label: '综合分', weight: '25%' },
  ];

  return (
    <div className="min-h-screen bg-[var(--background-secondary)]">
      {/* Navigation Bar */}
      <header className="bg-white sticky top-0 z-10 shadow-[var(--shadow-sm)]">
        <div className="max-w-screen-sm mx-auto px-4 py-4 flex items-center">
          <button
            onClick={onBack}
            className="w-10 h-10 flex items-center justify-center rounded-full hover:bg-[var(--background-secondary)]"
          >
            <ArrowLeft className="w-5 h-5 text-[var(--text-secondary)]" />
          </button>
          <h3 className="flex-1 text-center text-[var(--text-primary)] mr-10">开始练习</h3>
        </div>
      </header>

      {/* Content */}
      <div className="max-w-screen-sm mx-auto px-4 py-6 space-y-6">
        {/* Hero Section */}
        <div className="flex flex-col items-center text-center">
          <Brain className="w-20 h-20 text-[var(--brand-primary)] mb-4" strokeWidth={1.5} />
          <h2 className="text-[var(--text-primary)] mb-2">回忆练习</h2>
          <p className="text-[var(--text-secondary)]">测试你对这段文字的记忆</p>
        </div>

        {/* Practice Info Card */}
        <div className="bg-white rounded-2xl shadow-[var(--shadow-sm)] p-5">
          <p className="text-[var(--text-primary)] leading-[1.6] mb-3">{preview}</p>
          <p className="text-sm text-[var(--text-tertiary)] text-right">共 {wordCount} 字</p>
        </div>

        {/* Rules Section */}
        <div className="bg-white rounded-2xl p-5">
          <div className="flex items-center gap-2 mb-4">
            <h3 className="text-[var(--text-primary)]">练习规则</h3>
          </div>
          <div className="space-y-3">
            {rules.map((rule, index) => (
              <div key={index} className="flex gap-3">
                <div className="w-6 h-6 rounded-full bg-[var(--brand-primary)] flex items-center justify-center shrink-0">
                  <span className="text-white text-sm">{index + 1}</span>
                </div>
                <p className="text-[var(--text-secondary)] flex-1">{rule}</p>
              </div>
            ))}
          </div>
        </div>

        {/* Scoring Preview */}
        <div className="bg-white rounded-2xl p-5">
          <h3 className="text-[var(--text-primary)] mb-4">评分标准</h3>
          <div className="grid grid-cols-2 gap-3">
            {metrics.map((metric, index) => {
              const Icon = metric.icon;
              return (
                <div key={index} className="flex flex-col items-center text-center p-3 bg-[var(--background-secondary)] rounded-xl">
                  <Icon className="w-5 h-5 text-[var(--brand-primary)] mb-2" />
                  <span className="text-sm text-[var(--text-secondary)] mb-1">{metric.label}</span>
                  <span className="text-xs text-[var(--text-tertiary)]">{metric.weight}</span>
                </div>
              );
            })}
          </div>
        </div>
      </div>

      {/* Bottom Action */}
      <div className="fixed bottom-0 left-0 right-0 bg-white border-t border-[var(--background-tertiary)] z-10">
        <div className="max-w-screen-sm mx-auto p-4">
          <Button variant="primary" className="w-full" onClick={onStart}>
            开始练习
          </Button>
          <p className="text-xs text-[var(--text-tertiary)] text-center mt-2">
            预计需要 3-5 分钟
          </p>
        </div>
      </div>
    </div>
  );
}
