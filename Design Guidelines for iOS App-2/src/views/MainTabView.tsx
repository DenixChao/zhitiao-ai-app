import { ReactNode } from 'react';
import { BookOpen, Brain, User, Search } from 'lucide-react';
import { cn } from '../components/ui/utils';

interface MainTabViewProps {
  activeTab: 'quotes' | 'practice' | 'profile';
  onTabChange: (tab: 'quotes' | 'practice' | 'profile') => void;
  onSearchClick: () => void;
  children: ReactNode;
}

export function MainTabView({ activeTab, onTabChange, onSearchClick, children }: MainTabViewProps) {
  const tabs = [
    { id: 'quotes' as const, icon: BookOpen, label: '名句' },
    { id: 'practice' as const, icon: Brain, label: '练习' },
    { id: 'profile' as const, icon: User, label: '我的' },
  ];

  return (
    <div className="min-h-screen bg-[var(--background-secondary)] flex flex-col">
      {/* Main Content */}
      <div className="flex-1 overflow-auto">
        {children}
      </div>

      {/* Tab Bar */}
      <nav className="bg-white/80 backdrop-blur-md border-t border-[var(--background-tertiary)] pb-safe">
        <div className="max-w-screen-sm mx-auto flex items-center justify-around h-[56px]">
          {tabs.map((tab) => {
            const Icon = tab.icon;
            const isActive = activeTab === tab.id;
            
            return (
              <button
                key={tab.id}
                onClick={() => onTabChange(tab.id)}
                className={cn(
                  'flex flex-col items-center justify-center gap-1 px-4 py-2 transition-all',
                  isActive && 'scale-110'
                )}
              >
                <div className={cn(
                  'flex items-center justify-center w-10 h-10 rounded-full transition-colors',
                  isActive && 'bg-[var(--brand-primary)]/8'
                )}>
                  <Icon
                    className={cn(
                      'w-6 h-6 transition-colors',
                      isActive ? 'text-[var(--brand-primary)]' : 'text-[var(--text-tertiary)]'
                    )}
                    fill={isActive ? 'currentColor' : 'none'}
                  />
                </div>
                <span
                  className={cn(
                    'text-xs transition-colors',
                    isActive ? 'text-[var(--brand-primary)]' : 'text-[var(--text-tertiary)]'
                  )}
                >
                  {tab.label}
                </span>
              </button>
            );
          })}
          
          {/* Search Button */}
          <button
            onClick={onSearchClick}
            className="flex flex-col items-center justify-center gap-1 px-4 py-2 transition-all"
          >
            <div className="flex items-center justify-center w-10 h-10 rounded-full transition-colors">
              <Search
                className="w-6 h-6 text-[var(--text-tertiary)] transition-colors"
              />
            </div>
            <span className="text-xs text-[var(--text-tertiary)] transition-colors">
              搜索
            </span>
          </button>
        </div>
      </nav>

      <style>{`
        .pb-safe {
          padding-bottom: env(safe-area-inset-bottom, 0px);
        }
      `}</style>
    </div>
  );
}
