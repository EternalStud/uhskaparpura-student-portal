/**
 * Builds OS-safe, human-readable document titles used as default filenames when
 * printing or saving web views as PDF (`Save as PDF`), avoiding fallback brand titles
 * and forbidden filename characters such as `|`, `:`, `/`, `\`, `*`, `?`, `"`, `<`, `>`.
 */

const FORBIDDEN_FILENAME_CHARS_RE = /[\\/:*?"<>|]+/g;
const MULTI_SEPARATOR_RE = /(?:\s+-\s+){2,}/g;

/**
 * Normalizes and joins non-empty parts into a clean, OS-safe PDF filename base.
 */
export function buildSafePdfTitle(
  parts: Array<string | null | undefined>,
  fallback: string = "Students of Bihar"
): string {
  const cleanedParts: string[] = [];

  for (const part of parts) {
    if (typeof part !== "string") continue;
    const cleaned = part
      .replace(FORBIDDEN_FILENAME_CHARS_RE, " ")
      .replace(/\s+[—–]\s+/g, " - ")
      .replace(/\s+/g, " ")
      .replace(/^[-\s._]+|[-\s._]+$/g, "")
      .trim();
    if (cleaned.length > 0) {
      cleanedParts.push(cleaned);
    }
  }

  if (cleanedParts.length === 0) {
    return fallback;
  }

  let joined = cleanedParts.join(" - ").replace(MULTI_SEPARATOR_RE, " - ").trim();
  const codePoints = Array.from(joined);
  if (codePoints.length > 110) {
    joined = codePoints
      .slice(0, 110)
      .join("")
      .replace(/[-\s._]+$/g, "")
      .trim();
  }

  return joined.length > 0 ? joined : fallback;
}

/**
 * Formats a subject's class number into a compact label for PDF titles.
 */
export function formatClassLabel(
  classNum: number | null | undefined,
  lang: "HI" | "EN" | "BOTH"
): string {
  if (classNum === 0) {
    return lang === "HI" ? "कक्षा 9-12" : "Classes 9-12";
  }
  if (typeof classNum === "number" && Number.isFinite(classNum) && classNum > 0) {
    return lang === "HI" ? `कक्षा ${classNum}` : `Class ${classNum}`;
  }
  return "";
}

/**
 * Temporarily applies a clean dynamic `document.title` for the browser Print / Save-as-PDF
 * dialog and restores the prior title once printing completes.
 */
export function printWithDynamicTitle(title: string): void {
  if (typeof window === "undefined" || typeof document === "undefined") {
    return;
  }

  const prevTitle = document.title;
  const safeTarget = buildSafePdfTitle([title]);
  document.title = safeTarget;

  let restored = false;

  const restore = () => {
    if (restored) return;
    restored = true;
    window.removeEventListener("afterprint", restore);
    window.clearTimeout(timerId);
    if (document.title === safeTarget) {
      document.title = prevTitle;
    }
  };

  window.addEventListener("afterprint", restore, { once: true });
  const timerId = window.setTimeout(restore, 3000);
  window.print();
}
