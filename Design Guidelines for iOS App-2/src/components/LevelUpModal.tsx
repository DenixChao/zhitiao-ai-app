import { Star } from 'lucide-react';
import { Button } from './Button';
import { useEffect, useState } from 'react';

interface LevelUpModalProps {
  isOpen: boolean;
  level: number;
  levelTitle: string;
  currentXP: number;
  nextLevelXP: number;
  rewards?: string[];
  onClose: () => void;
}

export function LevelUpModal({
  isOpen,
  level,
  levelTitle,
  currentXP,
  nextLevelXP,
  rewards = [],
  onClose,
}: LevelUpModalProps) {
  const [showConfetti, setShowConfetti] = useState(false);

  useEffect(() => {
    if (isOpen) {
      setShowConfetti(true);
      document.body.style.overflow = 'hidden';
    } else {
      setShowConfetti(false);
      document.body.style.overflow = 'unset';
    }
    return () => {
      document.body.style.overflow = 'unset';
    };
  }, [isOpen]);

  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center px-4">
      {/* Backdrop */}
      <div
        className="absolute inset-0 bg-black/50 backdrop-blur-sm animate-in fade-in duration-300"
        onClick={onClose}
      />

      {/* Confetti */}
      {showConfetti && (
        <div className="absolute inset-0 pointer-events-none overflow-hidden">
          {Array.from({ length: 30 }).map((_, i) => (
            <div
              key={i}
              className="absolute w-2 h-2 rounded-full animate-confetti"
              style={{
                left: `${Math.random() * 100}%`,
                top: '-10%',
                backgroundColor: ['#AB1D22', '#F7B801', '#34C759'][i % 3],
                animationDelay: `${Math.random() * 2}s`,
                animationDuration: `${2 + Math.random() * 2}s`,
              }}
            />
          ))}
        </div>
      )}

      {/* Modal Content */}
      <div className="relative bg-white rounded-3xl shadow-[var(--shadow-lg)] p-8 max-w-sm w-full animate-in zoom-in-95 duration-500">
        {/* Level Badge */}
        <div className="flex justify-center mb-6">
          <div className="relative">
            <div className="w-20 h-20 rounded-full bg-gradient-to-br from-[var(--brand-primary)] to-[var(--brand-accent)] flex items-center justify-center shadow-lg animate-in zoom-in duration-700 delay-200">
              <Star className="w-10 h-10 text-white" fill="currentColor" />
            </div>
            <div className="absolute inset-0 rounded-full bg-gradient-to-br from-[var(--brand-primary)] to-[var(--brand-accent)] opacity-50 animate-pulse" />
          </div>
        </div>

        {/* Achievement Text */}
        <h2 className="text-center text-[var(--text-primary)] mb-2">恭喜升级！</h2>
        <p className="text-center text-[var(--brand-primary)] text-xl mb-6">
          你已达到 Lv.{level}
        </p>
        <p className="text-center text-[var(--text-secondary)] mb-6">{levelTitle}</p>

        {/* Progress Section */}
        <div className="mb-6">
          <p className="text-sm text-[var(--text-secondary)] text-center mb-2">当前经验</p>
          <p className="text-xs text-[var(--text-tertiary)] text-center mb-2">
            {currentXP} / {nextLevelXP} XP
          </p>
          <div className="h-2 bg-[var(--background-tertiary)] rounded-full overflow-hidden">
            <div
              className="h-full bg-[var(--brand-primary)] rounded-full transition-all duration-1000"
              style={{ width: `${(currentXP / nextLevelXP) * 100}%` }}
            />
          </div>
        </div>

        {/* Rewards */}
        {rewards.length > 0 && (
          <div className="mb-6">
            <h3 className="text-[var(--text-primary)] text-center mb-3">升级奖励</h3>
            <div className="space-y-2">
              {rewards.map((reward, index) => (
                <div key={index} className="flex items-start gap-2 text-sm text-[var(--text-secondary)]">
                  <span className="text-[var(--brand-accent)]">🎁</span>
                  <span>{reward}</span>
                </div>
              ))}
            </div>
          </div>
        )}

        {/* Action Button */}
        <Button variant="primary" className="w-full" onClick={onClose}>
          太好了
        </Button>
      </div>

      <style>{`
        @keyframes confetti {
          0% {
            transform: translateY(0) rotate(0deg);
            opacity: 1;
          }
          100% {
            transform: translateY(100vh) rotate(360deg);
            opacity: 0;
          }
        }
        .animate-confetti {
          animation: confetti linear infinite;
        }
      `}</style>
    </div>
  );
}
