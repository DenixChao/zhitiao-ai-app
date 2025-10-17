import { useState } from 'react';
import { Mail, ArrowLeft } from 'lucide-react';
import { Button } from '../components/Button';
import { cn } from '../components/ui/utils';

interface AuthEmailViewProps {
  onContinue: (email: string) => void;
  onBack?: () => void;
}

export function AuthEmailView({ onContinue, onBack }: AuthEmailViewProps) {
  const [email, setEmail] = useState('');
  const [error, setError] = useState('');

  const validateEmail = (email: string) => {
    const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return regex.test(email);
  };

  const handleContinue = () => {
    if (!email) {
      setError('请输入邮箱地址');
      return;
    }
    if (!validateEmail(email)) {
      setError('请输入正确的邮箱格式');
      return;
    }
    setError('');
    onContinue(email);
  };

  const isValid = email && validateEmail(email);

  return (
    <div className="min-h-screen bg-white">
      {/* Navigation Bar */}
      {onBack && (
        <header className="px-4 py-4 flex items-center">
          <button
            onClick={onBack}
            className="w-10 h-10 flex items-center justify-center rounded-full hover:bg-[var(--background-secondary)]"
          >
            <ArrowLeft className="w-5 h-5 text-[var(--text-secondary)]" />
          </button>
          <h3 className="flex-1 text-center text-[var(--text-primary)] mr-10">登录 / 注册</h3>
        </header>
      )}

      {/* Content */}
      <div className="px-4 pt-10">
        {/* Logo & Welcome */}
        <div className="flex flex-col items-center mb-8">
          <div className="w-16 h-16 rounded-2xl bg-gradient-to-br from-[var(--brand-primary)] to-[var(--brand-accent)] flex items-center justify-center mb-4">
            <span className="text-white text-3xl">纸</span>
          </div>
          <h2 className="text-[var(--text-primary)] mb-2">欢迎来到纸条作文AI</h2>
          <p className="text-[var(--text-secondary)]">使用邮箱快速登录或注册</p>
        </div>

        {/* Email Input */}
        <div className="mb-5">
          <div className="relative">
            <Mail className="absolute left-4 top-1/2 -translate-y-1/2 w-5 h-5 text-[var(--text-tertiary)]" />
            <input
              type="email"
              placeholder="输入你的邮箱地址"
              value={email}
              onChange={(e) => {
                setEmail(e.target.value);
                setError('');
              }}
              className={cn(
                'w-full h-[50px] pl-12 pr-4 rounded-xl border transition-all',
                'bg-[var(--background-secondary)] text-[var(--text-primary)]',
                'placeholder:text-[var(--text-tertiary)]',
                'focus:outline-none focus:border-2',
                error
                  ? 'border-[var(--error)]'
                  : 'border-[var(--background-tertiary)] focus:border-[var(--brand-primary)]'
              )}
            />
          </div>
          {error && (
            <p className="mt-2 text-sm text-[var(--error)]">{error}</p>
          )}
        </div>

        {/* Continue Button */}
        <Button
          variant="primary"
          className="w-full mb-6"
          disabled={!isValid}
          onClick={handleContinue}
        >
          继续
        </Button>

        {/* Divider */}
        <div className="flex items-center gap-4 mb-6">
          <div className="flex-1 h-px bg-[var(--background-tertiary)]" />
          <span className="text-xs text-[var(--text-tertiary)]">或</span>
          <div className="flex-1 h-px bg-[var(--background-tertiary)]" />
        </div>

        {/* Third Party Login (Disabled for V1.0) */}
        <div className="space-y-3 mb-8">
          <Button variant="secondary" className="w-full" disabled>
            <svg className="w-5 h-5 mr-2" viewBox="0 0 24 24" fill="#07C160">
              <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 18c-4.41 0-8-3.59-8-8s3.59-8 8-8 8 3.59 8 8-3.59 8-8 8z"/>
            </svg>
            微信登录
          </Button>
          <Button variant="secondary" className="w-full" disabled>
            <svg className="w-5 h-5 mr-2" viewBox="0 0 24 24" fill="currentColor">
              <path d="M17.05 20.28c-.98.95-2.05.8-3.08.35-1.09-.46-2.09-.48-3.24 0-1.44.62-2.2.44-3.06-.35C2.79 15.25 3.51 7.59 9.05 7.31c1.35.07 2.29.74 3.08.8 1.18-.24 2.31-.93 3.57-.84 1.51.12 2.65.72 3.4 1.8-3.12 1.87-2.38 5.98.48 7.13-.57 1.5-1.31 2.99-2.54 4.09l.01-.01zM12.03 7.25c-.15-2.23 1.66-4.07 3.74-4.25.29 2.58-2.34 4.5-3.74 4.25z"/>
            </svg>
            使用 Apple ID 登录
          </Button>
        </div>

        {/* Terms */}
        <p className="text-xs text-[var(--text-tertiary)] text-center">
          继续即代表你同意
          <a href="#" className="text-[var(--brand-primary)] mx-1">《用户协议》</a>
          和
          <a href="#" className="text-[var(--brand-primary)] ml-1">《隐私政策》</a>
        </p>
      </div>
    </div>
  );
}
