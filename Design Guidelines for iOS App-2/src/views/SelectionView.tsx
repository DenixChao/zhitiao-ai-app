import { useState } from 'react';
import { Check } from 'lucide-react';
import { Button } from '../components/Button';
import { ProgressIndicator } from '../components/ProgressIndicator';
import { Quote } from '../data/mockQuotes';
import { cn } from '../components/ui/utils';

interface SelectionViewProps {
  quote: Quote;
  onComplete: (selections: string[]) => void;
}

interface DimensionOption {
  value: string;
  label: string;
}

interface Dimension {
  title: string;
  description: string;
  options: DimensionOption[];
}

const dimensions: Dimension[] = [
  {
    title: '选择情感基调',
    description: '这句话让你感受到...',
    options: [
      { value: 'warm', label: '温暖积极' },
      { value: 'calm', label: '平静淡然' },
      { value: 'passionate', label: '激昂热烈' },
      { value: 'melancholic', label: '忧郁感伤' },
    ],
  },
  {
    title: '选择写作角度',
    description: '你希望从什么角度展开...',
    options: [
      { value: 'personal', label: '个人成长' },
      { value: 'society', label: '社会观察' },
      { value: 'philosophy', label: '人生哲理' },
      { value: 'nature', label: '自然感悟' },
    ],
  },
  {
    title: '选择表达方式',
    description: '你想要如何表达...',
    options: [
      { value: 'narrative', label: '叙述为主' },
      { value: 'descriptive', label: '描写为主' },
      { value: 'argumentative', label: '议论为主' },
      { value: 'lyrical', label: '抒情为主' },
    ],
  },
];

export function SelectionView({ quote, onComplete }: SelectionViewProps) {
  const [currentStep, setCurrentStep] = useState(1);
  const [selections, setSelections] = useState<string[]>([]);
  const [selectedOption, setSelectedOption] = useState<string>('');

  const currentDimension = dimensions[currentStep - 1];
  const isLastStep = currentStep === dimensions.length;

  const handleNext = () => {
    const newSelections = [...selections, selectedOption];
    
    if (isLastStep) {
      onComplete(newSelections);
    } else {
      setSelections(newSelections);
      setSelectedOption('');
      setCurrentStep(currentStep + 1);
    }
  };

  return (
    <div className="min-h-screen bg-[var(--background-secondary)] flex flex-col">
      {/* Progress Indicator */}
      <div className="bg-white pt-6 pb-4">
        <ProgressIndicator totalSteps={3} currentStep={currentStep} />
      </div>

      {/* Content */}
      <div className="flex-1 flex items-center justify-center px-4 py-8">
        <div className="w-full max-w-md">
          {/* Dimension Card */}
          <div className="bg-white rounded-[var(--radius-lg)] shadow-[var(--shadow-md)] p-5 mb-6">
            <h2 className="text-[var(--text-primary)] mb-2">{currentDimension.title}</h2>
            <p className="text-[var(--text-secondary)]">{currentDimension.description}</p>
          </div>

          {/* Options */}
          <div className="space-y-3">
            {currentDimension.options.map((option) => {
              const isSelected = selectedOption === option.value;
              
              return (
                <button
                  key={option.value}
                  onClick={() => setSelectedOption(option.value)}
                  className={cn(
                    'w-full h-[60px] rounded-xl px-4 flex items-center justify-between transition-all duration-200',
                    'active:scale-[0.97]',
                    isSelected
                      ? 'bg-[var(--brand-primary)]/10 border-2 border-[var(--brand-primary)]'
                      : 'bg-[var(--background-secondary)] border border-[var(--background-tertiary)]'
                  )}
                >
                  <span
                    className={cn(
                      'transition-colors',
                      isSelected ? 'text-[var(--brand-primary)]' : 'text-[var(--text-primary)]'
                    )}
                  >
                    {option.label}
                  </span>
                  
                  {isSelected && (
                    <div className="w-5 h-5 rounded-full bg-[var(--brand-primary)] flex items-center justify-center">
                      <Check className="w-3 h-3 text-white" />
                    </div>
                  )}
                </button>
              );
            })}
          </div>
        </div>
      </div>

      {/* Bottom Action */}
      <div className="bg-white border-t border-[var(--background-tertiary)] p-4">
        <div className="max-w-md mx-auto">
          <Button
            variant="primary"
            className={cn(
              'w-full transition-all duration-300',
              !selectedOption && 'opacity-40 cursor-not-allowed'
            )}
            disabled={!selectedOption}
            onClick={handleNext}
          >
            {isLastStep ? '开始生成' : '下一步'}
          </Button>
        </div>
      </div>
    </div>
  );
}
