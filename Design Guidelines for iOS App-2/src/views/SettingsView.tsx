import { ChevronRight, LogOut } from 'lucide-react';
import { ArrowLeft } from 'lucide-react';

interface SettingsViewProps {
  userEmail: string;
  currentGrade: string;
  studyDays: number;
  onBack: () => void;
  onGradeChange: () => void;
  onViewStats: () => void;
  onLogout: () => void;
}

export function SettingsView({
  userEmail,
  currentGrade,
  studyDays,
  onBack,
  onGradeChange,
  onViewStats,
  onLogout,
}: SettingsViewProps) {
  const handleLogout = () => {
    if (confirm('确定要退出登录吗？')) {
      onLogout();
    }
  };

  return (
    <div className="min-h-screen bg-[var(--background-secondary)]">
      {/* Navigation Bar */}
      <header className="bg-white sticky top-0 z-10 shadow-[var(--shadow-sm)]">
        <div className="max-w-screen-sm mx-auto px-4 py-4 flex items-center">
          <button
            onClick={onBack}
            className="w-10 h-10 flex items-center justify-center rounded-full hover:bg-[var(--background-secondary)]"
          >
            <ArrowLeft className="w-5 h-5 text-[var(--text-secondary)]" />
          </button>
          <h3 className="flex-1 text-center text-[var(--text-primary)] mr-10">设置</h3>
        </div>
      </header>

      {/* Content */}
      <div className="max-w-screen-sm mx-auto px-4 py-6 space-y-6">
        {/* User Info Card */}
        <div className="bg-gradient-to-br from-[var(--brand-primary)]/5 to-[var(--brand-accent)]/5 rounded-[var(--radius-lg)] shadow-[var(--shadow-md)] p-5">
          <div className="flex items-center gap-4">
            <div className="w-16 h-16 rounded-full bg-gradient-to-br from-[var(--brand-primary)] to-[var(--brand-accent)] flex items-center justify-center shrink-0">
              <span className="text-white text-2xl">
                {userEmail.charAt(0).toUpperCase()}
              </span>
            </div>
            <div className="flex-1 min-w-0">
              <p className="text-[var(--text-primary)] truncate mb-1">{userEmail}</p>
              <p className="text-sm text-[var(--text-secondary)]">
                {currentGrade} | 学习{studyDays}天
              </p>
            </div>
          </div>
        </div>

        {/* General Section */}
        <div>
          <h4 className="text-xs text-[var(--text-tertiary)] uppercase px-4 mb-3">通用</h4>
          <div className="bg-white rounded-xl overflow-hidden">
            <button
              onClick={onGradeChange}
              className="w-full px-5 py-4 flex items-center justify-between hover:bg-[var(--background-secondary)] transition-colors border-b border-[var(--background-tertiary)]"
            >
              <span className="text-[var(--text-primary)]">年级设置</span>
              <div className="flex items-center gap-2">
                <span className="text-[var(--text-secondary)]">{currentGrade}</span>
                <ChevronRight className="w-5 h-5 text-[var(--text-tertiary)]" />
              </div>
            </button>
            <button
              onClick={onViewStats}
              className="w-full px-5 py-4 flex items-center justify-between hover:bg-[var(--background-secondary)] transition-colors"
            >
              <span className="text-[var(--text-primary)]">数据统计</span>
              <ChevronRight className="w-5 h-5 text-[var(--text-tertiary)]" />
            </button>
          </div>
        </div>

        {/* Account Section */}
        <div>
          <h4 className="text-xs text-[var(--text-tertiary)] uppercase px-4 mb-3">账户</h4>
          <div className="bg-white rounded-xl overflow-hidden">
            <button
              onClick={handleLogout}
              className="w-full px-5 py-4 flex items-center justify-between hover:bg-[var(--background-secondary)] transition-colors"
            >
              <span className="text-[var(--error)]">退出登录</span>
              <LogOut className="w-5 h-5 text-[var(--error)]" />
            </button>
          </div>
        </div>

        {/* Version Info */}
        <p className="text-xs text-[var(--text-tertiary)] text-center pt-4">
          版本 1.0.0
        </p>
      </div>
    </div>
  );
}
