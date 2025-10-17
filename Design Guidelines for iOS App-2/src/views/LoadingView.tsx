interface LoadingViewProps {
  message?: string;
  progress?: number; // 0-100, undefined for indeterminate
}

export function LoadingView({ message = '加载中...', progress }: LoadingViewProps) {
  return (
    <div className="min-h-screen bg-white flex flex-col items-center justify-center px-4">
      {/* Loading Animation */}
      <div className="w-32 h-32 flex items-center justify-center mb-6">
        <div className="relative">
          {/* Spinner */}
          <div className="w-16 h-16 border-4 border-[var(--brand-primary)]/20 rounded-full" />
          <div className="absolute inset-0 w-16 h-16 border-4 border-[var(--brand-primary)] rounded-full border-t-transparent animate-spin" />
        </div>
      </div>

      {/* Loading Text */}
      <p className="text-[var(--text-secondary)] text-center mb-4">{message}</p>

      {/* Progress Bar (if determinate) */}
      {progress !== undefined && (
        <div className="w-[200px]">
          <div className="h-1 bg-[var(--background-tertiary)] rounded-full overflow-hidden">
            <div
              className="h-full bg-[var(--brand-primary)] rounded-full transition-all duration-300"
              style={{ width: `${Math.min(100, Math.max(0, progress))}%` }}
            />
          </div>
          <p className="text-xs text-[var(--text-tertiary)] text-center mt-2">
            {Math.round(progress)}%
          </p>
        </div>
      )}

      <style>{`
        @keyframes spin {
          to { transform: rotate(360deg); }
        }
        .animate-spin {
          animation: spin 1s linear infinite;
        }
      `}</style>
    </div>
  );
}
