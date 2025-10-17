import { useState } from 'react';
import { Pause, X, Timer } from 'lucide-react';
import { Button } from '../components/Button';
import { cn } from '../components/ui/utils';

interface PracticeUnit {
  id: number;
  original: string;
  options: Array<{ text: string; quality: number }>;
}

interface PracticeSessionViewProps {
  units: PracticeUnit[];
  onComplete: (answers: number[]) => void;
  onCancel: () => void;
}

export function PracticeSessionView({ units, onComplete, onCancel }: PracticeSessionViewProps) {
  const [currentUnit, setCurrentUnit] = useState(0);
  const [selectedOption, setSelectedOption] = useState<number | null>(null);
  const [answers, setAnswers] = useState<number[]>([]);
  const [timeElapsed, setTimeElapsed] = useState(0);
  const [isPaused, setIsPaused] = useState(false);

  const unit = units[currentUnit];
  const progress = ((currentUnit + 1) / units.length) * 100;
  const isLastUnit = currentUnit === units.length - 1;

  const handleNext = () => {
    if (selectedOption === null) return;

    const newAnswers = [...answers, selectedOption];
    
    if (isLastUnit) {
      onComplete(newAnswers);
    } else {
      setAnswers(newAnswers);
      setCurrentUnit(currentUnit + 1);
      setSelectedOption(null);
    }
  };

  const getQualityColor = (quality: number) => {
    if (quality >= 0.9) return 'from-[var(--success)] to-[var(--success)]';
    if (quality >= 0.7) return 'from-[var(--info)] to-[var(--success)]';
    if (quality >= 0.5) return 'from-[var(--warning)] to-[var(--info)]';
    return 'from-[var(--error)] to-[var(--warning)]';
  };

  return (
    <div className="min-h-screen bg-[var(--background-secondary)] flex flex-col">
      {/* Navigation Bar */}
      <header className="bg-white/80 backdrop-blur-md">
        <div className="max-w-screen-sm mx-auto px-4 py-3 flex items-center justify-between">
          <button
            onClick={() => setIsPaused(true)}
            className="w-10 h-10 flex items-center justify-center rounded-full hover:bg-[var(--background-secondary)]"
          >
            <Pause className="w-5 h-5 text-[var(--text-secondary)]" />
          </button>
          <span className="text-sm text-[var(--text-secondary)]">
            {currentUnit + 1} / {units.length}
          </span>
          <button
            onClick={onCancel}
            className="w-10 h-10 flex items-center justify-center rounded-full hover:bg-[var(--background-secondary)]"
          >
            <X className="w-5 h-5 text-[var(--text-secondary)]" />
          </button>
        </div>

        {/* Progress Bar */}
        <div className="h-1.5 bg-[var(--background-tertiary)]">
          <div
            className="h-full bg-[var(--brand-primary)] transition-all duration-300"
            style={{ width: `${progress}%` }}
          />
        </div>
      </header>

      {/* Content */}
      <div className="flex-1 flex items-center justify-center px-4 py-8">
        <div className="w-full max-w-md">
          {/* Unit Display */}
          <div className="bg-[var(--background-secondary)] rounded-xl p-4 mb-6">
            <p className="text-sm text-[var(--text-secondary)] mb-2">第 {currentUnit + 1} 单元</p>
            <p className="text-[var(--text-primary)] text-lg leading-[1.6]">
              {unit.original}
            </p>
          </div>

          {/* Instruction */}
          <p className="text-sm text-[var(--text-secondary)] text-center mb-4">
            选择最接近原文的选项
          </p>

          {/* Options */}
          <div className="space-y-3">
            {unit.options.map((option, index) => (
              <button
                key={index}
                onClick={() => setSelectedOption(index)}
                className={cn(
                  'w-full rounded-xl p-4 flex items-center gap-4 transition-all',
                  'active:scale-[0.97]',
                  selectedOption === index
                    ? 'bg-[var(--brand-primary)]/10 border-2 border-[var(--brand-primary)]'
                    : 'bg-white border border-[var(--background-tertiary)]'
                )}
              >
                <div className={cn(
                  'w-8 h-8 rounded-full flex items-center justify-center shrink-0',
                  'bg-gradient-to-br',
                  getQualityColor(option.quality)
                )}>
                  <span className="text-white text-sm">{option.quality.toFixed(2)}</span>
                </div>
                <p className="flex-1 text-left text-[var(--text-primary)]">{option.text}</p>
              </button>
            ))}
          </div>
        </div>
      </div>

      {/* Timer & Next Button */}
      <div className="bg-white/80 backdrop-blur-md border-t border-[var(--background-tertiary)]">
        <div className="max-w-screen-sm mx-auto p-4">
          <div className="flex items-center justify-center gap-2 mb-4">
            <Timer className="w-5 h-5 text-[var(--text-secondary)]" />
            <span className="text-[var(--text-primary)]">
              {Math.floor(timeElapsed / 60)}:{String(timeElapsed % 60).padStart(2, '0')}
            </span>
          </div>
          <Button
            variant="primary"
            className="w-full"
            disabled={selectedOption === null}
            onClick={handleNext}
          >
            {isLastUnit ? '完成练习' : '下一题'}
          </Button>
        </div>
      </div>

      {/* Pause Modal */}
      {isPaused && (
        <div className="fixed inset-0 bg-black/40 flex items-center justify-center z-50">
          <div className="bg-white rounded-3xl p-6 max-w-sm mx-4">
            <h3 className="text-[var(--text-primary)] text-center mb-2">练习已暂停</h3>
            <p className="text-[var(--text-secondary)] text-center mb-6">
              已完成 {currentUnit} / {units.length} 单元
            </p>
            <div className="space-y-3">
              <Button variant="primary" className="w-full" onClick={() => setIsPaused(false)}>
                继续练习
              </Button>
              <Button variant="secondary" className="w-full" onClick={onCancel}>
                退出练习
              </Button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
