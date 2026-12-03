import React from 'react';

/**
 * مكوّن بسيط ونظيف لعرض رسائل رفيق بشكل أكاديمي منسّق ومريح للعين
 * يحوّل العناوين والنقاط والخط العريض والصيغ إلى عناصر HTML مرتبة بدون إظهار رموز Markdown الخام (# و ** و ---)
 */
function renderInline(text: string): React.ReactNode[] {
  const parts: React.ReactNode[] = [];
  // مطابقة **bold** و `code`
  const tokenRegex = /(\*\*[^*]+\*\*|`[^`]+`)/g;
  let lastIndex = 0;
  let match: RegExpExecArray | null;
  let key = 0;

  while ((match = tokenRegex.exec(text)) !== null) {
    if (match.index > lastIndex) {
      parts.push(text.slice(lastIndex, match.index));
    }
    const token = match[0];
    if (token.startsWith('**') && token.endsWith('**')) {
      parts.push(
        <strong key={key++} className="font-bold text-inherit">
          {token.slice(2, -2)}
        </strong>
      );
    } else if (token.startsWith('`') && token.endsWith('`')) {
      parts.push(
        <code
          key={key++}
          className="px-1.5 py-0.5 mx-0.5 rounded-md bg-slate-100/90 text-slate-900 font-semibold text-[0.92em] border border-slate-200/80"
        >
          {token.slice(1, -1)}
        </code>
      );
    }
    lastIndex = tokenRegex.lastIndex;
  }

  if (lastIndex < text.length) {
    parts.push(text.slice(lastIndex));
  }

  return parts;
}

export default function ChatMessageContent({
  content,
  isUser = false,
}: {
  content: string;
  isUser?: boolean;
}) {
  if (isUser) {
    return <div className="whitespace-pre-wrap leading-relaxed text-[13.5px]">{content}</div>;
  }

  // تنظيف رموز LaTeX البسيطة إن وجدت لتظهر مقروءة بسلاسة
  const cleaned = content
    .replace(/\r\n/g, '\n')
    .replace(/\$\$\\text\{([^}]+)\}\s*=\s*\\frac\{\\text\{([^}]+)\}\}\{\\text\{([^}]+)\}\}\$\$/g, '`$1 = $2 ÷ $3`')
    .replace(/\$\$\\text\{([^}]+)\}\s*=\s*\\text\{([^}]+)\}\s*\\times\s*\\text\{([^}]+)\}\$\$/g, '`$1 = $2 × $3`')
    .replace(/\$\\Omega\$/g, 'Ω')
    .replace(/\$\\text\{([^}]+)\}\$/g, '$1');

  const lines = cleaned.split('\n');

  return (
    <div className="space-y-1.5 text-[13.5px] leading-7 text-slate-800">
      {lines.map((rawLine, idx) => {
        const line = rawLine.trim();
        if (!line) {
          return <div key={idx} className="h-1" />;
        }

        // خط فاصل
        if (/^---+$/.test(line)) {
          return <hr key={idx} className="my-2.5 border-slate-200/90" />;
        }

        // عناوين (# / ## / ### / ####)
        const headingMatch = line.match(/^#{1,4}\s+(.*)$/);
        if (headingMatch) {
          const isSub = line.startsWith('####');
          return (
            <div
              key={idx}
              className={
                isSub
                  ? 'font-bold text-sky-900 text-[13.5px] pt-1'
                  : 'font-extrabold text-slate-900 text-[14.5px] pt-1.5'
              }
            >
              {renderInline(headingMatch[1])}
            </div>
          );
        }

        // اقتباس (> )
        if (line.startsWith('> ')) {
          return (
            <div
              key={idx}
              className="pr-3 py-1.5 my-1 border-r-2 border-sky-400 bg-sky-50/50 rounded-l-lg text-slate-700"
            >
              {renderInline(line.slice(2))}
            </div>
          );
        }

        // قائمة نقطية (- أو •)
        if (/^[-•]\s+/.test(line)) {
          return (
            <div key={idx} className="flex items-start gap-2 pr-1">
              <span className="mt-2.5 h-1.5 w-1.5 rounded-full bg-sky-600 shrink-0" />
              <div className="flex-1">{renderInline(line.replace(/^[-•]\s+/, ''))}</div>
            </div>
          );
        }

        // قائمة مرقمة (1. أو ١.)
        const numMatch = line.match(/^([0-9٠-٩]+[.)])\s+(.*)$/);
        if (numMatch) {
          return (
            <div key={idx} className="flex items-start gap-2 pr-1">
              <span className="font-bold text-sky-800 shrink-0">{numMatch[1]}</span>
              <div className="flex-1">{renderInline(numMatch[2])}</div>
            </div>
          );
        }

        // فقرة عادية
        return (
          <p key={idx} className="leading-7">
            {renderInline(line)}
          </p>
        );
      })}
    </div>
  );
}
