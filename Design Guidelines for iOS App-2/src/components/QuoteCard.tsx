import { Button } from './Button';
import { cn } from './ui/utils';

interface QuoteCardProps {
  author: string;
  dynasty?: string;
  quote: string;
  difficulty?: string;
  theme?: string;
  onStart?: () => void;
  className?: string;
}

export function QuoteCard({
  author,
  dynasty,
  quote,
  difficulty,
  theme,
  onStart,
  className,
}: QuoteCardProps) {
  // Generate a gradient for the avatar placeholder
  const getAvatarGradient = (name: string) => {
    const colors = [
      'from-[var(--brand-primary)] to-[var(--brand-accent)]',
      'from-[var(--brand-secondary)] to-[var(--info)]',
      'from-[var(--brand-accent)] to-[var(--warning)]',
    ];
    const index = name.charCodeAt(0) % colors.length;
    return colors[index];
  };

  return (
    <div
      className={cn(
        'bg-white rounded-[var(--radius-lg)] shadow-[var(--shadow-md)] p-4 transition-all duration-200 hover:shadow-lg',
        className
      )}
    >
      {/* Header Section */}
      <div className="flex items-center gap-2 mb-3">
        {/* Author Avatar */}
        <div
          className={cn(
            'w-8 h-8 rounded-full bg-gradient-to-br flex items-center justify-center shrink-0',
            getAvatarGradient(author)
          )}
        >
          <span className="text-white text-sm">{author.charAt(0)}</span>
        </div>
        
        {/* Author Info */}
        <div className="flex-1 min-w-0">
          <div className="text-[var(--text-primary)]">{author}</div>
          {dynasty && (
            <div className="text-[var(--text-tertiary)] text-sm">{dynasty}</div>
          )}
        </div>
      </div>

      {/* Quote Body */}
      <div className="mb-4">
        <p className="text-[var(--text-primary)] text-lg leading-[1.6] tracking-[-0.3px]">
          {quote}
        </p>
      </div>

      {/* Footer */}
      {(difficulty || theme || onStart) && (
        <div className="flex items-center justify-between gap-2">
          <div className="flex items-center gap-2 flex-wrap">
            {difficulty && (
              <span className="px-2 py-1.5 bg-[var(--background-secondary)] text-[var(--text-secondary)] text-xs rounded-lg">
                {difficulty}
              </span>
            )}
            {theme && (
              <span className="px-2 py-1.5 bg-[var(--background-secondary)] text-[var(--text-secondary)] text-xs rounded-lg">
                {theme}
              </span>
            )}
          </div>
          
          {onStart && (
            <Button variant="tertiary" size="small" onClick={onStart}>
              开始学习
            </Button>
          )}
        </div>
      )}
    </div>
  );
}
