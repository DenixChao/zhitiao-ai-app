import { ButtonHTMLAttributes, forwardRef } from 'react';
import { cn } from './ui/utils';

interface ButtonProps extends ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: 'primary' | 'secondary' | 'tertiary' | 'ghost' | 'icon';
  size?: 'default' | 'small' | 'large';
}

export const Button = forwardRef<HTMLButtonElement, ButtonProps>(
  ({ className, variant = 'primary', size = 'default', children, ...props }, ref) => {
    return (
      <button
        ref={ref}
        className={cn(
          // Base styles
          'inline-flex items-center justify-center transition-all duration-100',
          'disabled:opacity-40 disabled:cursor-not-allowed disabled:shadow-none',
          'active:scale-95',
          
          // Variant styles
          {
            // Primary Button
            'bg-[var(--brand-primary)] text-white rounded-[var(--radius-md)] shadow-[var(--shadow-md)] hover:shadow-lg':
              variant === 'primary',
            
            // Secondary Button
            'bg-transparent border-[1.5px] border-[var(--brand-primary)] text-[var(--brand-primary)] rounded-[var(--radius-md)] hover:bg-[var(--brand-primary)] hover:bg-opacity-5':
              variant === 'secondary',
            
            // Tertiary Button
            'bg-transparent text-[var(--brand-primary)] hover:underline':
              variant === 'tertiary',
            
            // Ghost Button
            'bg-white bg-opacity-20 backdrop-blur-[10px] text-white rounded-[var(--radius-md)]':
              variant === 'ghost',
            
            // Icon Button
            'bg-transparent text-[var(--text-secondary)] hover:bg-[var(--background-tertiary)] rounded-full w-11 h-11':
              variant === 'icon',
          },
          
          // Size styles
          {
            'h-[50px] px-5': size === 'default' && variant !== 'icon' && variant !== 'tertiary',
            'h-[44px] px-4': size === 'small' && variant !== 'icon' && variant !== 'tertiary',
            'h-[56px] px-6': size === 'large' && variant !== 'icon' && variant !== 'tertiary',
            'h-auto': variant === 'tertiary',
          },
          
          className
        )}
        {...props}
      >
        {children}
      </button>
    );
  }
);

Button.displayName = 'Button';
