import { cn } from './ui/utils';

interface ProgressIndicatorProps {
  totalSteps: number;
  currentStep: number;
  className?: string;
}

export function ProgressIndicator({ totalSteps, currentStep, className }: ProgressIndicatorProps) {
  return (
    <div className={cn('flex items-center justify-center gap-2', className)}>
      {Array.from({ length: totalSteps }).map((_, index) => {
        const stepNumber = index + 1;
        const isCompleted = stepNumber < currentStep;
        const isActive = stepNumber === currentStep;
        const isUpcoming = stepNumber > currentStep;

        return (
          <div key={index} className="flex items-center">
            {/* Circle */}
            <div
              className={cn(
                'relative flex items-center justify-center transition-all duration-300',
                isActive && 'scale-110'
              )}
            >
              {/* Outer ring for active state */}
              {isActive && (
                <div className="absolute w-5 h-5 rounded-full border-2 border-[var(--brand-primary)] animate-pulse" />
              )}
              
              {/* Circle */}
              <div
                className={cn(
                  'w-3 h-3 rounded-full transition-all duration-300',
                  isCompleted && 'bg-[var(--success)]',
                  isActive && 'bg-[var(--brand-primary)]',
                  isUpcoming && 'bg-[var(--background-tertiary)]'
                )}
              />
            </div>

            {/* Connecting line */}
            {index < totalSteps - 1 && (
              <div
                className={cn(
                  'w-10 h-0.5 transition-colors duration-300',
                  stepNumber < currentStep ? 'bg-[var(--success)]' : 'bg-[var(--background-tertiary)]'
                )}
              />
            )}
          </div>
        );
      })}
    </div>
  );
}
