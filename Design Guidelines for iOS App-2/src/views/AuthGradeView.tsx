import { useState } from 'react';
import { Button } from '../components/Button';
import { FilterChip } from '../components/FilterChip';
import { cn } from '../components/ui/utils';

interface AuthGradeViewProps {
  onComplete: (stage: string, grade: string) => void;
}

const stages = [
  { id: 'elementary', label: '小学', grades: ['1年级', '2年级', '3年级', '4年级', '5年级', '6年级'] },
  { id: 'middle', label: '初中', grades: ['初一', '初二', '初三'] },
  { id: 'high', label: '高中', grades: ['高一', '高二', '高三'] },
];

export function AuthGradeView({ onComplete }: AuthGradeViewProps) {
  const [selectedStage, setSelectedStage] = useState('middle');
  const [selectedGrade, setSelectedGrade] = useState('初一');

  const currentStage = stages.find((s) => s.id === selectedStage)!;

  const handleStageChange = (stageId: string) => {
    setSelectedStage(stageId);
    const stage = stages.find((s) => s.id === stageId)!;
    setSelectedGrade(stage.grades[0]);
  };

  const handleContinue = () => {
    onComplete(selectedStage, selectedGrade);
  };

  const handleSkip = () => {
    onComplete('middle', '初一'); // Default values
  };

  return (
    <div className="min-h-screen bg-white flex flex-col">
      {/* Navigation Bar */}
      <header className="px-4 py-4">
        <h3 className="text-center text-[var(--text-primary)]">选择年级</h3>
      </header>

      {/* Content */}
      <div className="flex-1 flex flex-col items-center justify-center px-4">
        {/* Welcome Text */}
        <div className="text-center mb-8">
          <h2 className="text-[var(--text-primary)] mb-3">欢迎加入纸条作文AI</h2>
          <p className="text-[var(--text-secondary)] leading-[1.5]">
            选择你的年级，我们将为你推荐合适的内容
          </p>
        </div>

        {/* Stage Selector */}
        <div className="flex gap-3 mb-6">
          {stages.map((stage) => (
            <FilterChip
              key={stage.id}
              label={stage.label}
              active={selectedStage === stage.id}
              onClick={() => handleStageChange(stage.id)}
            />
          ))}
        </div>

        {/* Grade Selector */}
        <div className="mb-8">
          <p className="text-xs text-[var(--text-tertiary)] text-center mb-3">
            {currentStage.label}
          </p>
          <div className="flex gap-3 overflow-x-auto pb-2">
            {currentStage.grades.map((grade) => (
              <button
                key={grade}
                onClick={() => setSelectedGrade(grade)}
                className={cn(
                  'w-14 h-14 rounded-full flex items-center justify-center shrink-0 transition-all',
                  selectedGrade === grade
                    ? 'bg-[var(--brand-primary)] text-white scale-110'
                    : 'bg-[var(--background-secondary)] text-[var(--text-secondary)]'
                )}
              >
                {grade.replace('年级', '').replace('初', '').replace('高', '')}
              </button>
            ))}
          </div>
        </div>
      </div>

      {/* Bottom Actions */}
      <div className="p-4 pb-8 space-y-3">
        <Button variant="primary" className="w-full" onClick={handleContinue}>
          继续
        </Button>
        <div className="text-center">
          <Button variant="tertiary" onClick={handleSkip}>
            跳过
          </Button>
        </div>
      </div>
    </div>
  );
}
