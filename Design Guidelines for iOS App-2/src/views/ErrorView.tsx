import { AlertTriangle } from 'lucide-react';
import { Button } from '../components/Button';

interface ErrorViewProps {
  type?: 'network' | 'server' | 'notfound' | 'permission';
  title?: string;
  message?: string;
  errorCode?: string;
  onRetry?: () => void;
  onBack?: () => void;
}

export function ErrorView({
  type = 'server',
  title,
  message,
  errorCode,
  onRetry,
  onBack,
}: ErrorViewProps) {
  const getErrorConfig = () => {
    switch (type) {
      case 'network':
        return {
          title: title || '网络连接失败',
          message: message || '请检查你的网络设置',
          code: errorCode || 'NET-001',
        };
      case 'server':
        return {
          title: title || '服务器繁忙',
          message: message || '服务器正在维护，请稍后再试',
          code: errorCode || 'SVR-500',
        };
      case 'notfound':
        return {
          title: title || '内容不存在',
          message: message || '你查找的内容可能已被删除',
          code: errorCode || 'ERR-404',
        };
      case 'permission':
        return {
          title: title || '访问受限',
          message: message || '你没有权限访问此内容',
          code: errorCode || 'ERR-403',
        };
      default:
        return {
          title: title || '出错了',
          message: message || '发生了一个错误',
          code: errorCode || 'ERR-000',
        };
    }
  };

  const config = getErrorConfig();

  return (
    <div className="min-h-screen bg-white flex flex-col items-center justify-center px-4">
      {/* Error Icon */}
      <div className="w-40 h-40 flex items-center justify-center mb-6">
        <AlertTriangle className="w-16 h-16 text-[var(--error)]" strokeWidth={1.5} />
      </div>

      {/* Error Message */}
      <h2 className="text-[var(--text-primary)] text-center mb-3">{config.title}</h2>
      <p className="text-[var(--text-secondary)] text-center mb-2 max-w-sm">
        {config.message}
      </p>

      {/* Error Code */}
      {config.code && (
        <p className="text-xs text-[var(--text-tertiary)] mb-8">
          错误代码: {config.code}
        </p>
      )}

      {/* Actions */}
      <div className="w-full max-w-xs space-y-3">
        {onRetry && (
          <Button variant="primary" className="w-full" onClick={onRetry}>
            重试
          </Button>
        )}
        {onBack && (
          <Button variant="secondary" className="w-full" onClick={onBack}>
            返回
          </Button>
        )}
      </div>
    </div>
  );
}
