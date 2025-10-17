import { WifiOff } from 'lucide-react';
import { Button } from '../components/Button';
import { useEffect, useState } from 'react';

interface NoConnectionViewProps {
  onRetry?: () => void;
  autoRetry?: boolean;
}

export function NoConnectionView({ onRetry, autoRetry = true }: NoConnectionViewProps) {
  const [isRetrying, setIsRetrying] = useState(false);
  const [countdown, setCountdown] = useState(5);

  useEffect(() => {
    if (autoRetry) {
      const timer = setInterval(() => {
        setCountdown((prev) => {
          if (prev <= 1) {
            // Auto retry
            if (onRetry && !isRetrying) {
              setIsRetrying(true);
              onRetry();
              setTimeout(() => setIsRetrying(false), 2000);
            }
            return 5;
          }
          return prev - 1;
        });
      }, 1000);

      return () => clearInterval(timer);
    }
  }, [autoRetry, onRetry, isRetrying]);

  const handleRetry = () => {
    if (onRetry && !isRetrying) {
      setIsRetrying(true);
      onRetry();
      setCountdown(5);
      setTimeout(() => setIsRetrying(false), 2000);
    }
  };

  return (
    <div className="min-h-screen bg-white flex flex-col items-center justify-center px-4">
      {/* Icon */}
      <div className="w-40 h-40 flex items-center justify-center mb-6">
        <WifiOff className="w-16 h-16 text-[var(--text-tertiary)]" strokeWidth={1.5} />
      </div>

      {/* Message */}
      <h2 className="text-[var(--text-secondary)] text-center mb-3">网络连接失败</h2>
      <p className="text-[var(--text-tertiary)] text-center mb-8 max-w-sm">
        请检查你的网络设置
      </p>

      {/* Actions */}
      <div className="w-full max-w-xs">
        <Button
          variant="primary"
          className="w-full"
          onClick={handleRetry}
          disabled={isRetrying}
        >
          {isRetrying ? '连接中...' : '重新连接'}
        </Button>

        {autoRetry && !isRetrying && (
          <p className="text-xs text-[var(--text-tertiary)] text-center mt-4">
            {countdown}秒后自动重试
          </p>
        )}
      </div>
    </div>
  );
}
