/**
 * Lightweight script-detection helpers for Hindi (Devanagari), Urdu/Arabic (Nastaliq RTL),
 * and English (Latin) content across the Students of Bihar (9-12) portal.
 */

export const URDU_ARABIC_SCRIPT_RE =
  /[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]/;

export const DEVANAGARI_SCRIPT_RE = /[\u0900-\u097F]/;

/**
 * Returns true if the given text contains any Arabic/Urdu script characters.
 */
export function hasUrduScript(text: string | null | undefined): boolean {
  if (!text) return false;
  return URDU_ARABIC_SCRIPT_RE.test(text);
}

/**
 * Returns true if the given text contains any Devanagari (Hindi/Sanskrit) script characters.
 */
export function hasDevanagariScript(text: string | null | undefined): boolean {
  if (!text) return false;
  return DEVANAGARI_SCRIPT_RE.test(text);
}

/**
 * Returns true when Arabic/Urdu characters are the primary script of the string
 * (useful for choosing `dir="rtl"` vs `dir="auto"` and Nastaliq line-height).
 */
export function isPredominantlyUrdu(text: string | null | undefined): boolean {
  if (!text || !URDU_ARABIC_SCRIPT_RE.test(text)) return false;
  let urduCount = 0;
  let otherCount = 0;
  for (let i = 0; i < text.length; i++) {
    const code = text.charCodeAt(i);
    if (
      (code >= 0x0600 && code <= 0x06ff) ||
      (code >= 0x0750 && code <= 0x077f) ||
      (code >= 0x08a0 && code <= 0x08ff) ||
      (code >= 0xfb50 && code <= 0xfdff) ||
      (code >= 0xfe70 && code <= 0xfeff)
    ) {
      urduCount += 1;
    } else if (
      (code >= 0x0900 && code <= 0x097f) ||
      (code >= 0x0041 && code <= 0x005a) ||
      (code >= 0x0061 && code <= 0x007a)
    ) {
      otherCount += 1;
    }
  }
  return urduCount > 0 && urduCount >= otherCount;
}

/**
 * Resolves HTML `dir` attribute cleanly for mixed multilingual text.
 */
export function getScriptDir(text: string | null | undefined): "rtl" | "auto" {
  return isPredominantlyUrdu(text) ? "rtl" : "auto";
}
