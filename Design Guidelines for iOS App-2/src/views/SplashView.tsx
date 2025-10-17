export function SplashView() {
  return (
    <div className="min-h-screen bg-white flex flex-col items-center justify-center px-4">
      {/* Logo Container */}
      <div className="w-[120px] h-[120px] rounded-[28px] bg-gradient-to-br from-[var(--brand-primary)] to-[var(--brand-accent)] shadow-[var(--shadow-lg)] flex items-center justify-center mb-6">
        <span className="text-white text-6xl" style={{ fontFamily: 'SF Pro Rounded, system-ui' }}>
          纸
        </span>
      </div>

      {/* App Name */}
      <h1 className="text-[var(--text-primary)] text-center mb-2">
        纸条作文AI
      </h1>

      {/* English Subtitle */}
      <p className="text-xs text-[var(--text-tertiary)] text-center mb-10">
        Zhitiao Writing AI
      </p>

      {/* Loading Indicator */}
      <div className="flex items-center justify-center">
        <div className="w-5 h-5 border-2 border-[var(--brand-primary)] border-t-transparent rounded-full animate-spin" />
      </div>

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
