import { ArrowLeft, TrendingUp } from 'lucide-react';

interface ProfileStatsViewProps {
  onBack: () => void;
  level: number;
  levelTitle: string;
  currentXP: number;
  nextLevelXP: number;
  totalQuotes: number;
  totalParagraphs: number;
  totalPractices: number;
  averageAccuracy: number;
  studyDays: number;
  streak: number;
}

export function ProfileStatsView({
  onBack,
  level,
  levelTitle,
  currentXP,
  nextLevelXP,
  totalQuotes,
  totalParagraphs,
  totalPractices,
  averageAccuracy,
  studyDays,
  streak,
}: ProfileStatsViewProps) {
  const xpProgress = (currentXP / nextLevelXP) * 100;

  const stats = [
    { value: totalQuotes, label: '累计学习', suffix: '句' },
    { value: totalParagraphs, label: '生成段落', suffix: '篇' },
    { value: totalPractices, label: '练习次数', suffix: '次' },
    { value: averageAccuracy, label: '平均正确率', suffix: '%' },
  ];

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
          <h3 className="flex-1 text-center text-[var(--text-primary)] mr-10">数据统计</h3>
        </div>
      </header>

      {/* Content */}
      <div className="max-w-screen-sm mx-auto px-4 py-6 space-y-6">
        {/* Level Card */}
        <div className="bg-gradient-to-br from-[var(--brand-primary)] to-[var(--brand-accent)] rounded-[var(--radius-lg)] shadow-[var(--shadow-lg)] p-6 text-white">
          <div className="flex items-baseline gap-2 mb-2">
            <span className="text-3xl">Lv.{level}</span>
            <span className="text-lg opacity-80">{levelTitle}</span>
          </div>
          <p className="text-sm opacity-80 mb-4">
            经验: {currentXP}/{nextLevelXP}
          </p>
          <div className="relative h-1.5 bg-white/20 rounded-full overflow-hidden">
            <div
              className="absolute inset-y-0 left-0 bg-white rounded-full transition-all duration-500"
              style={{ width: `${xpProgress}%` }}
            />
          </div>
        </div>

        {/* Stats Grid */}
        <div>
          <h3 className="text-[var(--text-primary)] mb-4">学习数据</h3>
          <div className="grid grid-cols-2 gap-3">
            {stats.map((stat, index) => (
              <div
                key={index}
                className="bg-[var(--background-secondary)] rounded-2xl p-4 flex flex-col items-center justify-center"
              >
                <div className="flex items-baseline gap-1 mb-2">
                  <span className="text-2xl text-[var(--brand-primary)]">
                    {stat.value}
                  </span>
                  <span className="text-sm text-[var(--text-tertiary)]">{stat.suffix}</span>
                </div>
                <span className="text-xs text-[var(--text-secondary)]">{stat.label}</span>
              </div>
            ))}
          </div>
        </div>

        {/* Study Calendar */}
        <div>
          <div className="flex items-center justify-between mb-4">
            <h3 className="text-[var(--text-primary)]">学习日历</h3>
            <div className="flex items-center gap-2">
              <TrendingUp className="w-4 h-4 text-[var(--brand-accent)]" />
              <span className="text-sm text-[var(--brand-accent)]">
                连续学习 {streak} 天
              </span>
            </div>
          </div>

          {/* Simplified Calendar (V1.0) */}
          <div className="bg-white rounded-xl p-5">
            <div className="flex items-center justify-center gap-2 mb-4">
              <span className="text-4xl">🔥</span>
              <div>
                <p className="text-2xl text-[var(--brand-primary)]">{studyDays}</p>
                <p className="text-xs text-[var(--text-tertiary)]">累计学习天数</p>
              </div>
            </div>

            {/* Simple Stats */}
            <div className="grid grid-cols-3 gap-3 pt-4 border-t border-[var(--background-tertiary)]">
              <div className="text-center">
                <p className="text-lg text-[var(--text-primary)]">{streak}</p>
                <p className="text-xs text-[var(--text-tertiary)]">连续天数</p>
              </div>
              <div className="text-center">
                <p className="text-lg text-[var(--text-primary)]">{Math.floor(studyDays / 7)}</p>
                <p className="text-xs text-[var(--text-tertiary)]">周数</p>
              </div>
              <div className="text-center">
                <p className="text-lg text-[var(--text-primary)]">
                  {Math.round((studyDays / 30) * 100)}%
                </p>
                <p className="text-xs text-[var(--text-tertiary)]">月活跃度</p>
              </div>
            </div>
          </div>
        </div>

        {/* Achievement Hint (V2.0 Feature) */}
        <div className="bg-[var(--background-secondary)]/50 rounded-xl p-4 border-2 border-dashed border-[var(--background-tertiary)]">
          <p className="text-sm text-[var(--text-tertiary)] text-center">
            更多成就和徽章功能即将推出 🎖️
          </p>
        </div>
      </div>
    </div>
  );
}
