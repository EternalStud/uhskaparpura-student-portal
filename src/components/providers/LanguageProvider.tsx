"use client";

import React, {
  createContext,
  useCallback,
  useContext,
  useEffect,
  useMemo,
  useState,
} from "react";
import { hasUrduScript } from "@/lib/i18n/script";

export type AppLanguage = "HI" | "EN" | "BOTH";

const STORAGE_KEY = "sob_lang";

interface LanguageContextValue {
  lang: AppLanguage;
  setLang: (next: AppLanguage) => void;
  t: (hi: string, en: string) => string;
  isHindi: boolean;
  isEnglish: boolean;
  isDual: boolean;
}

const LanguageContext = createContext<LanguageContextValue | null>(null);

function isValidLang(value: string | null): value is AppLanguage {
  return value === "HI" || value === "EN" || value === "BOTH";
}

export function LanguageProvider({
  children,
  defaultLang = "HI",
}: {
  children: React.ReactNode;
  defaultLang?: AppLanguage;
}) {
  const [lang, setLangState] = useState<AppLanguage>(defaultLang);

  useEffect(() => {
    try {
      const saved = window.localStorage.getItem(STORAGE_KEY);
      if (isValidLang(saved)) {
        setLangState(saved);
      }
    } catch {
      // Ignore storage failures in restricted browsers
    }
  }, []);

  useEffect(() => {
    document.documentElement.lang = lang === "EN" ? "en" : "hi";
    document.documentElement.dataset.lang = lang;
  }, [lang]);

  const setLang = useCallback((next: AppLanguage) => {
    setLangState(next);
    try {
      window.localStorage.setItem(STORAGE_KEY, next);
    } catch {
      // Ignore storage write errors
    }
  }, []);

  const t = useCallback(
    (hi: string, en: string): string => {
      if (lang === "HI") return hi || en;
      if (lang === "EN") return en || hi;
      if (!hi) return en;
      if (!en || hi.trim() === en.trim()) return hi;
      return `${hi} / ${en}`;
    },
    [lang]
  );

  const value = useMemo<LanguageContextValue>(
    () => ({
      lang,
      setLang,
      t,
      isHindi: lang === "HI",
      isEnglish: lang === "EN",
      isDual: lang === "BOTH",
    }),
    [lang, setLang, t]
  );

  return (
    <LanguageContext.Provider value={value}>
      {children}
    </LanguageContext.Provider>
  );
}

export function useLanguage(): LanguageContextValue {
  const ctx = useContext(LanguageContext);
  if (!ctx) {
    throw new Error("useLanguage must be used within a LanguageProvider");
  }
  return ctx;
}

export interface BiTextProps {
  hi: string;
  en: string;
  className?: string;
  hiClassName?: string;
  enClassName?: string;
  inline?: boolean;
  as?: "span" | "p" | "div";
}

/**
 * Renders Hindi, English, or stacked/inline Bilingual text cleanly
 * according to the active LanguageProvider mode.
 */
export function BiText({
  hi,
  en,
  className,
  hiClassName,
  enClassName,
  inline = false,
  as = inline ? "span" : "span",
}: BiTextProps) {
  const { lang } = useLanguage();
  const Tag = as;

  const hiText = hi || en;
  const enText = en || hi;
  const hiIsUrdu = hasUrduScript(hiText);
  const enIsUrdu = hasUrduScript(enText);

  if (lang === "HI") {
    const merged = [className, hiClassName, hiIsUrdu ? "urdu-text" : ""]
      .filter(Boolean)
      .join(" ");
    return (
      <Tag dir={hiIsUrdu ? "auto" : undefined} className={merged || undefined}>
        {hiText}
      </Tag>
    );
  }

  if (lang === "EN") {
    const merged = [className, enClassName, enIsUrdu ? "urdu-text" : ""]
      .filter(Boolean)
      .join(" ");
    return (
      <Tag dir={enIsUrdu ? "auto" : undefined} className={merged || undefined}>
        {enText}
      </Tag>
    );
  }

  // Dual (BOTH) mode
  if (!hi || !en || hi.trim() === en.trim()) {
    const single = hi || en;
    const isUrdu = hasUrduScript(single);
    const merged = [className, isUrdu ? "urdu-text" : ""].filter(Boolean).join(" ");
    return (
      <Tag dir={isUrdu ? "auto" : undefined} className={merged || undefined}>
        {single}
      </Tag>
    );
  }

  const hiMerged = [hiClassName, hiIsUrdu ? "urdu-text" : ""].filter(Boolean).join(" ");
  const enMerged = [
    enClassName ?? "text-ink-secondary font-normal",
    enIsUrdu ? "urdu-text" : "",
  ]
    .filter(Boolean)
    .join(" ");

  if (inline) {
    return (
      <Tag className={className}>
        <span dir={hiIsUrdu ? "auto" : undefined} className={hiMerged || undefined}>
          {hi}
        </span>
        <span className="mx-1.5 text-ink-muted font-normal" aria-hidden="true">
          ·
        </span>
        <span dir={enIsUrdu ? "auto" : undefined} className={enMerged || undefined}>
          {en}
        </span>
      </Tag>
    );
  }

  const enStackMerged = [
    enClassName ?? "text-[0.86em] font-normal text-ink-secondary leading-snug mt-0.5",
    enIsUrdu ? "urdu-text" : "",
  ]
    .filter(Boolean)
    .join(" ");

  return (
    <Tag className={className ? `inline-flex flex-col ${className}` : "inline-flex flex-col"}>
      <span dir={hiIsUrdu ? "auto" : undefined} className={hiMerged || undefined}>
        {hi}
      </span>
      <span dir={enIsUrdu ? "auto" : undefined} className={enStackMerged || undefined}>
        {en}
      </span>
    </Tag>
  );
}
