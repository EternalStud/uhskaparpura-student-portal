import React, { Suspense } from "react";
import type { Metadata, Viewport } from "next";
import {
  Plus_Jakarta_Sans,
  Noto_Sans_Devanagari,
  Noto_Nastaliq_Urdu,
} from "next/font/google";
import "katex/dist/katex.min.css";
import "./globals.css";
import { ThemeProvider } from "@/components/providers/ThemeProvider";
import { LanguageProvider } from "@/components/providers/LanguageProvider";
import { SessionSyncListener } from "@/components/providers/SessionSyncListener";
import { ToastProvider } from "@/components/ui/Toast";
import { NavigationProgressBar } from "@/components/ui/NavigationProgressBar";

const plusJakartaSans = Plus_Jakarta_Sans({
  subsets: ["latin"],
  weight: ["400", "500", "600", "700", "800"],
  variable: "--font-plus-jakarta",
  display: "swap",
});

const notoSansDevanagari = Noto_Sans_Devanagari({
  subsets: ["devanagari", "latin"],
  weight: ["400", "500", "600", "700"],
  variable: "--font-noto-devanagari",
  display: "swap",
});

const notoNastaliqUrdu = Noto_Nastaliq_Urdu({
  subsets: ["arabic"],
  weight: ["400", "500", "600", "700"],
  variable: "--font-noto-urdu",
  display: "swap",
  preload: false,
});

export const metadata: Metadata = {
  title: {
    default: "Students of Bihar (9-12)",
    template: "%s - Students of Bihar (9-12)",
  },
  description:
    "Official Bihar Board (BSEB) Class 9–12 bilingual visual chapter notes, interactive practice studio, live classroom exams, and open doubt boards.",
  applicationName: "Students of Bihar (9–12)",
  robots: {
    index: true,
    follow: true,
  },
};

export const viewport: Viewport = {
  width: "device-width",
  initialScale: 1,
  themeColor: [
    { media: "(prefers-color-scheme: light)", color: "#FAFAF9" },
    { media: "(prefers-color-scheme: dark)", color: "#0F141E" },
  ],
};

// Static anti-FOUC bootstrap for Night Study mode (reads only local preference)
const THEME_INIT_SCRIPT = `(function(){try{if(localStorage.getItem('sob_theme')==='dark'){document.documentElement.classList.add('dark');}}catch(e){}})();`;

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html
      lang="hi"
      suppressHydrationWarning
      className={`${plusJakartaSans.variable} ${notoSansDevanagari.variable} ${notoNastaliqUrdu.variable}`}
    >
      <head>
        <script dangerouslySetInnerHTML={{ __html: THEME_INIT_SCRIPT }} />
      </head>
      <body className="min-h-dvh bg-canvas text-ink font-sans antialiased selection:bg-indigo-soft selection:text-indigo-ink">
        <ThemeProvider>
          <LanguageProvider defaultLang="HI">
            <ToastProvider>
              <Suspense fallback={null}>
                <NavigationProgressBar />
              </Suspense>
              <SessionSyncListener />
              {/* Subtle repeating watermark on every printed / Save-as-PDF sheet */}
              <div className="hidden print-watermark" aria-hidden="true">
                <span className="print-watermark-text">Students of Bihar</span>
              </div>
              <div className="hidden print-watermark-footer" aria-hidden="true">
                Students of Bihar (Classes 9–12) · students.uhskaparpurakanti.in
              </div>
              {children}
            </ToastProvider>
          </LanguageProvider>
        </ThemeProvider>
      </body>
    </html>
  );
}
