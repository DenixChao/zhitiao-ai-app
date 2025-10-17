import { useState } from 'react';
import { ArrowLeft, ChevronDown, ChevronUp, Star } from 'lucide-react';
import { Button } from '../components/Button';
import { CircularProgress } from '../components/CircularProgress';

interface PracticeResultViewProps {
  score: number;
  accuracy: number;
  quality: number;
  speed: number;
  totalUnits: number;
  correctUnits: number;
  timeSpent: number;
  mistakes?: Array<{ unit: number; your: string; correct: string }>;
  onRetry: () => void;
  onHome: () => void;
}

export function PracticeResultView({
  score,
  accuracy,
  quality,
  speed,
  totalUnits,
  correctUnits,
  timeSpent,
  mistakes = [],
  onRetry,
  onHome,
}: PracticeResultViewProps) {
  const [expandedMistake, setExpandedMistake] = useState<number | null>(null);

  const getGrade = (score: number) => {
    if (score >= 85) return { label: '优秀', color: 'var(--success)' };
    if (score >= 70) return { label: '良好', color: 'var(--info)' };
    if (score >= 60) return { label: '及格', color: 'var(--warning)' };
    return { label: '待提升', color: 'var(--error)' };
  };

  const getEncouragement = (score: number) => {
    if (score >= 85) return { icon: Star, message: '太棒了，继续保持！' };
    if (score >= 70) return { icon: Star, message: '不错，再接再厉！' };
    if (score >= 60) return { icon: Star, message: '继续努力，你会更好！' };
    return { icon: Star, message: '加油，相信你能进步！' };
  };

  const grade = getGrade(score);
  const encouragement = getEncouragement(score);
  const EncouragementIcon = encouragement.icon;

  const minutes = Math.floor(timeSpent / 60);
  const seconds = timeSpent % 60;

  return (
    <div className="min-h-screen bg-[var(--background-secondary)] pb-24">
      {/* Navigation Bar */}
      <header className="bg-white sticky top-0 z-10 shadow-[var(--shadow-sm)]">
        <div className="max-w-screen-sm mx-auto px-4 py-4 flex items-center">
          <h3 className="flex-1 text-center text-[var(--text-primary)]">练习结果</h3>
        </div>
      </header>

      {/* Content */}
      <div className="max-w-screen-sm mx-auto px-4 py-6 space-y-5">
        {/* Overall Score */}
        <div className="bg-gradient-to-b from-white to-[var(--background-secondary)]/5 rounded-[var(--radius-lg)] shadow-[var(--shadow-md)] p-6">
          <div className="flex flex-col items-center mb-4">
            <CircularProgress score={score} size={100} />
            <p className="mt-3 text-sm" style={{ color: grade.color }}>
              {grade.label}
            </p>
          </div>

          {/* Dimension Scores */}
          <div className="grid grid-cols-2 gap-3">
            {[
              { icon: '✓', label: '准确率', score: accuracy },
              { icon: '★', label: '质量分', score: quality },
              { icon: '⚡', label: '速度分', score: speed },
              { icon: '📊', label: '综合分', score },
            ].map((item, index) => (
              <div
                key={index}
                className="bg-white border border-[var(--background-tertiary)] rounded-xl p-4 flex flex-col items-center"
              >
                <span className="text-2xl mb-2">{item.icon}</span>
                <span className="text-xs text-[var(--text-secondary)] mb-1">{item.label}</span>
                <span className="text-lg text-[var(--text-primary)]">
                  {item.score}
                  <span className="text-xs text-[var(--text-tertiary)]">/100</span>
                </span>
              </div>
            ))}
          </div>
        </div>

        {/* Performance Details */}
        <div className="bg-white rounded-xl p-5">
          <h3 className="text-[var(--text-primary)] mb-4">练习详情</h3>
          <div className="space-y-3">
            <div className="flex justify-between">
              <span className="text-[var(--text-secondary)]">共完成</span>
              <span className="text-[var(--text-primary)]">{totalUnits} 个单元</span>
            </div>
            <div className="flex justify-between">
              <span className="text-[var(--text-secondary)]">答对</span>
              <span className="text-[var(--success)]">{correctUnits} 个</span>
            </div>
            <div className="flex justify-between">
              <span className="text-[var(--text-secondary)]">用时</span>
              <span className="text-[var(--text-primary)]">
                {minutes} 分 {seconds} 秒
              </span>
            </div>
            <div className="flex justify-between">
              <span className="text-[var(--text-secondary)]">平均质量</span>
              <span className="text-[var(--text-primary)]">
                {(quality / 100).toFixed(3)}
              </span>
            </div>
          </div>
        </div>

        {/* Mistakes Review */}
        {mistakes.length > 0 && (
          <div className="bg-white rounded-xl overflow-hidden">
            <h3 className="text-[var(--text-primary)] p-5 pb-3">错误回顾</h3>
            {mistakes.map((mistake, index) => (
              <div key={index} className="border-t border-[var(--background-tertiary)]">
                <button
                  onClick={() => setExpandedMistake(expandedMistake === index ? null : index)}
                  className="w-full px-5 py-4 flex items-center justify-between hover:bg-[var(--background-secondary)]"
                >
                  <span className="text-[var(--text-primary)]">第 {mistake.unit} 单元</span>
                  {expandedMistake === index ? (
                    <ChevronUp className="w-5 h-5 text-[var(--text-secondary)]" />
                  ) : (
                    <ChevronDown className="w-5 h-5 text-[var(--text-secondary)]" />
                  )}
                </button>
                {expandedMistake === index && (
                  <div className="px-5 pb-4 space-y-3">
                    <div>
                      <p className="text-xs text-[var(--text-tertiary)] mb-1">你的选择</p>
                      <p className="text-sm text-[var(--error)]">{mistake.your}</p>
                    </div>
                    <div>
                      <p className="text-xs text-[var(--text-tertiary)] mb-1">正确答案</p>
                      <p className="text-sm text-[var(--success)]">{mistake.correct}</p>
                    </div>
                  </div>
                )}
              </div>
            ))}
          </div>
        )}

        {/* Encouragement */}
        <div className="flex items-center justify-center gap-3 p-5 bg-white rounded-xl">
          <EncouragementIcon className="w-6 h-6 text-[var(--brand-accent)]" fill="currentColor" />
          <p className="text-[var(--text-secondary)]">{encouragement.message}</p>
        </div>
      </div>

      {/* Bottom Actions */}
      <div className="fixed bottom-0 left-0 right-0 bg-white border-t border-[var(--background-tertiary)] z-10">
        <div className="max-w-screen-sm mx-auto p-4 space-y-3">
          <Button variant="secondary" className="w-full" onClick={onRetry}>
            再练一次
          </Button>
          <Button variant="primary" className="w-full" onClick={onHome}>
            返回首页
          </Button>
        </div>
      </div>
    </div>
  );
}
