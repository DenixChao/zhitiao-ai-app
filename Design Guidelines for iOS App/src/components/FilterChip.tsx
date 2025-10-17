import { cn } from './ui/utils';

interface FilterChipProps {
  label: string;
  active?: boolean;
  onClick?: () => void;
}

export function FilterChip({ label, active = false, onClick }: FilterChipProps) {
  return (
    <button
      onClick={onClick}
      className={cn(
        'px-4 py-2.5 rounded-lg whitespace-nowrap transition-all duration-200 shrink-0',
        'text-sm',
        active
          ? 'bg-[var(--brand-primary)] text-white'
          : 'bg-[var(--background-secondary)] text-[var(--text-secondary)] hover:bg-[var(--background-tertiary)]'
      )}
    >
      {label}
    </button>
  );
}
