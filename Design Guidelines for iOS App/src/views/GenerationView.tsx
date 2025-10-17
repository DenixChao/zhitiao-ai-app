import { useState, useEffect } from 'react';
import { Lightbulb } from 'lucide-react';
import { Button } from '../components/Button';

interface GenerationViewProps {
  onComplete: () => void;
  onCancel: () => void;
}

const motivationalMessages = [
  '思考中...',
  '组织语言...',
  '润色文字...',
  '即将完成...',
];

export function GenerationView({ onComplete, onCancel }: GenerationViewProps) {
  const [progress, setProgress] = useState(0);
  const [messageIndex, setMessageIndex] = useState(0);

  useEffect(() => {
    // Simulate progress
    const progressInterval = setInterval(() => {
      setProgress((prev) => {
        if (prev >= 100) {
          clearInterval(progressInterval);
          setTimeout(onComplete, 500);
          return 100;
        }
        return prev + 2;
      });
    }, 60);

    // Rotate messages
    const messageInterval = setInterval(() => {
      setMessageIndex((prev) => (prev + 1) % motivationalMessages.length);
    }, 2000);

    return () => {
      clearInterval(progressInterval);
      clearInterval(messageInterval);
    };
  }, [onComplete]);

  return (
    <div className="min-h-screen bg-white flex flex-col items-center justify-center px-4">
      {/* Loading Animation */}
      <div className="w-[200px] h-[200px] flex items-center justify-center mb-6">
        <div className="relative">
          {/* Animated circles */}
          <div className="w-32 h-32 border-4 border-[var(--brand-primary)]/20 rounded-full animate-pulse" />
          <div className="absolute inset-0 w-32 h-32 border-4 border-[var(--brand-primary)] rounded-full border-t-transparent animate-spin" />
          <div className="absolute inset-0 flex items-center justify-center">
            <span className="text-4xl">✨</span>
          </div>
        </div>
      </div>

      {/* Status Text */}
      <div className="text-center mb-4">
        <h2 className="text-[var(--text-primary)] mb-2">AI 正在为你创作...</h2>
        <p className="text-[var(--text-secondary)] transition-all duration-300">
          {motivationalMessages[messageIndex]}
        </p>
      </div>

      {/* Progress Bar */}
      <div className="w-[200px] mb-10">
        <div className="h-1 bg-[var(--background-tertiary)] rounded-full overflow-hidden">
          <div
            className="h-full bg-[var(--brand-primary)] rounded-full transition-all duration-300 ease-out"
            style={{ width: `${progress}%` }}
          />
        </div>
      </div>

      {/* Tip */}
      <div className="bg-[var(--background-secondary)] rounded-lg p-3 flex items-start gap-2 max-w-sm mb-8">
        <Lightbulb className="w-4 h-4 text-[var(--brand-accent)] shrink-0 mt-0.5" />
        <p className="text-sm text-[var(--text-tertiary)]">
          小提示：生成后可以重新生成最多3次
        </p>
      </div>

      {/* Cancel Button */}
      <Button variant="tertiary" onClick={onCancel}>
        取消
      </Button>

      <style>{`
        @keyframes spin {
          to {
            transform: rotate(360deg);
          }
        }
        .animate-spin {
          animation: spin 2s linear infinite;
        }
      `}</style>
    </div>
  );
}
