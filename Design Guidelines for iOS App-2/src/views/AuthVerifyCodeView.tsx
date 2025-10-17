import { useState, useRef, useEffect } from 'react';
import { ArrowLeft } from 'lucide-react';
import { Button } from '../components/Button';
import { cn } from '../components/ui/utils';

interface AuthVerifyCodeViewProps {
  email: string;
  onVerify: (code: string) => void;
  onBack: () => void;
}

export function AuthVerifyCodeView({ email, onVerify, onBack }: AuthVerifyCodeViewProps) {
  const [code, setCode] = useState(['', '', '', '', '', '']);
  const [countdown, setCountdown] = useState(60);
  const [error, setError] = useState(false);
  const inputRefs = useRef<(HTMLInputElement | null)[]>([]);

  useEffect(() => {
    // Auto-focus first input
    inputRefs.current[0]?.focus();

    // Countdown timer
    const timer = setInterval(() => {
      setCountdown((prev) => (prev > 0 ? prev - 1 : 0));
    }, 1000);

    return () => clearInterval(timer);
  }, []);

  const handleChange = (index: number, value: string) => {
    if (!/^\d*$/.test(value)) return;

    const newCode = [...code];
    newCode[index] = value.slice(-1);
    setCode(newCode);
    setError(false);

    // Auto-advance to next input
    if (value && index < 5) {
      inputRefs.current[index + 1]?.focus();
    }

    // Auto-submit when complete
    if (newCode.every((digit) => digit) && index === 5) {
      setTimeout(() => onVerify(newCode.join('')), 100);
    }
  };

  const handleKeyDown = (index: number, e: React.KeyboardEvent) => {
    if (e.key === 'Backspace' && !code[index] && index > 0) {
      inputRefs.current[index - 1]?.focus();
    }
  };

  const handlePaste = (e: React.ClipboardEvent) => {
    e.preventDefault();
    const pastedData = e.clipboardData.getData('text').slice(0, 6);
    if (/^\d+$/.test(pastedData)) {
      const newCode = pastedData.split('').concat(Array(6 - pastedData.length).fill(''));
      setCode(newCode.slice(0, 6));
      inputRefs.current[Math.min(5, pastedData.length)]?.focus();
    }
  };

  const handleResend = () => {
    if (countdown === 0) {
      setCountdown(60);
      // Resend verification code logic here
    }
  };

  const maskedEmail = email.length > 10
    ? email.slice(0, 3) + '...' + email.slice(-10)
    : email;

  return (
    <div className="min-h-screen bg-white">
      {/* Navigation Bar */}
      <header className="px-4 py-4 flex items-center">
        <button
          onClick={onBack}
          className="w-10 h-10 flex items-center justify-center rounded-full hover:bg-[var(--background-secondary)]"
        >
          <ArrowLeft className="w-5 h-5 text-[var(--text-secondary)]" />
        </button>
        <h3 className="flex-1 text-center text-[var(--text-primary)] mr-10">验证邮箱</h3>
      </header>

      {/* Content */}
      <div className="px-4 pt-8">
        {/* Instructions */}
        <div className="text-center mb-8">
          <p className="text-[var(--text-secondary)] mb-1">验证码已发送至</p>
          <p className="text-[var(--text-primary)]">{maskedEmail}</p>
        </div>

        {/* Code Input */}
        <div className="flex justify-center gap-2 mb-4" onPaste={handlePaste}>
          {code.map((digit, index) => (
            <input
              key={index}
              ref={(el) => (inputRefs.current[index] = el)}
              type="text"
              inputMode="numeric"
              maxLength={1}
              value={digit}
              onChange={(e) => handleChange(index, e.target.value)}
              onKeyDown={(e) => handleKeyDown(index, e)}
              className={cn(
                'w-12 h-14 text-center text-2xl rounded-xl border-2 transition-all',
                'focus:outline-none',
                error
                  ? 'border-[var(--error)] bg-white'
                  : digit
                  ? 'border-[var(--brand-primary)] bg-white'
                  : 'border-[var(--background-tertiary)] bg-[var(--background-secondary)]'
              )}
            />
          ))}
        </div>

        {/* Resend */}
        <div className="text-center mb-8">
          {countdown > 0 ? (
            <p className="text-sm text-[var(--text-tertiary)]">{countdown}s 后可重新发送</p>
          ) : (
            <button
              onClick={handleResend}
              className="text-sm text-[var(--brand-primary)]"
            >
              重新发送验证码
            </button>
          )}
        </div>

        {/* Continue Button */}
        <Button
          variant="primary"
          className="w-full"
          disabled={!code.every((digit) => digit)}
          onClick={() => onVerify(code.join(''))}
        >
          继续
        </Button>
      </div>
    </div>
  );
}
