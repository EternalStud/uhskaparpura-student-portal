"use client";

import React, { useCallback, useEffect, useMemo, useRef, useState } from "react";
import {
  Activity,
  Atom,
  Compass,
  Droplets,
  Flame,
  Gauge,
  Globe2,
  History,
  Landmark,
  Layers,
  MapPin,
  Microscope,
  Mountain,
  Pause,
  Play,
  RotateCcw,
  Scale,
  ShieldAlert,
  Sparkles,
  Sprout,
  Thermometer,
  Train,
  Triangle,
  Volume2,
  Waves,
  Wind,
} from "lucide-react";
import { BiText, useLanguage } from "@/components/providers/LanguageProvider";
import { Badge, BiMathText, cn } from "@/components/ui";

/* ============================================================================
   Chapter -> Interactive Lab Mapping & Public Helper
   ============================================================================ */

export type InteractiveSimId =
  | "states-of-matter"
  | "bohr-atom"
  | "cell-explorer"
  | "motion-vt-graph"
  | "sound-wave"
  | "irrational-spiral"
  | "coordinate-linear"
  | "parallel-angles"
  | "circle-centre-theorem"
  | "india-geography"
  | "indian-democracy"
  | "history-stepper"
  | "economy-disaster-flow";

const CHAPTER_SIM_MAP: Record<string, InteractiveSimId> = {
  // 1. States of Matter Particle Animator
  "bseb-9-sci-ch1": "states-of-matter",
  "bseb-9-sci-ch2": "states-of-matter",

  // 2. Bohr Atomic Model & Valency Orbit Builder
  "bseb-9-sci-ch3": "bohr-atom",
  "bseb-9-sci-ch4": "bohr-atom",

  // 3. Plant vs Animal Cell Explorer
  "bseb-9-sci-ch5": "cell-explorer",
  "bseb-9-sci-ch6": "cell-explorer",

  // 4. Motion & v-t Graph Animator
  "bseb-9-sci-ch7": "motion-vt-graph",
  "bseb-9-sci-ch8": "motion-vt-graph",
  "bseb-9-sci-ch9": "motion-vt-graph",
  "bseb-9-sci-ch10": "motion-vt-graph",

  // 5. Sound Wave Frequency & Amplitude Lab
  "bseb-9-sci-ch11": "sound-wave",

  // 6. Number Line & Irrational Spiral
  "bseb-9-math-ch1": "irrational-spiral",
  "bseb-9-math-ch2": "irrational-spiral",

  // 7. Coordinate Plane & Linear Graph Plotter
  "bseb-9-math-ch3": "coordinate-linear",
  "bseb-9-math-ch4": "coordinate-linear",

  // 8. Parallel Lines, Transversal & Triangle Angle Sum
  "bseb-9-math-ch5": "parallel-angles",
  "bseb-9-math-ch6": "parallel-angles",
  "bseb-9-math-ch7": "parallel-angles",
  "bseb-9-math-ch8": "parallel-angles",

  // 9. Circle Chord & Angle at Centre Theorem
  "bseb-9-math-ch9": "circle-centre-theorem",
  "bseb-9-math-ch10": "circle-centre-theorem",
  "bseb-9-math-ch11": "circle-centre-theorem",
  "bseb-9-math-ch12": "circle-centre-theorem",
  "bseb-9-math-ch13": "circle-centre-theorem",

  // 10. India Physical Divisions & River/Monsoon Explorer
  "bseb-9-sst-ch4": "india-geography",
  "bseb-9-sst-ch5": "india-geography",
  "bseb-9-sst-ch6": "india-geography",
  "bseb-9-sst-ch7": "india-geography",

  // 11. Three Organs of Indian Democracy Visualizer
  "bseb-9-sst-ch8": "indian-democracy",
  "bseb-9-sst-ch9": "indian-democracy",
  "bseb-9-sst-ch10": "indian-democracy",

  // 12. History & Economics/Disaster Animated Explorer
  "bseb-9-sst-ch1": "history-stepper",
  "bseb-9-sst-ch2": "history-stepper",
  "bseb-9-sst-ch3": "history-stepper",
  "bseb-9-sst-ch11": "economy-disaster-flow",
  "bseb-9-sst-ch12": "economy-disaster-flow",
  "bseb-9-sst-ch13": "economy-disaster-flow",
  "bseb-9-sst-ch14": "economy-disaster-flow",
};

export function hasInteractiveSim(chapterId: string): boolean {
  return Boolean(chapterId && CHAPTER_SIM_MAP[chapterId]);
}

export function getInteractiveSimId(chapterId: string): InteractiveSimId | null {
  return CHAPTER_SIM_MAP[chapterId] ?? null;
}

/* ============================================================================
   Shared Hooks & Accessible Touch Primitives
   ============================================================================ */

function usePrefersReducedMotion(): boolean {
  const [reduced, setReduced] = useState(false);

  useEffect(() => {
    if (typeof window === "undefined" || !window.matchMedia) return;
    const mq = window.matchMedia("(prefers-reduced-motion: reduce)");
    setReduced(mq.matches);
    const handler = (event: MediaQueryListEvent) => setReduced(event.matches);
    mq.addEventListener("change", handler);
    return () => mq.removeEventListener("change", handler);
  }, []);

  return reduced;
}

function useAnimationPhase(active: boolean, reducedMotion: boolean): number {
  const [phase, setPhase] = useState(0);

  useEffect(() => {
    if (!active || reducedMotion) return;
    let rafId = 0;
    let lastTs = performance.now();

    const tick = (now: number) => {
      const dt = Math.min((now - lastTs) / 1000, 0.05);
      lastTs = now;
      setPhase((prev) => prev + dt);
      rafId = requestAnimationFrame(tick);
    };

    rafId = requestAnimationFrame(tick);
    return () => cancelAnimationFrame(rafId);
  }, [active, reducedMotion]);

  return phase;
}

interface SimShellProps {
  icon: React.ReactNode;
  titleHi: string;
  titleEn: string;
  subtitleHi: string;
  subtitleEn: string;
  badgeText?: string;
  className?: string;
  children: React.ReactNode;
}

function SimShell({
  icon,
  titleHi,
  titleEn,
  subtitleHi,
  subtitleEn,
  badgeText,
  className,
  children,
}: SimShellProps) {
  const { t } = useLanguage();

  return (
    <section
      aria-label={t(titleHi, titleEn)}
      className={cn(
        "rounded-paper border border-indigo-academic/25 bg-surface shadow-paper p-4 sm:p-6 space-y-4 min-w-0 max-w-full overflow-x-clip print-avoid-break",
        className
      )}
    >
      <div className="flex flex-wrap items-start justify-between gap-2.5 border-b border-hairline pb-3.5">
        <div className="flex items-start gap-2.5 min-w-0">
          <span className="inline-flex h-10 w-10 items-center justify-center rounded-lg bg-indigo-soft text-indigo-ink shrink-0">
            {icon}
          </span>
          <div className="min-w-0">
            <div className="text-[11px] font-bold uppercase tracking-wider text-indigo-ink">
              {t("इंटरैक्टिव कॉन्सेप्ट लैब", "Interactive Concept Lab")}
            </div>
            <h2 className="text-base sm:text-lg font-bold text-ink leading-snug">
              <BiText hi={titleHi} en={titleEn} />
            </h2>
            <p className="text-xs sm:text-sm text-ink-secondary leading-snug mt-0.5">
              <BiText hi={subtitleHi} en={subtitleEn} />
            </p>
          </div>
        </div>
        <div className="flex items-center gap-2 shrink-0">
          <Badge
            variant="emerald"
            icon={<Sparkles className="h-3.5 w-3.5" />}
            className="no-print"
          >
            {badgeText ?? t("छूकर सीखें", "Play & Learn")}
          </Badge>
          <span className="hidden print-only text-[10px] font-semibold text-ink-muted">
            {t("इंटरैक्टिव लैब स्नैपशॉट", "Interactive Lab Snapshot")}
          </span>
        </div>
      </div>

      {children}
    </section>
  );
}

interface SimSliderProps {
  id: string;
  labelHi: string;
  labelEn: string;
  value: number;
  min: number;
  max: number;
  step?: number;
  displayValue: string;
  onChange: (next: number) => void;
}

function SimSlider({
  id,
  labelHi,
  labelEn,
  value,
  min,
  max,
  step = 1,
  displayValue,
  onChange,
}: SimSliderProps) {
  const { t } = useLanguage();

  return (
    <div className="space-y-1 min-w-0">
      <div className="flex items-center justify-between gap-2 text-xs sm:text-sm">
        <label htmlFor={id} className="font-semibold text-ink truncate">
          {t(labelHi, labelEn)}
        </label>
        <span className="shrink-0 rounded-md bg-indigo-soft px-2 py-0.5 font-mono text-xs font-bold text-indigo-ink">
          {displayValue}
        </span>
      </div>
      <div className="flex items-center min-h-[44px]">
        <input
          id={id}
          type="range"
          min={min}
          max={max}
          step={step}
          value={value}
          onChange={(e) => onChange(Number(e.target.value))}
          className="h-2.5 w-full cursor-pointer rounded-full bg-surface-subtle accent-indigo-academic"
        />
      </div>
    </div>
  );
}

interface SimPillButtonProps {
  active?: boolean;
  onClick: () => void;
  children: React.ReactNode;
  className?: string;
  ariaLabel?: string;
}

function SimPillButton({
  active = false,
  onClick,
  children,
  className,
  ariaLabel,
}: SimPillButtonProps) {
  return (
    <button
      type="button"
      onClick={onClick}
      aria-pressed={active}
      aria-label={ariaLabel}
      className={cn(
        "inline-flex min-h-[44px] items-center justify-center gap-1.5 rounded-lg border px-3 py-2 text-xs sm:text-sm font-semibold transition-all duration-150 active:scale-[0.98]",
        active
          ? "border-indigo-academic bg-indigo-academic text-white shadow-paper"
          : "border-hairline bg-surface-subtle text-ink hover:border-indigo-academic hover:text-indigo-ink",
        className
      )}
    >
      {children}
    </button>
  );
}

/* ============================================================================
   1. States of Matter Particle Animator (bseb-9-sci-ch1, ch2)
   ============================================================================ */

interface ParticleSeed {
  col: number;
  row: number;
  px: number;
  py: number;
  vx: number;
  vy: number;
  offset: number;
}

const MATTER_PARTICLES: ParticleSeed[] = Array.from({ length: 24 }, (_, idx) => {
  const col = idx % 6;
  const row = Math.floor(idx / 6);
  return {
    col,
    row,
    px: 56 + col * 32,
    py: 102 + row * 18,
    vx: ((idx * 37) % 11) - 5.5 || 2.5,
    vy: ((idx * 53) % 9) - 4.5 || -2.2,
    offset: idx * 0.71,
  };
});

function triangleBounce(pos: number, min: number, max: number): number {
  const span = max - min;
  if (span <= 0) return min;
  const period = 2 * span;
  const wrapped = (((pos - min) % period) + period) % period;
  return wrapped <= span ? min + wrapped : max - (wrapped - span);
}

function StatesOfMatterSim() {
  const { t } = useLanguage();
  const reducedMotion = usePrefersReducedMotion();
  const [tempC, setTempC] = useState(25);
  const [playing, setPlaying] = useState(true);
  const phase = useAnimationPhase(playing, reducedMotion);

  const stateInfo = useMemo(() => {
    if (tempC < 0) {
      return {
        key: "solid" as const,
        badgeVariant: "indigo" as const,
        labelHi: "ठोस अवस्था (बर्फ)",
        labelEn: "Solid State (Ice)",
        color: "#3B82F6",
        kePct: Math.max(10, Math.round(((tempC + 20) / 20) * 20)),
        descHi:
          "कण एक निश्चित क्रिस्टल जालक (lattice) में मजबूती से बंधे रहते हैं और केवल अपने स्थान पर कंपन करते हैं। आकार और आयतन दोनों निश्चित होते हैं।",
        descEn:
          "Particles stay tightly packed in a fixed lattice and only vibrate about their mean positions. Both shape and volume are fixed.",
        formulaHi: "केल्विन तापमान: $T = " + tempC + " + 273.15 = " + (tempC + 273.15).toFixed(2) + "\\text{ K}$",
        formulaEn: "Kelvin Temperature: $T = " + tempC + " + 273.15 = " + (tempC + 273.15).toFixed(2) + "\\text{ K}$",
      };
    }
    if (tempC === 0) {
      return {
        key: "melting" as const,
        badgeVariant: "amber" as const,
        labelHi: "गलनांक (0°C) — संगलन की गुप्त ऊष्मा",
        labelEn: "Melting Point (0°C) — Latent Heat of Fusion",
        color: "#0EA5E9",
        kePct: 30,
        descHi:
          "0°C पर दी गई ऊष्मा तापमान नहीं बढ़ाती बल्कि ठोस के कणों के बीच का आकर्षण बल तोड़कर बर्फ को जल में बदलती है। इसे संगलन की गुप्त ऊष्मा कहते हैं।",
        descEn:
          "At 0°C, added heat breaks inter-particle attraction instead of raising temperature, converting ice to water — called Latent Heat of Fusion.",
        formulaHi: "संगलन की गुप्त ऊष्मा: $L_f = 3.34 \\times 10^5\\text{ J/kg}$ ($273.15\\text{ K}$)",
        formulaEn: "Latent Heat of Fusion: $L_f = 3.34 \\times 10^5\\text{ J/kg}$ ($273.15\\text{ K}$)",
      };
    }
    if (tempC < 100) {
      return {
        key: "liquid" as const,
        badgeVariant: "emerald" as const,
        labelHi: "द्रव अवस्था (जल)",
        labelEn: "Liquid State (Water)",
        color: "#059669",
        kePct: 35 + Math.round((tempC / 100) * 35),
        descHi:
          "कणों के बीच स्थान थोड़ा बढ़ जाता है और वे एक-दूसरे पर फिसल सकते हैं। इसलिए द्रव बहते हैं — आयतन निश्चित पर आकार बर्तन के अनुसार होता है।",
        descEn:
          "Particles have moderate space and slide past one another freely. Liquids flow easily with fixed volume but take the container's shape.",
        formulaHi: "केल्विन तापमान: $T = " + tempC + " + 273.15 = " + (tempC + 273.15).toFixed(2) + "\\text{ K}$",
        formulaEn: "Kelvin Temperature: $T = " + tempC + " + 273.15 = " + (tempC + 273.15).toFixed(2) + "\\text{ K}$",
      };
    }
    if (tempC === 100) {
      return {
        key: "boiling" as const,
        badgeVariant: "amber" as const,
        labelHi: "क्वथनांक (100°C) — वाष्पन की गुप्त ऊष्मा",
        labelEn: "Boiling Point (100°C) — Latent Heat of Vaporisation",
        color: "#D97706",
        kePct: 78,
        descHi:
          "100°C (373.15 K) पर भाप के कणों में उबलते जल की तुलना में अतिरिक्त गुप्त ऊष्मा होती है, इसलिए भाप से जलना अधिक गंभीर होता है (BSEB महत्वपूर्ण प्रश्न)।",
        descEn:
          "At 100°C (373.15 K), steam particles carry extra Latent Heat of Vaporisation compared to boiling water — explaining why steam causes deeper burns.",
        formulaHi: "वाष्पन की गुप्त ऊष्मा: $L_v = 2.26 \\times 10^6\\text{ J/kg}$ ($373.15\\text{ K}$)",
        formulaEn: "Latent Heat of Vaporisation: $L_v = 2.26 \\times 10^6\\text{ J/kg}$ ($373.15\\text{ K}$)",
      };
    }
    return {
      key: "gas" as const,
      badgeVariant: "crimson" as const,
      labelHi: "गैसीय अवस्था (जलवाष्प / भाप)",
      labelEn: "Gaseous State (Steam)",
      color: "#DC2626",
      kePct: Math.min(100, 82 + Math.round(((tempC - 100) / 40) * 18)),
      descHi:
        "कणों की गतिज ऊर्जा सर्वाधिक होती है और आकर्षण बल नगण्य। कण बहुत तेज़ी से सभी दिशाओं में उछलते हुए पूरे बर्तन में फैल जाते हैं (उच्च संपीड्यता)।",
      descEn:
        "Particles possess maximum kinetic energy and negligible attraction, bouncing rapidly in all directions to fill the entire container.",
      formulaHi: "केल्विन तापमान: $T = " + tempC + " + 273.15 = " + (tempC + 273.15).toFixed(2) + "\\text{ K}$",
      formulaEn: "Kelvin Temperature: $T = " + tempC + " + 273.15 = " + (tempC + 273.15).toFixed(2) + "\\text{ K}$",
    };
  }, [tempC]);

  const mercuryHeight = Math.max(8, Math.min(116, ((tempC + 20) / 160) * 116));

  const presets = [
    { temp: -10, hi: "-10°C बर्फ", en: "-10°C Ice" },
    { temp: 0, hi: "0°C गलन", en: "0°C Melt" },
    { temp: 35, hi: "35°C जल", en: "35°C Water" },
    { temp: 100, hi: "100°C क्वथन", en: "100°C Boil" },
    { temp: 130, hi: "130°C भाप", en: "130°C Steam" },
  ];

  return (
    <SimShell
      icon={<Thermometer className="h-5 w-5" />}
      titleHi="पदार्थ की अवस्थाएँ — कण गति एनीमेशन लैब"
      titleEn="States of Matter — Live Particle Motion Lab"
      subtitleHi="तापमान बदलकर देखें कैसे ठोस, द्रव और गैस के कणों की गति व दूरी बदलती है।"
      subtitleEn="Slide temperature to observe live particle vibration, sliding, and high-speed gas collisions."
    >
      <div className="rounded-paper border border-hairline bg-canvas p-3">
        <svg
          viewBox="0 0 360 195"
          className="w-full h-auto max-w-full block select-none"
          role="img"
          aria-label={t(stateInfo.labelHi, stateInfo.labelEn)}
        >
          {/* Container Chamber */}
          <rect
            x="20"
            y="18"
            width="244"
            height="148"
            rx="12"
            fill="var(--bg-surface)"
            stroke="var(--border-strong)"
            strokeWidth="2"
          />

          {/* Subtle liquid level tint */}
          {(stateInfo.key === "liquid" ||
            stateInfo.key === "melting" ||
            stateInfo.key === "boiling") && (
            <rect
              x="22"
              y="84"
              width="240"
              height="80"
              rx="10"
              fill={stateInfo.color}
              opacity="0.1"
            />
          )}

          {/* Solid crystalline grid guide lines */}
          {stateInfo.key === "solid" && (
            <g stroke="#3B82F6" strokeOpacity="0.22" strokeWidth="1" strokeDasharray="3 3">
              {[0, 1, 2, 3].map((row) => (
                <line
                  key={`hr-${row}`}
                  x1="56"
                  y1={102 + row * 18}
                  x2="216"
                  y2={102 + row * 18}
                />
              ))}
              {[0, 1, 2, 3, 4, 5].map((col) => (
                <line
                  key={`vc-${col}`}
                  x1={56 + col * 32}
                  y1="102"
                  x2={56 + col * 32}
                  y2="156"
                />
              ))}
            </g>
          )}

          {/* Animated Particles */}
          {MATTER_PARTICLES.map((p, idx) => {
            let cx = p.px;
            let cy = p.py;
            let r = 6.5;

            if (stateInfo.key === "solid") {
              const amp = 1.2 + ((tempC + 20) / 20) * 1.4;
              cx = p.px + Math.sin(phase * 14 + p.offset) * amp;
              cy = p.py + Math.cos(phase * 16 + p.offset * 1.3) * amp;
            } else if (stateInfo.key === "melting") {
              if (idx < 12) {
                cx = p.px + Math.sin(phase * 12 + p.offset) * 3.5;
                cy = p.py + Math.cos(phase * 11 + p.offset) * 3.5;
              } else {
                cx = triangleBounce(p.px + phase * p.vx * 5.5, 34, 250);
                cy = triangleBounce(p.py + phase * p.vy * 4.5, 92, 154);
              }
            } else if (stateInfo.key === "liquid") {
              const speed = 5 + (tempC / 100) * 14;
              cx = triangleBounce(p.px + phase * p.vx * speed, 34, 250);
              cy = triangleBounce(p.py + phase * p.vy * speed * 0.75, 88, 154);
            } else if (stateInfo.key === "boiling") {
              const escaping = idx % 3 === 0;
              if (escaping) {
                cx = triangleBounce(p.px + phase * p.vx * 18, 34, 250);
                cy = triangleBounce(p.py - phase * (28 + (idx % 5) * 6), 30, 152);
                r = 5.8;
              } else {
                cx = triangleBounce(p.px + phase * p.vx * 15, 34, 250);
                cy = triangleBounce(p.py + phase * p.vy * 13, 84, 154);
              }
            } else {
              const speed = 22 + ((tempC - 100) / 40) * 14;
              cx = triangleBounce(p.px + phase * p.vx * speed, 32, 252);
              cy = triangleBounce(p.py + phase * p.vy * speed, 30, 154);
              r = 5.5;
            }

            return (
              <circle
                key={idx}
                cx={cx}
                cy={cy}
                r={r}
                fill={stateInfo.color}
                fillOpacity={stateInfo.key === "gas" ? 0.88 : 0.92}
                stroke="#FFFFFF"
                strokeWidth="1.2"
              />
            );
          })}

          {/* Heat / Cooling indicator bar under chamber */}
          <rect
            x="64"
            y="174"
            width="156"
            height="10"
            rx="5"
            fill={tempC <= 0 ? "#3B82F6" : tempC < 100 ? "#F59E0B" : "#EF4444"}
            fillOpacity={tempC <= 0 ? 0.35 : 0.45 + (tempC / 140) * 0.45}
          />
          <text
            x="142"
            y="182"
            textAnchor="middle"
            fontSize="7.5"
            fontWeight="700"
            fill="var(--text-ink)"
          >
            {tempC <= 0
              ? t("शीतलन / कम ऊष्मा", "COOLING / LOW HEAT")
              : tempC < 100
              ? t("मध्यम ऊष्मा", "MODERATE HEAT")
              : t("उच्च ऊष्मा", "HIGH HEAT")}
          </text>

          {/* Thermometer Graphic */}
          <g transform="translate(284, 18)">
            <rect
              x="16"
              y="6"
              width="14"
              height="120"
              rx="7"
              fill="var(--bg-surface)"
              stroke="var(--border-strong)"
              strokeWidth="1.8"
            />
            <rect
              x="19"
              y={124 - mercuryHeight}
              width="8"
              height={mercuryHeight}
              rx="4"
              fill={stateInfo.color}
            />
            <circle
              cx="23"
              cy="132"
              r="12"
              fill={stateInfo.color}
              stroke="var(--border-strong)"
              strokeWidth="1.8"
            />
            {/* 100C & 0C marks */}
            <line x1="32" y1="35" x2="39" y2="35" stroke="var(--text-muted)" strokeWidth="1.2" />
            <text x="41" y="38" fontSize="8" fill="var(--text-secondary)" fontWeight="600">
              100°
            </text>
            <line x1="32" y1="108" x2="39" y2="108" stroke="var(--text-muted)" strokeWidth="1.2" />
            <text x="41" y="111" fontSize="8" fill="var(--text-secondary)" fontWeight="600">
              0°
            </text>
            <text
              x="23"
              y="162"
              textAnchor="middle"
              fontSize="11"
              fontWeight="700"
              fill="var(--text-ink)"
            >
              {tempC}°C
            </text>
          </g>
        </svg>
      </div>

      {/* Controls (Hidden in Print) */}
      <div className="no-print space-y-3">
        <div className="flex flex-wrap items-center gap-3">
          <div className="flex-1 min-w-[210px]">
            <SimSlider
              id="sim-matter-temp"
              labelHi="तापमान (Temperature)"
              labelEn="Temperature"
              value={tempC}
              min={-20}
              max={140}
              step={1}
              displayValue={`${tempC}°C`}
              onChange={setTempC}
            />
          </div>
          <SimPillButton
            onClick={() => setPlaying((p) => !p)}
            ariaLabel={playing ? t("रोकें", "Pause") : t("चलाएँ", "Play")}
          >
            {playing ? <Pause className="h-4 w-4" /> : <Play className="h-4 w-4" />}
            <span>{playing ? t("रोकें", "Pause") : t("चलाएँ", "Play")}</span>
          </SimPillButton>
        </div>

        <div className="flex flex-wrap gap-2">
          {presets.map((preset) => (
            <SimPillButton
              key={preset.temp}
              active={tempC === preset.temp}
              onClick={() => setTempC(preset.temp)}
            >
              {preset.temp <= 0 ? (
                <Droplets className="h-3.5 w-3.5" />
              ) : (
                <Flame className="h-3.5 w-3.5" />
              )}
              <span>{t(preset.hi, preset.en)}</span>
            </SimPillButton>
          ))}
        </div>
      </div>

      {/* Live Status & Explanation */}
      <div className="rounded-paper border border-hairline bg-surface-subtle p-3.5 space-y-2.5">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <Badge variant={stateInfo.badgeVariant}>
            {t(stateInfo.labelHi, stateInfo.labelEn)}
          </Badge>
          <div className="flex items-center gap-2 text-xs text-ink-secondary font-semibold">
            <span>{t("गतिज ऊर्जा:", "Kinetic Energy:")}</span>
            <div className="w-20 h-2 rounded-full bg-surface border border-hairline overflow-hidden">
              <div
                className="h-full rounded-full transition-all duration-150"
                style={{ width: `${stateInfo.kePct}%`, backgroundColor: stateInfo.color }}
              />
            </div>
            <span className="font-mono">{stateInfo.kePct}%</span>
          </div>
        </div>
        <p className="text-xs sm:text-sm text-ink leading-relaxed">
          <BiText hi={stateInfo.descHi} en={stateInfo.descEn} />
        </p>
        <div className="text-xs sm:text-sm text-indigo-ink font-medium pt-0.5">
          <BiMathText hi={stateInfo.formulaHi} en={stateInfo.formulaEn} />
        </div>
      </div>
    </SimShell>
  );
}

/* ============================================================================
   2. Interactive Bohr Atomic Model & Valency Orbit Builder (bseb-9-sci-ch3, ch4)
   ============================================================================ */

interface ElementInfo {
  z: number;
  symbol: string;
  nameHi: string;
  nameEn: string;
  neutrons: number;
  shells: number[];
  valency: number;
  category: "noble" | "metal" | "nonmetal" | "metalloid";
}

const ELEMENTS_1_TO_20: ElementInfo[] = [
  { z: 1, symbol: "H", nameHi: "हाइड्रोजन", nameEn: "Hydrogen", neutrons: 0, shells: [1], valency: 1, category: "nonmetal" },
  { z: 2, symbol: "He", nameHi: "हीलियम", nameEn: "Helium", neutrons: 2, shells: [2], valency: 0, category: "noble" },
  { z: 3, symbol: "Li", nameHi: "लिथियम", nameEn: "Lithium", neutrons: 4, shells: [2, 1], valency: 1, category: "metal" },
  { z: 4, symbol: "Be", nameHi: "बेरिलियम", nameEn: "Beryllium", neutrons: 5, shells: [2, 2], valency: 2, category: "metal" },
  { z: 5, symbol: "B", nameHi: "बोरॉन", nameEn: "Boron", neutrons: 6, shells: [2, 3], valency: 3, category: "metalloid" },
  { z: 6, symbol: "C", nameHi: "कार्बन", nameEn: "Carbon", neutrons: 6, shells: [2, 4], valency: 4, category: "nonmetal" },
  { z: 7, symbol: "N", nameHi: "नाइट्रोजन", nameEn: "Nitrogen", neutrons: 7, shells: [2, 5], valency: 3, category: "nonmetal" },
  { z: 8, symbol: "O", nameHi: "ऑक्सीजन", nameEn: "Oxygen", neutrons: 8, shells: [2, 6], valency: 2, category: "nonmetal" },
  { z: 9, symbol: "F", nameHi: "फ्लोरीन", nameEn: "Fluorine", neutrons: 10, shells: [2, 7], valency: 1, category: "nonmetal" },
  { z: 10, symbol: "Ne", nameHi: "नियॉन", nameEn: "Neon", neutrons: 10, shells: [2, 8], valency: 0, category: "noble" },
  { z: 11, symbol: "Na", nameHi: "सोडियम", nameEn: "Sodium", neutrons: 12, shells: [2, 8, 1], valency: 1, category: "metal" },
  { z: 12, symbol: "Mg", nameHi: "मैग्नीशियम", nameEn: "Magnesium", neutrons: 12, shells: [2, 8, 2], valency: 2, category: "metal" },
  { z: 13, symbol: "Al", nameHi: "एल्युमिनियम", nameEn: "Aluminium", neutrons: 14, shells: [2, 8, 3], valency: 3, category: "metal" },
  { z: 14, symbol: "Si", nameHi: "सिलिकॉन", nameEn: "Silicon", neutrons: 14, shells: [2, 8, 4], valency: 4, category: "metalloid" },
  { z: 15, symbol: "P", nameHi: "फॉस्फोरस", nameEn: "Phosphorus", neutrons: 16, shells: [2, 8, 5], valency: 3, category: "nonmetal" },
  { z: 16, symbol: "S", nameHi: "सल्फर", nameEn: "Sulfur", neutrons: 16, shells: [2, 8, 6], valency: 2, category: "nonmetal" },
  { z: 17, symbol: "Cl", nameHi: "क्लोरीन", nameEn: "Chlorine", neutrons: 18, shells: [2, 8, 7], valency: 1, category: "nonmetal" },
  { z: 18, symbol: "Ar", nameHi: "आर्गन", nameEn: "Argon", neutrons: 22, shells: [2, 8, 8], valency: 0, category: "noble" },
  { z: 19, symbol: "K", nameHi: "पोटैशियम", nameEn: "Potassium", neutrons: 20, shells: [2, 8, 8, 1], valency: 1, category: "metal" },
  { z: 20, symbol: "Ca", nameHi: "कैल्शियम", nameEn: "Calcium", neutrons: 20, shells: [2, 8, 8, 2], valency: 2, category: "metal" },
];

const SHELL_NAMES = ["K", "L", "M", "N"] as const;
const SHELL_RADII = [42, 66, 90, 112] as const;

function BohrAtomSim() {
  const { t } = useLanguage();
  const reducedMotion = usePrefersReducedMotion();
  const [atomicNo, setAtomicNo] = useState(11); // Sodium default
  const [orbiting, setOrbiting] = useState(true);
  const phase = useAnimationPhase(orbiting, reducedMotion);

  const el = ELEMENTS_1_TO_20[atomicNo - 1] ?? ELEMENTS_1_TO_20[0];
  const outerShellIdx = el.shells.length - 1;
  const valenceElectrons = el.shells[outerShellIdx] ?? 0;

  const octetRule = useMemo(() => {
    if (el.valency === 0) {
      return {
        hi:
          el.z === 2
            ? "K कोश में 2 इलेक्ट्रॉन (द्विक / Duplet) पूर्ण हैं। यह एक अक्रिय गैस (Noble Gas) है — संयोजकता = 0।"
            : "बाह्यतम कोश में 8 इलेक्ट्रॉन (अष्टक / Octet) पूर्ण हैं। यह अक्रिय गैस (Noble Gas) है — संयोजकता = 0।",
        en:
          el.z === 2
            ? "K-shell has 2 electrons (complete Duplet). It is a stable Noble Gas with Valency = 0."
            : "Outermost shell has 8 electrons (complete Octet). It is a stable Noble Gas with Valency = 0.",
      };
    }
    if (valenceElectrons <= 3) {
      return {
        hi: `बाह्यतम कोश में ${valenceElectrons} इलेक्ट्रॉन हैं। अष्टक पूरा करने के लिए यह ${valenceElectrons} इलेक्ट्रॉन त्यागना आसान समझता है → संयोजकता = ${el.valency}।`,
        en: `Outermost shell has ${valenceElectrons} electron(s). It easily loses ${valenceElectrons} electron(s) to achieve stability -> Valency = ${el.valency}.`,
      };
    }
    if (valenceElectrons === 4) {
      return {
        hi: "बाह्यतम कोश में 4 इलेक्ट्रॉन हैं। यह 4 इलेक्ट्रॉन की साझेदारी (सहसंयोजी बंध / Covalent Bond) करके अष्टक पूरा करता है → संयोजकता = 4।",
        en: "Outermost shell has 4 electrons. It shares 4 electrons (covalent bonding) to complete its octet -> Valency = 4.",
      };
    }
    return {
      hi: `बाह्यतम कोश में ${valenceElectrons} इलेक्ट्रॉन हैं। अष्टक पूरा करने के लिए इसे $8 - ${valenceElectrons} = ${el.valency}$ इलेक्ट्रॉन चाहिए → संयोजकता = ${el.valency}।`,
      en: `Outermost shell has ${valenceElectrons} electrons. It needs $8 - ${valenceElectrons} = ${el.valency}$ electron(s) to complete its octet -> Valency = ${el.valency}.`,
    };
  }, [el, valenceElectrons]);

  const quickPresets = [6, 7, 8, 11, 17, 18];

  return (
    <SimShell
      icon={<Atom className="h-5 w-5" />}
      titleHi="बोर का परमाणु मॉडल एवं संयोजकता (Valency) बिल्डर"
      titleEn="Bohr Atomic Model & Valency Orbit Builder"
      subtitleHi="हाइड्रोजन (1) से कैल्शियम (20) तक किसी भी तत्व को चुनें और K, L, M, N कक्षाएँ देखें।"
      subtitleEn="Select any element from H (1) to Ca (20) to inspect K, L, M, N orbits and octet valency."
    >
      <div className="grid grid-cols-1 md:grid-cols-12 gap-4 items-center">
        <div className="md:col-span-7 rounded-paper border border-hairline bg-canvas p-2.5">
          <svg
            viewBox="0 0 320 250"
            className="w-full h-auto max-w-full block select-none"
            role="img"
            aria-label={t(
              `${el.nameHi} (${el.symbol}) का बोर परमाणु मॉडल`,
              `Bohr atomic model of ${el.nameEn} (${el.symbol})`
            )}
          >
            {/* Shell Orbits */}
            {el.shells.map((count, sIdx) => {
              const r = SHELL_RADII[sIdx];
              const isOuter = sIdx === outerShellIdx;
              const speed = (1.05 - sIdx * 0.2) * (sIdx % 2 === 0 ? 1 : -1);

              return (
                <g key={SHELL_NAMES[sIdx]}>
                  <circle
                    cx="160"
                    cy="125"
                    r={r}
                    fill="none"
                    stroke={isOuter ? "#D97706" : "var(--border-strong)"}
                    strokeWidth={isOuter ? 1.8 : 1.2}
                    strokeDasharray={isOuter ? "5 3" : undefined}
                  />
                  <text
                    x="160"
                    y={125 - r - 3}
                    textAnchor="middle"
                    fontSize="9"
                    fontWeight="700"
                    fill={isOuter ? "#D97706" : "var(--text-muted)"}
                  >
                    {SHELL_NAMES[sIdx]}
                  </text>

                  {Array.from({ length: count }, (_, eIdx) => {
                    const angle = (eIdx / count) * Math.PI * 2 + phase * speed;
                    const ex = 160 + r * Math.cos(angle);
                    const ey = 125 + r * Math.sin(angle);
                    return (
                      <g key={eIdx}>
                        <circle
                          cx={ex}
                          cy={ey}
                          r={isOuter ? 5.8 : 4.8}
                          fill={isOuter ? "#D97706" : "#3B6CE8"}
                          stroke="#FFFFFF"
                          strokeWidth="1.2"
                        />
                        <text
                          x={ex}
                          y={ey + 2.5}
                          textAnchor="middle"
                          fontSize="7"
                          fontWeight="800"
                          fill="#FFFFFF"
                        >
                          -
                        </text>
                      </g>
                    );
                  })}
                </g>
              );
            })}

            {/* Nucleus */}
            <circle
              cx="160"
              cy="125"
              r="23"
              fill="#1E3A8A"
              stroke="#93C5FD"
              strokeWidth="2"
            />
            <text
              x="160"
              y="123"
              textAnchor="middle"
              fontSize="13"
              fontWeight="800"
              fill="#FFFFFF"
            >
              {el.symbol}
            </text>
            <text
              x="160"
              y="135"
              textAnchor="middle"
              fontSize="8"
              fontWeight="600"
              fill="#DBEAFE"
            >
              Z={el.z}
            </text>
          </svg>
        </div>

        {/* Element Stats Card */}
        <div className="md:col-span-5 space-y-3 min-w-0">
          <div className="rounded-paper border border-hairline bg-surface-subtle p-3.5 space-y-2.5">
            <div className="flex items-center justify-between gap-2">
              <div>
                <div className="text-lg font-bold text-ink">
                  <BiText hi={`${el.nameHi} (${el.symbol})`} en={`${el.nameEn} (${el.symbol})`} />
                </div>
                <div className="text-xs text-ink-secondary">
                  {t(
                    `प्रोटॉन: ${el.z} • न्यूट्रॉन: ${el.neutrons} • इलेक्ट्रॉन: ${el.z}`,
                    `Protons: ${el.z} • Neutrons: ${el.neutrons} • Electrons: ${el.z}`
                  )}
                </div>
              </div>
              <Badge
                variant={
                  el.category === "noble"
                    ? "emerald"
                    : el.category === "metal"
                    ? "indigo"
                    : "amber"
                }
              >
                {el.category === "noble"
                  ? t("अक्रिय गैस", "Noble Gas")
                  : el.category === "metal"
                  ? t("धातु", "Metal")
                  : el.category === "metalloid"
                  ? t("उपधातु", "Metalloid")
                  : t("अधातु", "Non-metal")}
              </Badge>
            </div>

            {/* Shell Boxes */}
            <div className="grid grid-cols-4 gap-1.5">
              {SHELL_NAMES.map((name, idx) => {
                const count = el.shells[idx] ?? 0;
                const isOuter = idx === outerShellIdx;
                return (
                  <div
                    key={name}
                    className={cn(
                      "rounded-lg border p-2 text-center",
                      isOuter
                        ? "border-amber-warm bg-amber-soft"
                        : "border-hairline bg-surface"
                    )}
                  >
                    <div className="text-[10px] font-bold text-ink-muted">{name}</div>
                    <div className="text-sm font-bold text-ink font-mono">{count}</div>
                  </div>
                );
              })}
            </div>

            <div className="flex items-center justify-between text-xs sm:text-sm pt-1 border-t border-hairline">
              <span className="font-semibold text-ink-secondary">
                {t("इलेक्ट्रॉनिक विन्यास:", "Config:")}
              </span>
              <span className="font-mono font-bold text-indigo-ink">
                {el.shells.join(", ")}
              </span>
            </div>
            <div className="flex items-center justify-between text-xs sm:text-sm">
              <span className="font-semibold text-ink-secondary">
                {t("संयोजकता (Valency):", "Valency:")}
              </span>
              <span className="font-mono font-bold text-amber-ink text-base">
                {el.valency}
              </span>
            </div>
          </div>

          <div className="rounded-paper border border-amber-warm/30 bg-surface-warm p-3 text-xs sm:text-sm text-ink leading-relaxed space-y-1">
            <div className="font-bold text-amber-ink text-xs uppercase tracking-wider">
              {t("अष्टक नियम (Octet Rule)", "Octet Rule Insight")}
            </div>
            <BiMathText hi={octetRule.hi} en={octetRule.en} />
            <div className="text-xs text-ink-secondary pt-0.5">
              <BiMathText
                hi="कोश की अधिकतम क्षमता $= 2n^2$ ($K=2, L=8, M=18$)"
                en="Max shell capacity $= 2n^2$ ($K=2, L=8, M=18$)"
              />
            </div>
          </div>
        </div>
      </div>

      {/* Controls */}
      <div className="no-print space-y-3">
        <div className="flex flex-wrap items-center gap-3">
          <div className="flex-1 min-w-[200px]">
            <SimSlider
              id="sim-bohr-z"
              labelHi="परमाणु संख्या (Z: 1 से 20)"
              labelEn="Atomic Number (Z: 1 to 20)"
              value={atomicNo}
              min={1}
              max={20}
              step={1}
              displayValue={`Z = ${el.z} (${el.symbol})`}
              onChange={setAtomicNo}
            />
          </div>
          <SimPillButton onClick={() => setOrbiting((o) => !o)}>
            {orbiting ? <Pause className="h-4 w-4" /> : <Play className="h-4 w-4" />}
            <span>{orbiting ? t("कक्षा रोकें", "Pause") : t("कक्षा चलाएँ", "Orbit")}</span>
          </SimPillButton>
        </div>

        {/* Quick Presets */}
        <div className="flex flex-wrap items-center gap-2">
          <span className="text-xs font-bold text-ink-muted mr-1">
            {t("प्रमुख तत्व:", "Quick:")}
          </span>
          {quickPresets.map((z) => {
            const item = ELEMENTS_1_TO_20[z - 1];
            return (
              <SimPillButton
                key={z}
                active={atomicNo === z}
                onClick={() => setAtomicNo(z)}
              >
                <span>
                  {item.symbol} ({item.z})
                </span>
              </SimPillButton>
            );
          })}
        </div>

        {/* Full 1-20 Tap Grid */}
        <div className="grid grid-cols-5 sm:grid-cols-10 gap-1.5">
          {ELEMENTS_1_TO_20.map((item) => (
            <button
              key={item.z}
              type="button"
              onClick={() => setAtomicNo(item.z)}
              className={cn(
                "min-h-[44px] rounded-lg border px-1 py-1 text-center transition-colors",
                atomicNo === item.z
                  ? "border-indigo-academic bg-indigo-academic text-white"
                  : "border-hairline bg-surface-subtle text-ink hover:border-indigo-academic"
              )}
            >
              <div className="text-[10px] opacity-80 leading-none">{item.z}</div>
              <div className="text-xs font-bold leading-tight">{item.symbol}</div>
            </button>
          ))}
        </div>
      </div>
    </SimShell>
  );
}

/* ============================================================================
   3. Interactive Plant vs Animal Cell Explorer (bseb-9-sci-ch5, ch6)
   ============================================================================ */

type OrganelleId =
  | "nucleus"
  | "mitochondria"
  | "chloroplast"
  | "vacuole"
  | "ribosome-er"
  | "cell-wall";

interface OrganelleInfo {
  id: OrganelleId;
  nameHi: string;
  nameEn: string;
  plantOnly?: boolean;
  color: string;
  funcHi: string;
  funcEn: string;
  examTipHi: string;
  examTipEn: string;
}

const ORGANELLES: OrganelleInfo[] = [
  {
    id: "nucleus",
    nameHi: "केंद्रक (Nucleus)",
    nameEn: "Nucleus",
    color: "#6366F1",
    funcHi:
      "कोशिका का नियंत्रण केंद्र (Brain of Cell)। इसमें क्रोमोसोम व DNA होते हैं जो आनुवंशिक गुणों को अगली पीढ़ी तक पहुँचाते हैं।",
    funcEn:
      "Control centre of the cell. Houses chromosomes and DNA that regulate cellular activities and pass hereditary traits.",
    examTipHi: "बिहार बोर्ड टिप: केंद्रक की खोज रॉबर्ट ब्राउन (1831) ने की थी।",
    examTipEn: "Bihar Board Tip: Nucleus was discovered by Robert Brown in 1831.",
  },
  {
    id: "mitochondria",
    nameHi: "माइटोकॉन्ड्रिया (Mitochondria)",
    nameEn: "Mitochondria",
    color: "#D97706",
    funcHi:
      "कोशिका का बिजलीघर (Powerhouse of Cell)। यह कोशिकीय श्वसन द्वारा ATP (एडेनोसिन ट्राइफॉस्फेट) के रूप में ऊर्जा उत्पन्न करता है।",
    funcEn:
      "Powerhouse of the cell. Generates energy in the form of ATP through cellular respiration. Has its own DNA and ribosomes.",
    examTipHi: "बिहार बोर्ड टिप: ATP को कोशिका की 'ऊर्जा मुद्रा' (Energy Currency) कहा जाता है।",
    examTipEn: "Bihar Board Tip: ATP is called the 'Energy Currency' of the cell.",
  },
  {
    id: "chloroplast",
    nameHi: "हरितलवक (Chloroplast)",
    nameEn: "Chloroplast",
    plantOnly: true,
    color: "#059669",
    funcHi:
      "केवल पादप कोशिका में पाया जाता है। इसमें क्लोरोफिल वर्णक होता है जो सूर्य के प्रकाश से प्रकाश-संश्लेषण (Photosynthesis) कर भोजन बनाता है।",
    funcEn:
      "Found only in Plant Cells. Contains green chlorophyll pigment that performs photosynthesis to synthesize glucose.",
    examTipHi: "बिहार बोर्ड टिप: हरितलवक को पादप कोशिका का 'रसोईघर' (Kitchen of Cell) कहते हैं।",
    examTipEn: "Bihar Board Tip: Chloroplast is known as the 'Kitchen of the Plant Cell'.",
  },
  {
    id: "vacuole",
    nameHi: "रसधानी (Vacuole)",
    nameEn: "Vacuole",
    color: "#0284C7",
    funcHi:
      "पादप कोशिका में यह बहुत बड़ी (50–90% आयतन) होती है और जल-खनिज संचय कर कोशिका को स्फीति (turgidity) देती है। जंतु कोशिका में रसधानियाँ छोटी होती हैं।",
    funcEn:
      "Huge central storage sac (50–90% volume) in Plant Cells maintaining turgidity; much smaller and temporary in Animal Cells.",
    examTipHi: "बिहार बोर्ड टिप: पादप कोशिका का केंद्रक बड़ी रसधानी के कारण परिधि की ओर खिसक जाता है।",
    examTipEn: "Bihar Board Tip: Large central vacuole pushes the plant nucleus toward the periphery.",
  },
  {
    id: "ribosome-er",
    nameHi: "राइबोसोम व अंतर्द्रव्यी जालिका (ER)",
    nameEn: "Ribosome & Endoplasmic Reticulum",
    color: "#9333EA",
    funcHi:
      "खुरदरी ER (RER) पर लगे राइबोसोम प्रोटीन संश्लेषण करते हैं, जबकि चिकनी ER (SER) वसा/लिपिड निर्माण और विषहरण (detoxification) में मदद करती है।",
    funcEn:
      "Rough ER carries Ribosomes (protein factories); Smooth ER synthesizes lipids and helps detoxify drugs/poisons in liver cells.",
    examTipHi: "बिहार बोर्ड टिप: राइबोसोम को 'प्रोटीन की फैक्ट्री' कहा जाता है।",
    examTipEn: "Bihar Board Tip: Ribosomes are called the 'Protein Factories' of the cell.",
  },
  {
    id: "cell-wall",
    nameHi: "कोशिका भित्ति (Cell Wall)",
    nameEn: "Cell Wall",
    plantOnly: true,
    color: "#15803D",
    funcHi:
      "केवल पादप कोशिका में कोशिका झिल्ली के बाहर पाई जाने वाली सेल्यूलोज़ की दृढ़ परत। यह पौधों को निश्चित आकार व परासरण सुरक्षा देती है।",
    funcEn:
      "Rigid cellulose outer layer present only in Plant Cells (absent in Animal Cells). Provides mechanical strength and prevents bursting.",
    examTipHi: "बिहार बोर्ड टिप: पादप कोशिका भित्ति मुख्यतः सेल्यूलोज़ (Cellulose) की बनी होती है।",
    examTipEn: "Bihar Board Tip: Plant cell wall is primarily made of Cellulose.",
  },
];

function CellExplorerSim() {
  const { t } = useLanguage();
  const reducedMotion = usePrefersReducedMotion();
  const [cellType, setCellType] = useState<"plant" | "animal">("plant");
  const [selectedId, setSelectedId] = useState<OrganelleId>("mitochondria");
  const phase = useAnimationPhase(true, reducedMotion);

  const pulse = reducedMotion ? 1 : 1 + 0.025 * Math.sin(phase * 2.2);
  const selected = ORGANELLES.find((o) => o.id === selectedId) ?? ORGANELLES[0];
  const absentInAnimal = cellType === "animal" && Boolean(selected.plantOnly);

  const handleSvgSelect = (id: OrganelleId) => setSelectedId(id);

  return (
    <SimShell
      icon={<Microscope className="h-5 w-5" />}
      titleHi="पादप बनाम जंतु कोशिका इंटरैक्टिव एक्सप्लोरर"
      titleEn="Interactive Plant vs Animal Cell Explorer"
      subtitleHi="कोशिकांगों पर टैप करें और उनके कार्य व बिहार बोर्ड परीक्षा टिप तुरंत देखें।"
      subtitleEn="Toggle Plant/Animal cell and tap any organelle to highlight its function & exam tip."
    >
      {/* Cell Type Switcher */}
      <div className="no-print flex flex-wrap gap-2">
        <SimPillButton
          active={cellType === "plant"}
          onClick={() => setCellType("plant")}
        >
          <Sprout className="h-4 w-4" />
          <span>{t("पादप कोशिका (Plant Cell)", "Plant Cell")}</span>
        </SimPillButton>
        <SimPillButton
          active={cellType === "animal"}
          onClick={() => setCellType("animal")}
        >
          <Microscope className="h-4 w-4" />
          <span>{t("जंतु कोशिका (Animal Cell)", "Animal Cell")}</span>
        </SimPillButton>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-12 gap-4 items-center">
        {/* Interactive Cell SVG */}
        <div className="md:col-span-7 rounded-paper border border-hairline bg-canvas p-2.5">
          <svg
            viewBox="0 0 360 230"
            className="w-full h-auto max-w-full block select-none"
            role="img"
            aria-label={
              cellType === "plant"
                ? t("पादप कोशिका का चित्र", "Plant Cell Diagram")
                : t("जंतु कोशिका का चित्र", "Animal Cell Diagram")
            }
          >
            {cellType === "plant" ? (
              <g>
                {/* Rigid Hexagonal Cell Wall */}
                <polygon
                  points="52,24 308,24 340,115 308,206 52,206 20,115"
                  fill="#DCFCE7"
                  fillOpacity="0.28"
                  stroke={selectedId === "cell-wall" ? "#15803D" : "#059669"}
                  strokeWidth={selectedId === "cell-wall" ? 8 : 5}
                  className="cursor-pointer transition-all"
                  onClick={() => handleSvgSelect("cell-wall")}
                />
                {/* Inner Plasma Membrane */}
                <polygon
                  points="58,32 302,32 330,115 302,198 58,198 30,115"
                  fill="var(--bg-surface)"
                  fillOpacity="0.88"
                  stroke="#10B981"
                  strokeWidth="1.6"
                  strokeDasharray="4 2"
                />

                {/* Large Central Vacuole */}
                <g
                  transform={`translate(132, 118) scale(${pulse}) translate(-132, -118)`}
                  className="cursor-pointer"
                  onClick={() => handleSvgSelect("vacuole")}
                >
                  <rect
                    x="74"
                    y="66"
                    width="116"
                    height="98"
                    rx="30"
                    fill="#38BDF8"
                    fillOpacity={selectedId === "vacuole" ? 0.42 : 0.24}
                    stroke="#0284C7"
                    strokeWidth={selectedId === "vacuole" ? 3 : 1.6}
                  />
                  <text
                    x="132"
                    y="119"
                    textAnchor="middle"
                    fontSize="10"
                    fontWeight="700"
                    fill="var(--text-ink)"
                  >
                    {t("रसधानी", "Vacuole")}
                  </text>
                </g>

                {/* Nucleus (pushed to right) */}
                <g
                  transform={`translate(248, 102) scale(${pulse}) translate(-248, -102)`}
                  className="cursor-pointer"
                  onClick={() => handleSvgSelect("nucleus")}
                >
                  <circle
                    cx="248"
                    cy="102"
                    r="28"
                    fill="#6366F1"
                    fillOpacity={selectedId === "nucleus" ? 0.38 : 0.22}
                    stroke="#4F46E5"
                    strokeWidth={selectedId === "nucleus" ? 3.2 : 1.8}
                  />
                  <circle cx="252" cy="100" r="10" fill="#4338CA" />
                  <text
                    x="248"
                    y="141"
                    textAnchor="middle"
                    fontSize="9.5"
                    fontWeight="700"
                    fill="var(--text-ink)"
                  >
                    {t("केंद्रक", "Nucleus")}
                  </text>
                </g>

                {/* Ribosome & ER near Nucleus */}
                <g
                  className="cursor-pointer"
                  onClick={() => handleSvgSelect("ribosome-er")}
                >
                  <path
                    d="M214,132 Q232,148 258,144 Q282,140 288,120"
                    fill="none"
                    stroke="#9333EA"
                    strokeWidth={selectedId === "ribosome-er" ? 3.5 : 2}
                    strokeLinecap="round"
                  />
                  <path
                    d="M210,142 Q236,158 264,154 Q290,148 296,128"
                    fill="none"
                    stroke="#9333EA"
                    strokeWidth={selectedId === "ribosome-er" ? 3.5 : 2}
                    strokeLinecap="round"
                  />
                  {[
                    [218, 136],
                    [236, 146],
                    [254, 145],
                    [274, 138],
                    [286, 128],
                  ].map(([rx, ry], i) => (
                    <circle key={i} cx={rx} cy={ry} r="2.6" fill="#7E22CE" />
                  ))}
                </g>

                {/* Chloroplasts */}
                {[
                  { x: 96, y: 50, rot: -12 },
                  { x: 266, y: 56, rot: 18 },
                  { x: 244, y: 176, rot: -8 },
                ].map((ch, idx) => (
                  <g
                    key={idx}
                    transform={`translate(${ch.x}, ${ch.y}) rotate(${ch.rot}) scale(${pulse})`}
                    className="cursor-pointer"
                    onClick={() => handleSvgSelect("chloroplast")}
                  >
                    <ellipse
                      cx="0"
                      cy="0"
                      rx="21"
                      ry="10"
                      fill="#10B981"
                      fillOpacity={selectedId === "chloroplast" ? 0.52 : 0.32}
                      stroke="#059669"
                      strokeWidth={selectedId === "chloroplast" ? 2.8 : 1.5}
                    />
                    <line x1="-10" y1="-3" x2="-4" y2="-3" stroke="#065F46" strokeWidth="2" />
                    <line x1="-2" y1="2" x2="5" y2="2" stroke="#065F46" strokeWidth="2" />
                    <line x1="7" y1="-2" x2="13" y2="-2" stroke="#065F46" strokeWidth="2" />
                  </g>
                ))}

                {/* Mitochondria */}
                {[
                  { x: 184, y: 52, rot: 8 },
                  { x: 112, y: 182, rot: -10 },
                ].map((m, idx) => (
                  <g
                    key={idx}
                    transform={`translate(${m.x}, ${m.y}) rotate(${m.rot}) scale(${pulse})`}
                    className="cursor-pointer"
                    onClick={() => handleSvgSelect("mitochondria")}
                  >
                    <ellipse
                      cx="0"
                      cy="0"
                      rx="20"
                      ry="9.5"
                      fill="#F59E0B"
                      fillOpacity={selectedId === "mitochondria" ? 0.45 : 0.25}
                      stroke="#D97706"
                      strokeWidth={selectedId === "mitochondria" ? 2.8 : 1.5}
                    />
                    <path
                      d="M-13,0 Q-9,-5 -5,0 T3,0 T11,0"
                      fill="none"
                      stroke="#B45309"
                      strokeWidth="1.6"
                    />
                  </g>
                ))}
              </g>
            ) : (
              <g>
                {/* Flexible Oval Plasma Membrane (No Cell Wall) */}
                <ellipse
                  cx="180"
                  cy="115"
                  rx="142"
                  ry="94"
                  fill="var(--bg-surface)"
                  stroke="#3B6CE8"
                  strokeWidth="3"
                />
                <ellipse
                  cx="180"
                  cy="115"
                  rx="136"
                  ry="88"
                  fill="#60A5FA"
                  fillOpacity="0.06"
                />

                {/* Central Nucleus */}
                <g
                  transform={`translate(180, 110) scale(${pulse}) translate(-180, -110)`}
                  className="cursor-pointer"
                  onClick={() => handleSvgSelect("nucleus")}
                >
                  <circle
                    cx="180"
                    cy="110"
                    r="34"
                    fill="#6366F1"
                    fillOpacity={selectedId === "nucleus" ? 0.42 : 0.24}
                    stroke="#4F46E5"
                    strokeWidth={selectedId === "nucleus" ? 3.2 : 1.8}
                  />
                  <circle cx="184" cy="108" r="12" fill="#4338CA" />
                  <text
                    x="180"
                    y="156"
                    textAnchor="middle"
                    fontSize="10"
                    fontWeight="700"
                    fill="var(--text-ink)"
                  >
                    {t("केंद्रक", "Nucleus")}
                  </text>
                </g>

                {/* ER + Ribosomes wrapping nucleus */}
                <g
                  className="cursor-pointer"
                  onClick={() => handleSvgSelect("ribosome-er")}
                >
                  <path
                    d="M136,88 Q124,112 136,138"
                    fill="none"
                    stroke="#9333EA"
                    strokeWidth={selectedId === "ribosome-er" ? 3.5 : 2}
                    strokeLinecap="round"
                  />
                  <path
                    d="M126,84 Q112,112 126,144"
                    fill="none"
                    stroke="#9333EA"
                    strokeWidth={selectedId === "ribosome-er" ? 3.5 : 2}
                    strokeLinecap="round"
                  />
                  <path
                    d="M224,88 Q236,112 224,138"
                    fill="none"
                    stroke="#9333EA"
                    strokeWidth={selectedId === "ribosome-er" ? 3.5 : 2}
                    strokeLinecap="round"
                  />
                  {[
                    [131, 95],
                    [125, 112],
                    [131, 130],
                    [229, 98],
                    [232, 116],
                    [227, 132],
                  ].map(([rx, ry], i) => (
                    <circle key={i} cx={rx} cy={ry} r="2.7" fill="#7E22CE" />
                  ))}
                </g>

                {/* Mitochondria */}
                {[
                  { x: 96, y: 74, rot: -22 },
                  { x: 264, y: 80, rot: 24 },
                  { x: 248, y: 162, rot: -15 },
                ].map((m, idx) => (
                  <g
                    key={idx}
                    transform={`translate(${m.x}, ${m.y}) rotate(${m.rot}) scale(${pulse})`}
                    className="cursor-pointer"
                    onClick={() => handleSvgSelect("mitochondria")}
                  >
                    <ellipse
                      cx="0"
                      cy="0"
                      rx="22"
                      ry="10"
                      fill="#F59E0B"
                      fillOpacity={selectedId === "mitochondria" ? 0.48 : 0.26}
                      stroke="#D97706"
                      strokeWidth={selectedId === "mitochondria" ? 2.8 : 1.6}
                    />
                    <path
                      d="M-14,0 Q-10,-5 -6,0 T2,0 T10,0"
                      fill="none"
                      stroke="#B45309"
                      strokeWidth="1.6"
                    />
                  </g>
                ))}

                {/* Small Vacuoles */}
                {[
                  { x: 98, y: 150, r: 15 },
                  { x: 274, y: 124, r: 12 },
                ].map((v, idx) => (
                  <g
                    key={idx}
                    transform={`translate(${v.x}, ${v.y}) scale(${pulse}) translate(${-v.x}, ${-v.y})`}
                    className="cursor-pointer"
                    onClick={() => handleSvgSelect("vacuole")}
                  >
                    <circle
                      cx={v.x}
                      cy={v.y}
                      r={v.r}
                      fill="#38BDF8"
                      fillOpacity={selectedId === "vacuole" ? 0.45 : 0.25}
                      stroke="#0284C7"
                      strokeWidth={selectedId === "vacuole" ? 2.8 : 1.5}
                    />
                  </g>
                ))}
              </g>
            )}
          </svg>
        </div>

        {/* Selected Organelle Detail Card */}
        <div className="md:col-span-5 space-y-3 min-w-0">
          <div className="rounded-paper border border-hairline bg-surface-subtle p-4 space-y-2.5">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <h3 className="text-sm sm:text-base font-bold text-ink">
                <BiText hi={selected.nameHi} en={selected.nameEn} />
              </h3>
              {absentInAnimal ? (
                <Badge variant="crimson">
                  {t("जंतु कोशिका में अनुपस्थित", "Absent in Animal Cell")}
                </Badge>
              ) : selected.plantOnly ? (
                <Badge variant="emerald">{t("केवल पादप कोशिका", "Plant Only")}</Badge>
              ) : (
                <Badge variant="indigo">{t("दोनों में उपस्थित", "Both Cells")}</Badge>
              )}
            </div>

            {absentInAnimal ? (
              <p className="text-xs sm:text-sm text-crimson-ink leading-relaxed font-medium">
                {t(
                  `जंतु कोशिका में ${selected.nameHi} नहीं पाया जाता है। यह पादप और जंतु कोशिका के बीच एक प्रमुख अंतर है!`,
                  `${selected.nameEn} is ABSENT in Animal Cells — a key distinction between Plant and Animal cells!`
                )}
              </p>
            ) : null}

            <p className="text-xs sm:text-sm text-ink leading-relaxed">
              <BiText hi={selected.funcHi} en={selected.funcEn} />
            </p>
          </div>

          <div className="rounded-paper border border-amber-warm/30 bg-surface-warm p-3 text-xs sm:text-sm text-ink leading-relaxed">
            <BiText hi={selected.examTipHi} en={selected.examTipEn} />
          </div>
        </div>
      </div>

      {/* Organelle Selector Buttons */}
      <div className="no-print flex flex-wrap gap-2">
        {ORGANELLES.map((org) => (
          <SimPillButton
            key={org.id}
            active={selectedId === org.id}
            onClick={() => setSelectedId(org.id)}
          >
            <span
              className="h-2.5 w-2.5 rounded-full shrink-0"
              style={{ backgroundColor: org.color }}
            />
            <span>{t(org.nameHi, org.nameEn)}</span>
          </SimPillButton>
        ))}
      </div>
    </SimShell>
  );
}

/* ============================================================================
   4. Interactive Motion & v-t Graph Animator (bseb-9-sci-ch7..ch10)
   ============================================================================ */

function MotionVtGraphSim() {
  const { t } = useLanguage();
  const reducedMotion = usePrefersReducedMotion();
  const [u, setU] = useState(6);
  const [a, setA] = useState(2);
  const [playing, setPlaying] = useState(true);
  const [elapsed, setElapsed] = useState(2.5);

  const maxT = 8;

  useEffect(() => {
    if (!playing || reducedMotion) return;
    let rafId = 0;
    let lastTs = performance.now();

    const tick = (now: number) => {
      const dt = Math.min((now - lastTs) / 1000, 0.05);
      lastTs = now;
      setElapsed((prev) => {
        const next = prev + dt;
        return next > maxT ? 0 : next;
      });
      rafId = requestAnimationFrame(tick);
    };

    rafId = requestAnimationFrame(tick);
    return () => cancelAnimationFrame(rafId);
  }, [playing, reducedMotion]);

  // If deceleration brings velocity to 0 before elapsed, clamp at stopping time
  const stopTime = a < 0 ? -u / a : Infinity;
  const effT = Math.min(elapsed, stopTime);
  const vNow = Math.max(0, u + a * effT);
  const sNow = Math.max(0, u * effT + 0.5 * a * effT * effT);

  // Max scale for v-t graph
  const vAtMax = Math.max(0, u + a * Math.min(maxT, stopTime));
  const vMaxAxis = Math.max(20, Math.ceil(Math.max(u, vAtMax) / 10) * 10);

  // Map track position (0..220m wraps cleanly on visual track)
  const trackMaxDist = Math.max(100, u * maxT + Math.max(0, 0.5 * a * maxT * maxT));
  const trainX = 28 + Math.min(1, sNow / trackMaxDist) * 268;

  // Graph coordinates: x in [44..332], y in [112..200]
  const gx = (timeSec: number) => 44 + (timeSec / maxT) * 288;
  const gy = (vel: number) => 200 - (Math.max(0, Math.min(vMaxAxis, vel)) / vMaxAxis) * 84;

  // Build shaded polygon points under v-t curve up to elapsed
  const polyPts: Array<[number, number]> = [
    [gx(0), gy(0)],
    [gx(0), gy(u)],
  ];
  if (elapsed > stopTime) {
    polyPts.push([gx(stopTime), gy(0)]);
  } else {
    polyPts.push([gx(elapsed), gy(vNow)]);
    polyPts.push([gx(elapsed), gy(0)]);
  }
  const polyPoints = polyPts
    .map(([x, y]) => `${x.toFixed(1)},${y.toFixed(1)}`)
    .join(" ");

  const motionKind =
    a === 0
      ? { hi: "एकसमान गति (Uniform Velocity)", en: "Uniform Velocity (a = 0)", variant: "emerald" as const }
      : a > 0
      ? { hi: "त्वरित गति (Uniform Acceleration)", en: "Uniform Acceleration (a > 0)", variant: "indigo" as const }
      : { hi: "मंदित गति (Retardation / Braking)", en: "Retardation / Braking (a < 0)", variant: "amber" as const };

  return (
    <SimShell
      icon={<Train className="h-5 w-5" />}
      titleHi="गति के समीकरण एवं वेग-समय (v-t) ग्राफ़ लैब"
      titleEn="Equations of Motion & Live v-t Graph Lab"
      subtitleHi="प्रारंभिक वेग (u) और त्वरण (a) बदलें — ट्रेन की गति और v-t ग्राफ़ का क्षेत्रफल (विस्थापन) लाइव देखें।"
      subtitleEn="Adjust initial velocity (u) & acceleration (a) to animate the train and live velocity-time graph."
    >
      <div className="rounded-paper border border-hairline bg-canvas p-2.5">
        <svg
          viewBox="0 0 360 226"
          className="w-full h-auto max-w-full block select-none"
          role="img"
          aria-label={t("ट्रेन गति एवं वेग-समय ग्राफ़", "Train Motion and Velocity-Time Graph")}
        >
          {/* Track Section */}
          <rect
            x="16"
            y="10"
            width="328"
            height="72"
            rx="10"
            fill="var(--bg-surface)"
            stroke="var(--border-hairline)"
            strokeWidth="1.2"
          />
          <line x1="26" y1="64" x2="334" y2="64" stroke="var(--border-strong)" strokeWidth="2.5" />
          {[0, 0.25, 0.5, 0.75, 1].map((frac, idx) => {
            const mx = 28 + frac * 296;
            const distLabel = Math.round(frac * trackMaxDist);
            return (
              <g key={idx}>
                <line x1={mx} y1="60" x2={mx} y2="68" stroke="var(--text-muted)" strokeWidth="1.2" />
                <text
                  x={mx}
                  y="77"
                  textAnchor="middle"
                  fontSize="7.5"
                  fill="var(--text-muted)"
                >
                  {distLabel}m
                </text>
              </g>
            );
          })}

          {/* Animated Train */}
          <g transform={`translate(${trainX}, 35)`}>
            <rect x="0" y="6" width="38" height="18" rx="4" fill="#1E3A8A" />
            <rect x="24" y="9" width="10" height="7" rx="1.5" fill="#93C5FD" />
            <rect x="6" y="10" width="14" height="6" rx="1.5" fill="#DBEAFE" />
            <rect x="30" y="1" width="5" height="6" rx="1" fill="#D97706" />
            <circle cx="9" cy="25.5" r="3.8" fill="#334155" stroke="#CBD5E1" strokeWidth="1.2" />
            <circle cx="29" cy="25.5" r="3.8" fill="#334155" stroke="#CBD5E1" strokeWidth="1.2" />
            <text
              x="19"
              y="-2"
              textAnchor="middle"
              fontSize="8"
              fontWeight="700"
              fill="var(--accent-indigo-ink)"
            >
              {vNow.toFixed(1)} m/s
            </text>
          </g>

          {/* v-t Graph Panel */}
          <rect
            x="16"
            y="94"
            width="328"
            height="124"
            rx="10"
            fill="var(--bg-surface)"
            stroke="var(--border-hairline)"
            strokeWidth="1.2"
          />

          {/* Grid lines */}
          {[0.25, 0.5, 0.75, 1].map((f) => {
            const yPos = 200 - f * 84;
            return (
              <g key={f}>
                <line
                  x1="44"
                  y1={yPos}
                  x2="332"
                  y2={yPos}
                  stroke="var(--border-hairline)"
                  strokeWidth="1"
                  strokeDasharray="3 3"
                />
                <text x="39" y={yPos + 3} textAnchor="end" fontSize="7.5" fill="var(--text-muted)">
                  {Math.round(f * vMaxAxis)}
                </text>
              </g>
            );
          })}

          {/* Axes */}
          <line x1="44" y1="110" x2="44" y2="200" stroke="var(--text-secondary)" strokeWidth="1.5" />
          <line x1="44" y1="200" x2="334" y2="200" stroke="var(--text-secondary)" strokeWidth="1.5" />
          <text x="26" y="106" fontSize="8" fontWeight="700" fill="var(--text-secondary)">
            v (m/s)
          </text>
          <text x="315" y="213" fontSize="8" fontWeight="700" fill="var(--text-secondary)">
            t (s)
          </text>

          {/* Time ticks */}
          {[0, 2, 4, 6, 8].map((sec) => (
            <text
              key={sec}
              x={gx(sec)}
              y="212"
              textAnchor="middle"
              fontSize="7.5"
              fill="var(--text-muted)"
            >
              {sec}s
            </text>
          ))}

          {/* Shaded Area = Displacement s */}
          <polygon points={polyPoints} fill="#3B6CE8" fillOpacity="0.18" />

          {/* Full reference line */}
          <line
            x1={gx(0)}
            y1={gy(u)}
            x2={gx(Math.min(maxT, stopTime))}
            y2={gy(vAtMax)}
            stroke="var(--border-strong)"
            strokeWidth="1.5"
            strokeDasharray="4 3"
          />

          {/* Active traced line */}
          <line
            x1={gx(0)}
            y1={gy(u)}
            x2={gx(effT)}
            y2={gy(vNow)}
            stroke="#1E3A8A"
            strokeWidth="2.8"
            strokeLinecap="round"
          />
          {elapsed > stopTime && (
            <line
              x1={gx(stopTime)}
              y1={gy(0)}
              x2={gx(elapsed)}
              y2={gy(0)}
              stroke="#D97706"
              strokeWidth="2.5"
            />
          )}

          {/* Moving Dot */}
          <circle
            cx={gx(elapsed)}
            cy={gy(vNow)}
            r="4.8"
            fill="#D97706"
            stroke="#FFFFFF"
            strokeWidth="1.5"
          />
          <text
            x="188"
            y="108"
            textAnchor="middle"
            fontSize="8.5"
            fontWeight="700"
            fill="var(--accent-indigo-ink)"
          >
            {t("छायांकित क्षेत्रफल = विस्थापन (s)", "Shaded Area = Displacement (s)")} = {sNow.toFixed(1)} m
          </text>
        </svg>
      </div>

      {/* Controls */}
      <div className="no-print space-y-3">
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <SimSlider
            id="sim-motion-u"
            labelHi="प्रारंभिक वेग (u)"
            labelEn="Initial Velocity (u)"
            value={u}
            min={0}
            max={20}
            step={1}
            displayValue={`${u} m/s`}
            onChange={(val) => {
              setU(val);
              setElapsed(0);
            }}
          />
          <SimSlider
            id="sim-motion-a"
            labelHi="त्वरण (a)"
            labelEn="Acceleration (a)"
            value={a}
            min={-4}
            max={5}
            step={0.5}
            displayValue={`${a >= 0 ? "+" : ""}${a} m/s²`}
            onChange={(val) => {
              setA(val);
              setElapsed(0);
            }}
          />
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <SimPillButton active={playing} onClick={() => setPlaying((p) => !p)}>
            {playing ? <Pause className="h-4 w-4" /> : <Play className="h-4 w-4" />}
            <span>{playing ? t("रोकें", "Pause") : t("चलाएँ", "Play")}</span>
          </SimPillButton>
          <SimPillButton
            onClick={() => {
              setElapsed(0);
              setPlaying(true);
            }}
          >
            <RotateCcw className="h-4 w-4" />
            <span>{t("रीसेट (t = 0)", "Reset (t = 0)")}</span>
          </SimPillButton>
          <Badge variant={motionKind.variant} className="ml-auto">
            {t(motionKind.hi, motionKind.en)}
          </Badge>
        </div>
      </div>

      {/* Live Equations */}
      <div className="rounded-paper border border-hairline bg-surface-subtle p-3.5 grid grid-cols-1 sm:grid-cols-2 gap-3 text-xs sm:text-sm">
        <div className="rounded-lg bg-surface border border-hairline p-2.5 space-y-1">
          <div className="text-[11px] font-bold uppercase text-ink-muted">
            {t("प्रथम समीकरण (अंतिम वेग)", "1st Equation (Final Velocity)")}
          </div>
          <BiMathText
            hi={`$v = u + at = ${u} + (${a})(${effT.toFixed(1)}) = ${vNow.toFixed(1)}\\text{ m/s}$`}
            en={`$v = u + at = ${u} + (${a})(${effT.toFixed(1)}) = ${vNow.toFixed(1)}\\text{ m/s}$`}
          />
        </div>
        <div className="rounded-lg bg-surface border border-hairline p-2.5 space-y-1">
          <div className="text-[11px] font-bold uppercase text-ink-muted">
            {t("द्वितीय समीकरण (विस्थापन)", "2nd Equation (Displacement)")}
          </div>
          <BiMathText
            hi={`$s = ut + \\frac{1}{2}at^2 = ${sNow.toFixed(1)}\\text{ m}$ ($t=${elapsed.toFixed(1)}\\text{ s}$)`}
            en={`$s = ut + \\frac{1}{2}at^2 = ${sNow.toFixed(1)}\\text{ m}$ ($t=${elapsed.toFixed(1)}\\text{ s}$)`}
          />
        </div>
      </div>
    </SimShell>
  );
}

/* ============================================================================
   5. Interactive Sound Wave Frequency & Amplitude Lab (bseb-9-sci-ch11)
   ============================================================================ */

function sliderToFreqHz(sliderVal: number): number {
  // Logarithmic mapping from 10 Hz to 28,000 Hz so Infrasound, Audible, and Ultrasound are all easy to reach
  const minLog = Math.log10(10);
  const maxLog = Math.log10(28000);
  const hz = Math.pow(10, minLog + (sliderVal / 100) * (maxLog - minLog));
  if (hz < 100) return Math.round(hz);
  if (hz < 1000) return Math.round(hz / 10) * 10;
  return Math.round(hz / 100) * 100;
}

function freqHzToSlider(hz: number): number {
  const minLog = Math.log10(10);
  const maxLog = Math.log10(28000);
  return Math.round(((Math.log10(Math.max(10, Math.min(28000, hz))) - minLog) / (maxLog - minLog)) * 100);
}

function SoundWaveSim() {
  const { t } = useLanguage();
  const reducedMotion = usePrefersReducedMotion();
  const [freqSlider, setFreqSlider] = useState(50); // ~530 Hz
  const [amplitude, setAmplitude] = useState(6);
  const [playing, setPlaying] = useState(true);
  const phase = useAnimationPhase(playing, reducedMotion);

  const freqHz = sliderToFreqHz(freqSlider);
  const wavelengthM = 340 / freqHz;

  const band = useMemo(() => {
    if (freqHz < 20) {
      return {
        variant: "amber" as const,
        hi: "अवश्रव्य ध्वनि (Infrasound < 20 Hz)",
        en: "Infrasound (< 20 Hz)",
        noteHi: "मानव कान नहीं सुन सकते। हाथी, गैंडे और भूकंप की प्रारंभिक तरंगें अवश्रव्य होती हैं।",
        noteEn: "Below human hearing. Elephants, whales, and early earthquake tremors produce infrasound.",
      };
    }
    if (freqHz <= 20000) {
      return {
        variant: "emerald" as const,
        hi: "श्रव्य ध्वनि (Audible: 20 Hz – 20 kHz)",
        en: "Audible Range (20 Hz – 20 kHz)",
        noteHi: "स्वस्थ मानव कान 20 Hz से 20,000 Hz तक की ध्वनि सुन सकते हैं। अधिक आवृत्ति = उच्च तारत्व (तीखी आवाज़), अधिक आयाम = प्रबल ध्वनि।",
        noteEn: "Human ears hear 20 Hz to 20,000 Hz. Higher frequency = higher pitch; larger amplitude = louder sound.",
      };
    }
    return {
      variant: "indigo" as const,
      hi: "पराश्रव्य ध्वनि (Ultrasound > 20 kHz)",
      en: "Ultrasound (> 20 kHz)",
      noteHi: "चमगादड़ शिकार पकड़ने में और डॉक्टर सोनोग्राफी (Ultrasound) व SONAR समुद्र की गहराई मापने में इसका उपयोग करते हैं।",
      noteEn: "Used by bats for echolocation, doctors in ultrasound imaging, and ships in SONAR depth measurement.",
    };
  }, [freqHz]);

  // Visual wave cycles proportional to slider (1.5 to 7.5 cycles across width)
  const cycles = 1.4 + (freqSlider / 100) * 6.2;
  const ampPx = 6 + amplitude * 3.4;
  const waveSpeed = 2.5 + (freqSlider / 100) * 4.5;

  const sinePath = useMemo(() => {
    const pts: string[] = [];
    for (let i = 0; i <= 90; i++) {
      const frac = i / 90;
      const x = 22 + frac * 316;
      const y = 62 - ampPx * Math.sin(frac * cycles * Math.PI * 2 - phase * waveSpeed);
      pts.push(`${i === 0 ? "M" : "L"}${x.toFixed(1)},${y.toFixed(1)}`);
    }
    return pts.join(" ");
  }, [ampPx, cycles, phase, waveSpeed]);

  const freqPresets = [
    { hz: 12, hi: "12 Hz अवश्रव्य", en: "12 Hz Infra" },
    { hz: 250, hi: "250 Hz मोटी", en: "250 Hz Low" },
    { hz: 1000, hi: "1 kHz मध्यम", en: "1 kHz Mid" },
    { hz: 8000, hi: "8 kHz तीखी", en: "8 kHz High" },
    { hz: 24000, hi: "24 kHz पराश्रव्य", en: "24 kHz Ultra" },
  ];

  return (
    <SimShell
      icon={<Waves className="h-5 w-5" />}
      titleHi="ध्वनि तरंग — आवृत्ति (तारत्व) एवं आयाम (प्रबलता) लैब"
      titleEn="Sound Wave Frequency (Pitch) & Amplitude (Loudness) Lab"
      subtitleHi="आवृत्ति और आयाम बदलकर अनुप्रस्थ ग्राफ़ व अनुदैर्ध्य संपीडन-विरलन कणों को लाइव देखें।"
      subtitleEn="Drag frequency & amplitude to watch the sine wave and longitudinal compression/rarefaction particles."
    >
      <div className="rounded-paper border border-hairline bg-canvas p-2.5">
        <svg
          viewBox="0 0 360 218"
          className="w-full h-auto max-w-full block select-none"
          role="img"
          aria-label={t("ध्वनि तरंग और संपीडन-विरलन एनीमेशन", "Sound Wave and Compression-Rarefaction Animation")}
        >
          {/* Top Panel: Transverse Sine Wave Representation */}
          <rect
            x="14"
            y="10"
            width="332"
            height="104"
            rx="10"
            fill="var(--bg-surface)"
            stroke="var(--border-hairline)"
            strokeWidth="1.2"
          />
          <line
            x1="22"
            y1="62"
            x2="338"
            y2="62"
            stroke="var(--border-strong)"
            strokeWidth="1"
            strokeDasharray="4 3"
          />
          <path
            d={sinePath}
            fill="none"
            stroke="#1E3A8A"
            strokeWidth="2.6"
            strokeLinecap="round"
          />
          <text x="24" y="24" fontSize="8.5" fontWeight="700" fill="var(--text-secondary)">
            {t("दाब-घनत्व तरंग (आयाम A = प्रबलता)", "Pressure Wave (Amplitude A = Loudness)")}
          </text>
          <text
            x="334"
            y="24"
            textAnchor="end"
            fontSize="8.5"
            fontWeight="700"
            fill="var(--accent-amber-ink)"
          >
            {freqHz >= 1000 ? `${(freqHz / 1000).toFixed(1)} kHz` : `${freqHz} Hz`}
          </text>

          {/* Bottom Panel: Longitudinal Air Particle Strip */}
          <rect
            x="14"
            y="124"
            width="332"
            height="84"
            rx="10"
            fill="var(--bg-surface)"
            stroke="var(--border-hairline)"
            strokeWidth="1.2"
          />
          <text x="24" y="138" fontSize="8.5" fontWeight="700" fill="var(--text-secondary)">
            {t("अनुदैर्ध्य वायु कण: संपीडन (C) और विरलन (R)", "Longitudinal Air Particles: Compression (C) & Rarefaction (R)")}
          </text>

          {[0, 1, 2].map((row) =>
            Array.from({ length: 24 }, (_, col) => {
              const frac = col / 23;
              const baseX = 28 + frac * 304;
              const disp =
                (2.5 + amplitude * 0.95) *
                Math.cos(frac * cycles * Math.PI * 2 - phase * waveSpeed);
              const density = Math.sin(frac * cycles * Math.PI * 2 - phase * waveSpeed);
              const px = Math.max(22, Math.min(338, baseX + disp));
              const py = 154 + row * 18;
              return (
                <circle
                  key={`${row}-${col}`}
                  cx={px}
                  cy={py}
                  r={density > 0.35 ? 3.5 : 2.7}
                  fill={density > 0.35 ? "#D97706" : "#3B6CE8"}
                  fillOpacity={density > 0.35 ? 0.95 : 0.6}
                />
              );
            })
          )}
        </svg>
      </div>

      {/* Controls */}
      <div className="no-print space-y-3">
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <SimSlider
            id="sim-sound-freq"
            labelHi="आवृत्ति / तारत्व (Frequency)"
            labelEn="Frequency / Pitch"
            value={freqSlider}
            min={0}
            max={100}
            step={1}
            displayValue={freqHz >= 1000 ? `${(freqHz / 1000).toFixed(1)} kHz` : `${freqHz} Hz`}
            onChange={setFreqSlider}
          />
          <SimSlider
            id="sim-sound-amp"
            labelHi="आयाम / प्रबलता (Amplitude)"
            labelEn="Amplitude / Loudness"
            value={amplitude}
            min={1}
            max={10}
            step={1}
            displayValue={`${amplitude} / 10`}
            onChange={setAmplitude}
          />
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <SimPillButton onClick={() => setPlaying((p) => !p)}>
            {playing ? <Pause className="h-4 w-4" /> : <Play className="h-4 w-4" />}
            <span>{playing ? t("रोकें", "Pause") : t("चलाएँ", "Play")}</span>
          </SimPillButton>
          {freqPresets.map((p) => (
            <SimPillButton
              key={p.hz}
              active={Math.abs(freqHz - p.hz) < Math.max(5, p.hz * 0.15)}
              onClick={() => setFreqSlider(freqHzToSlider(p.hz))}
            >
              <Volume2 className="h-3.5 w-3.5" />
              <span>{t(p.hi, p.en)}</span>
            </SimPillButton>
          ))}
        </div>
      </div>

      {/* Band & Wave Speed Formula */}
      <div className="rounded-paper border border-hairline bg-surface-subtle p-3.5 space-y-2">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <Badge variant={band.variant}>{t(band.hi, band.en)}</Badge>
          <span className="text-xs font-semibold text-indigo-ink">
            <BiMathText
              hi={`$v = \\nu \\lambda \\Rightarrow \\lambda = \\frac{340}{${freqHz}} \\approx ${wavelengthM < 0.1 ? wavelengthM.toFixed(3) : wavelengthM.toFixed(2)}\\text{ m}$`}
              en={`$v = \\nu \\lambda \\Rightarrow \\lambda = \\frac{340}{${freqHz}} \\approx ${wavelengthM < 0.1 ? wavelengthM.toFixed(3) : wavelengthM.toFixed(2)}\\text{ m}$`}
            />
          </span>
        </div>
        <p className="text-xs sm:text-sm text-ink leading-relaxed">
          <BiText hi={band.noteHi} en={band.noteEn} />
        </p>
      </div>
    </SimShell>
  );
}

/* ============================================================================
   6. Interactive Number Line & Irrational Spiral (bseb-9-math-ch1, ch2)
   ============================================================================ */

interface SpiralVertex {
  n: number; // hypotenuse = sqrt(n)
  x: number;
  y: number;
  angleRad: number;
  radius: number;
}

const SPIRAL_VERTICES: SpiralVertex[] = (() => {
  const verts: SpiralVertex[] = [{ n: 1, x: 1, y: 0, angleRad: 0, radius: 1 }];
  for (let k = 1; k <= 5; k++) {
    const prev = verts[k - 1];
    const perpAngle = prev.angleRad + Math.PI / 2;
    const nx = prev.x + Math.cos(perpAngle);
    const ny = prev.y + Math.sin(perpAngle);
    const radius = Math.sqrt(k + 1);
    verts.push({
      n: k + 1,
      x: nx,
      y: ny,
      angleRad: Math.atan2(ny, nx),
      radius,
    });
  }
  return verts;
})();

function IrrationalSpiralSim() {
  const { t } = useLanguage();
  const reducedMotion = usePrefersReducedMotion();
  const [step, setStep] = useState(1); // 1 -> sqrt(2), 2 -> sqrt(3), 3 -> sqrt(4), 4 -> sqrt(5), 5 -> sqrt(6)
  const [arcProgress, setArcProgress] = useState(1);

  // Smoothly animate compass arc sweep whenever step changes
  useEffect(() => {
    if (reducedMotion) {
      setArcProgress(1);
      return;
    }
    setArcProgress(0);
    let rafId = 0;
    const startTs = performance.now();
    const durationMs = 650;

    const tick = (now: number) => {
      const p = Math.min(1, (now - startTs) / durationMs);
      // Cubic ease-out
      const eased = 1 - Math.pow(1 - p, 3);
      setArcProgress(eased);
      if (p < 1) {
        rafId = requestAnimationFrame(tick);
      }
    };
    rafId = requestAnimationFrame(tick);
    return () => cancelAnimationFrame(rafId);
  }, [step, reducedMotion]);

  const originX = 158;
  const originY = 198;
  const scale = 64;
  const toSvg = (vx: number, vy: number) => ({
    sx: originX + vx * scale,
    sy: originY - vy * scale,
  });

  const activeVert = SPIRAL_VERTICES[step];
  const activeR = activeVert.radius * scale;
  const startAng = activeVert.angleRad;
  const currentAng = startAng * (1 - arcProgress);

  const arcStart = toSvg(activeVert.x, activeVert.y);
  const arcTip = toSvg(
    activeVert.radius * Math.cos(currentAng),
    activeVert.radius * Math.sin(currentAng)
  );
  const largeArc = startAng - currentAng > Math.PI ? 1 : 0;
  const compassArcPath = `M ${arcStart.sx.toFixed(1)} ${arcStart.sy.toFixed(1)} A ${activeR.toFixed(
    1
  )} ${activeR.toFixed(1)} 0 ${largeArc} 1 ${arcTip.sx.toFixed(1)} ${arcTip.sy.toFixed(1)}`;

  const targetN = step + 1;
  const isRational = targetN === 4;

  return (
    <SimShell
      icon={<Compass className="h-5 w-5" />}
      titleHi="संख्या रेखा पर अपरिमेय संख्या सर्पिल (√2, √3, √5)"
      titleEn="Number Line & Irrational Spiral (√2, √3, √5)"
      subtitleHi="चरण बढ़ाएँ और देखें पाइथागोरस प्रमेय व परकार (Compass) से अपरिमेय संख्याएँ संख्या रेखा पर कैसे मिलती हैं।"
      subtitleEn="Step through Pythagoras right triangles and watch the compass swing down to mark √2, √3, √4, √5, √6."
    >
      <div className="rounded-paper border border-hairline bg-canvas p-2.5">
        <svg
          viewBox="0 0 360 242"
          className="w-full h-auto max-w-full block select-none"
          role="img"
          aria-label={t(`संख्या रेखा पर √${targetN} का स्थान`, `Locating √${targetN} on Number Line`)}
        >
          {/* Real Number Line */}
          <line
            x1="12"
            y1={originY}
            x2="352"
            y2={originY}
            stroke="var(--text-secondary)"
            strokeWidth="2"
          />
          {[-2, -1, 0, 1, 2, 3].map((num) => {
            const tx = originX + num * scale;
            return (
              <g key={num}>
                <line
                  x1={tx}
                  y1={originY - 5}
                  x2={tx}
                  y2={originY + 5}
                  stroke="var(--text-secondary)"
                  strokeWidth="1.6"
                />
                <text
                  x={tx}
                  y={originY + 18}
                  textAnchor="middle"
                  fontSize="10"
                  fontWeight="700"
                  fill="var(--text-secondary)"
                >
                  {num}
                </text>
              </g>
            );
          })}

          {/* Pythagoras Right Triangles 1..step */}
          {Array.from({ length: step }, (_, idx) => {
            const vPrev = SPIRAL_VERTICES[idx];
            const vCurr = SPIRAL_VERTICES[idx + 1];
            const pO = toSvg(0, 0);
            const pA = toSvg(vPrev.x, vPrev.y);
            const pB = toSvg(vCurr.x, vCurr.y);
            const isActive = idx + 1 === step;
            return (
              <g key={idx}>
                <polygon
                  points={`${pO.sx},${pO.sy} ${pA.sx},${pA.sy} ${pB.sx},${pB.sy}`}
                  fill={isActive ? "#3B6CE8" : "#059669"}
                  fillOpacity={isActive ? 0.22 : 0.1}
                  stroke={isActive ? "#1E3A8A" : "#059669"}
                  strokeWidth={isActive ? 2.2 : 1.3}
                />
                {/* Label hypotenuse */}
                <text
                  x={(pO.sx + pB.sx) / 2 - 4}
                  y={(pO.sy + pB.sy) / 2 - 4}
                  textAnchor="middle"
                  fontSize={isActive ? "10" : "8.5"}
                  fontWeight="700"
                  fill={isActive ? "#1E3A8A" : "var(--text-secondary)"}
                >
                  √{vCurr.n}
                </text>
              </g>
            );
          })}

          {/* Previous marked roots on number line */}
          {Array.from({ length: step - 1 }, (_, idx) => {
            const nVal = idx + 2;
            const mx = originX + Math.sqrt(nVal) * scale;
            return (
              <circle
                key={nVal}
                cx={mx}
                cy={originY}
                r="3.2"
                fill="#059669"
              />
            );
          })}

          {/* Live Swinging Compass Arc */}
          <path
            d={compassArcPath}
            fill="none"
            stroke="#D97706"
            strokeWidth="2.4"
            strokeDasharray="5 3"
          />

          {/* Compass Arm */}
          <line
            x1={originX}
            y1={originY}
            x2={arcTip.sx}
            y2={arcTip.sy}
            stroke="#D97706"
            strokeWidth="1.5"
            strokeOpacity="0.65"
          />

          {/* Active Tip Pinpoint */}
          <circle
            cx={arcTip.sx}
            cy={arcTip.sy}
            r="5.5"
            fill="#D97706"
            stroke="#FFFFFF"
            strokeWidth="1.6"
          />

          {/* Landed Number Line Label */}
          {arcProgress > 0.85 && (
            <g>
              <rect
                x={originX + activeVert.radius * scale - 24}
                y={originY + 22}
                width="48"
                height="18"
                rx="5"
                fill="#D97706"
              />
              <text
                x={originX + activeVert.radius * scale}
                y={originY + 34}
                textAnchor="middle"
                fontSize="10"
                fontWeight="800"
                fill="#FFFFFF"
              >
                √{targetN}
              </text>
            </g>
          )}
        </svg>
      </div>

      {/* Controls */}
      <div className="no-print space-y-3">
        <SimSlider
          id="sim-spiral-step"
          labelHi="सर्पिल चरण (Step 1 → 5)"
          labelEn="Spiral Step (1 → 5)"
          value={step}
          min={1}
          max={5}
          step={1}
          displayValue={`√${targetN} ≈ ${Math.sqrt(targetN).toFixed(3)}`}
          onChange={setStep}
        />

        <div className="flex flex-wrap gap-2">
          {[1, 2, 3, 4, 5].map((s) => (
            <SimPillButton key={s} active={step === s} onClick={() => setStep(s)}>
              <span>√{s + 1}</span>
            </SimPillButton>
          ))}
        </div>
      </div>

      {/* Pythagoras Proof Card */}
      <div className="rounded-paper border border-hairline bg-surface-subtle p-3.5 space-y-2">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <Badge variant={isRational ? "emerald" : "amber"}>
            {isRational
              ? t("परिमेय संख्या (√4 = 2)", "Rational Number (√4 = 2)")
              : t("अपरिमेय संख्या (Irrational)", "Irrational Number")}
          </Badge>
          <span className="font-mono text-xs font-bold text-indigo-ink">
            √{targetN} ≈ {Math.sqrt(targetN).toFixed(4)}...
          </span>
        </div>
        <div className="text-xs sm:text-sm text-ink">
          <BiMathText
            hi={`पाइथागोरस प्रमेय: $(\\sqrt{${targetN - 1}})^2 + 1^2 = ${targetN - 1} + 1 = ${targetN} \\Rightarrow$ कर्ण $= \\sqrt{${targetN}}$`}
            en={`Pythagoras Theorem: $(\\sqrt{${targetN - 1}})^2 + 1^2 = ${targetN - 1} + 1 = ${targetN} \\Rightarrow$ Hypotenuse $= \\sqrt{${targetN}}$`}
          />
        </div>
      </div>
    </SimShell>
  );
}

/* ============================================================================
   7. Interactive Coordinate Plane & Linear Graph Plotter (bseb-9-math-ch3, ch4)
   ============================================================================ */

function CoordinateLinearSim() {
  const { t } = useLanguage();
  const [mode, setMode] = useState<"point" | "linear">("point");
  const [px, setPx] = useState(3);
  const [py, setPy] = useState(-2);
  const [m, setM] = useState(1);
  const [c, setC] = useState(1);

  const cx = 170;
  const cy = 130;
  const stepPx = 22;
  const toX = (x: number) => cx + x * stepPx;
  const toY = (y: number) => cy - y * stepPx;

  const quadrantInfo = useMemo(() => {
    if (px === 0 && py === 0) {
      return { q: 0, hi: "मूल बिंदु (Origin: 0, 0)", en: "Origin (0, 0)", variant: "indigo" as const };
    }
    if (py === 0) {
      return { q: 0, hi: "X-अक्ष पर स्थित (कोटि y = 0)", en: "On X-Axis (Ordinate y = 0)", variant: "amber" as const };
    }
    if (px === 0) {
      return { q: 0, hi: "Y-अक्ष पर स्थित (भुज x = 0)", en: "On Y-Axis (Abscissa x = 0)", variant: "amber" as const };
    }
    if (px > 0 && py > 0) {
      return { q: 1, hi: "चतुर्थांश I (+, +)", en: "Quadrant I (+, +)", variant: "emerald" as const };
    }
    if (px < 0 && py > 0) {
      return { q: 2, hi: "चतुर्थांश II (-, +)", en: "Quadrant II (-, +)", variant: "indigo" as const };
    }
    if (px < 0 && py < 0) {
      return { q: 3, hi: "चतुर्थांश III (-, -)", en: "Quadrant III (-, -)", variant: "amber" as const };
    }
    return { q: 4, hi: "चतुर्थांश IV (+, -)", en: "Quadrant IV (+, -)", variant: "crimson" as const };
  }, [px, py]);

  // Clip line y = mx + c to [-5, 5] x [-5, 5]
  const lineSegment = useMemo(() => {
    const pts: Array<{ x: number; y: number }> = [];
    const addIfValid = (x: number, y: number) => {
      if (x >= -5.001 && x <= 5.001 && y >= -5.001 && y <= 5.001) {
        if (!pts.some((p) => Math.hypot(p.x - x, p.y - y) < 0.01)) {
          pts.push({ x, y });
        }
      }
    };
    addIfValid(-5, m * -5 + c);
    addIfValid(5, m * 5 + c);
    if (Math.abs(m) > 1e-6) {
      addIfValid((-5 - c) / m, -5);
      addIfValid((5 - c) / m, 5);
    }
    return pts.length >= 2 ? [pts[0], pts[1]] : null;
  }, [m, c]);

  const xIntercept = Math.abs(m) > 1e-6 ? -c / m : null;
  const equationLatex = useMemo(() => {
    const mStr = m === 0 ? "" : m === 1 ? "x" : m === -1 ? "-x" : `${m}x`;
    const cStr =
      c === 0 ? (m === 0 ? "0" : "") : c > 0 ? (m === 0 ? `${c}` : ` + ${c}`) : ` - ${Math.abs(c)}`;
    return `$y = ${mStr}${cStr}$`;
  }, [m, c]);

  return (
    <SimShell
      icon={<Activity className="h-5 w-5" />}
      titleHi="निर्देशांक तल एवं रैखिक समीकरण (y = mx + c) प्लॉटर"
      titleEn="Coordinate Plane & Linear Graph Plotter"
      subtitleHi="बिंदु (x, y) के चतुर्थांश देखें या रैखिक समीकरण मोड में सीधी रेखा व अंतःखंड (Intercepts) समझें।"
      subtitleEn="Plot points (x, y) across all 4 quadrants or switch to Linear Equation mode (y = mx + c)."
    >
      <div className="no-print flex flex-wrap gap-2">
        <SimPillButton active={mode === "point"} onClick={() => setMode("point")}>
          <span>{t("बिंदु एवं चतुर्थांश (x, y)", "Point & Quadrants (x, y)")}</span>
        </SimPillButton>
        <SimPillButton active={mode === "linear"} onClick={() => setMode("linear")}>
          <span>{t("रैखिक समीकरण (y = mx + c)", "Linear Equation (y = mx + c)")}</span>
        </SimPillButton>
      </div>

      <div className="rounded-paper border border-hairline bg-canvas p-2.5">
        <svg
          viewBox="0 0 340 260"
          className="w-full h-auto max-w-full block select-none"
          role="img"
          aria-label={t("कार्तीय निर्देशांक तल", "Cartesian Coordinate Plane")}
        >
          {/* Active Quadrant Highlight in Point Mode */}
          {mode === "point" && quadrantInfo.q === 1 && (
            <rect x={cx} y={20} width={110} height={110} fill="#10B981" fillOpacity="0.12" />
          )}
          {mode === "point" && quadrantInfo.q === 2 && (
            <rect x={60} y={20} width={110} height={110} fill="#3B6CE8" fillOpacity="0.12" />
          )}
          {mode === "point" && quadrantInfo.q === 3 && (
            <rect x={60} y={cy} width={110} height={110} fill="#F59E0B" fillOpacity="0.12" />
          )}
          {mode === "point" && quadrantInfo.q === 4 && (
            <rect x={cx} y={cy} width={110} height={110} fill="#EF4444" fillOpacity="0.12" />
          )}

          {/* Grid Lines */}
          {[-5, -4, -3, -2, -1, 1, 2, 3, 4, 5].map((n) => (
            <g key={n} stroke="var(--border-hairline)" strokeWidth="1">
              <line x1={toX(n)} y1={20} x2={toX(n)} y2={240} />
              <line x1={60} y1={toY(n)} x2={280} y2={toY(n)} />
            </g>
          ))}

          {/* X and Y Axes */}
          <line x1={52} y1={cy} x2={288} y2={cy} stroke="var(--text-ink)" strokeWidth="1.8" />
          <line x1={cx} y1={12} x2={cx} y2={248} stroke="var(--text-ink)" strokeWidth="1.8" />
          <text x={294} y={cy + 4} fontSize="10" fontWeight="700" fill="var(--text-ink)">
            X
          </text>
          <text x={cx + 6} y={18} fontSize="10" fontWeight="700" fill="var(--text-ink)">
            Y
          </text>

          {/* Axis Numbers */}
          {[-4, -2, 2, 4].map((n) => (
            <g key={`lbl-${n}`} fontSize="8.5" fill="var(--text-muted)">
              <text x={toX(n)} y={cy + 12} textAnchor="middle">
                {n}
              </text>
              <text x={cx - 10} y={toY(n) + 3} textAnchor="end">
                {n}
              </text>
            </g>
          ))}

          {/* Quadrant Labels */}
          <text x="242" y="36" fontSize="9" fontWeight="700" fill="var(--text-muted)">
            Q I (+,+)
          </text>
          <text x="72" y="36" fontSize="9" fontWeight="700" fill="var(--text-muted)">
            Q II (-,+)
          </text>
          <text x="72" y="232" fontSize="9" fontWeight="700" fill="var(--text-muted)">
            Q III (-,-)
          </text>
          <text x="236" y="232" fontSize="9" fontWeight="700" fill="var(--text-muted)">
            Q IV (+,-)
          </text>

          {mode === "point" ? (
            <g>
              <line
                x1={toX(px)}
                y1={toY(py)}
                x2={toX(px)}
                y2={cy}
                stroke="#3B6CE8"
                strokeWidth="1.5"
                strokeDasharray="4 3"
              />
              <line
                x1={toX(px)}
                y1={toY(py)}
                x2={cx}
                y2={toY(py)}
                stroke="#D97706"
                strokeWidth="1.5"
                strokeDasharray="4 3"
              />
              <circle
                cx={toX(px)}
                cy={toY(py)}
                r="6"
                fill="#1E3A8A"
                stroke="#FFFFFF"
                strokeWidth="2"
              />
              <text
                x={toX(px) + (px >= 3 ? -32 : 10)}
                y={toY(py) + (py >= 4 ? 14 : -8)}
                fontSize="10"
                fontWeight="800"
                fill="var(--text-ink)"
              >
                ({px}, {py})
              </text>
            </g>
          ) : (
            <g>
              {lineSegment && (
                <line
                  x1={toX(lineSegment[0].x)}
                  y1={toY(lineSegment[0].y)}
                  x2={toX(lineSegment[1].x)}
                  y2={toY(lineSegment[1].y)}
                  stroke="#1E3A8A"
                  strokeWidth="2.8"
                  strokeLinecap="round"
                />
              )}
              {/* Y-Intercept (0, c) */}
              {c >= -5 && c <= 5 && (
                <g>
                  <circle cx={toX(0)} cy={toY(c)} r="5" fill="#059669" stroke="#FFFFFF" strokeWidth="1.5" />
                  <text x={toX(0) + 8} y={toY(c) - 6} fontSize="9" fontWeight="700" fill="#059669">
                    (0, {c})
                  </text>
                </g>
              )}
              {/* X-Intercept (-c/m, 0) */}
              {xIntercept !== null && xIntercept >= -5 && xIntercept <= 5 && (
                <g>
                  <circle
                    cx={toX(xIntercept)}
                    cy={toY(0)}
                    r="5"
                    fill="#D97706"
                    stroke="#FFFFFF"
                    strokeWidth="1.5"
                  />
                  <text
                    x={toX(xIntercept)}
                    y={toY(0) - 9}
                    textAnchor="middle"
                    fontSize="9"
                    fontWeight="700"
                    fill="#D97706"
                  >
                    ({Number(xIntercept.toFixed(1))}, 0)
                  </text>
                </g>
              )}
            </g>
          )}
        </svg>
      </div>

      {/* Controls */}
      <div className="no-print grid grid-cols-1 sm:grid-cols-2 gap-3">
        {mode === "point" ? (
          <>
            <SimSlider
              id="sim-coord-x"
              labelHi="भुज / X-निर्देशांक (Abscissa)"
              labelEn="Abscissa (x)"
              value={px}
              min={-5}
              max={5}
              step={1}
              displayValue={`x = ${px}`}
              onChange={setPx}
            />
            <SimSlider
              id="sim-coord-y"
              labelHi="कोटि / Y-निर्देशांक (Ordinate)"
              labelEn="Ordinate (y)"
              value={py}
              min={-5}
              max={5}
              step={1}
              displayValue={`y = ${py}`}
              onChange={setPy}
            />
          </>
        ) : (
          <>
            <SimSlider
              id="sim-line-m"
              labelHi="ढाल (Slope m)"
              labelEn="Slope (m)"
              value={m}
              min={-3}
              max={3}
              step={0.5}
              displayValue={`m = ${m}`}
              onChange={setM}
            />
            <SimSlider
              id="sim-line-c"
              labelHi="Y-अंतःखंड (Intercept c)"
              labelEn="Y-Intercept (c)"
              value={c}
              min={-4}
              max={4}
              step={0.5}
              displayValue={`c = ${c}`}
              onChange={setC}
            />
          </>
        )}
      </div>

      {/* Readout */}
      <div className="rounded-paper border border-hairline bg-surface-subtle p-3.5 text-xs sm:text-sm space-y-1.5">
        {mode === "point" ? (
          <div className="flex flex-wrap items-center justify-between gap-2">
            <Badge variant={quadrantInfo.variant}>
              {t(quadrantInfo.hi, quadrantInfo.en)}
            </Badge>
            <BiMathText
              hi={`बिंदु $P(${px}, ${py})$ — भुज $= ${px}$, कोटि $= ${py}$`}
              en={`Point $P(${px}, ${py})$ — Abscissa $= ${px}$, Ordinate $= ${py}$`}
            />
          </div>
        ) : (
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div className="font-bold text-indigo-ink">
              <BiMathText
                hi={`समीकरण: ${equationLatex}`}
                en={`Equation: ${equationLatex}`}
              />
            </div>
            <div className="text-ink-secondary">
              {t(
                `Y-अंतःखंड: (0, ${c}) • X-अंतःखंड: ${xIntercept === null ? "कोई नहीं (समांतर)" : `(${xIntercept.toFixed(1)}, 0)`}`,
                `Y-intercept: (0, ${c}) • X-intercept: ${xIntercept === null ? "None (parallel)" : `(${xIntercept.toFixed(1)}, 0)`}`
              )}
            </div>
          </div>
        )}
      </div>
    </SimShell>
  );
}

/* ============================================================================
   8. Parallel Lines, Transversal & Triangle Angle Sum Explorer (bseb-9-math-ch5..ch8)
   ============================================================================ */

function describeArc(
  cx: number,
  cy: number,
  r: number,
  startDeg: number,
  endDeg: number
): string {
  const sRad = (startDeg * Math.PI) / 180;
  const eRad = (endDeg * Math.PI) / 180;
  const x1 = cx + r * Math.cos(sRad);
  const y1 = cy + r * Math.sin(sRad);
  const x2 = cx + r * Math.cos(eRad);
  const y2 = cy + r * Math.sin(eRad);
  let sweep = endDeg - startDeg;
  while (sweep < 0) sweep += 360;
  const largeArc = sweep > 180 ? 1 : 0;
  return `M ${cx} ${cy} L ${x1.toFixed(1)} ${y1.toFixed(1)} A ${r} ${r} 0 ${largeArc} 1 ${x2.toFixed(
    1
  )} ${y2.toFixed(1)} Z`;
}

function ParallelAnglesSim() {
  const { t } = useLanguage();
  const [mode, setMode] = useState<"parallel" | "triangle">("parallel");
  const [theta, setTheta] = useState(65); // 35..145 deg
  const [focus, setFocus] = useState<"corresponding" | "alternate" | "cointerior">("corresponding");
  const [apexX, setApexX] = useState(165); // 95..265 for triangle mode

  const supp = 180 - theta;
  const rad = (theta * Math.PI) / 180;
  const tanT = Math.tan(rad);

  // Parallel lines at y1=72, y2=156; transversal through center (180, 114)
  const y1 = 72;
  const y2 = 156;
  const midY = 114;
  const ix1 = 180 + (midY - y1) / tanT;
  const ix2 = 180 + (midY - y2) / tanT;

  // Transversal endpoints extending smoothly beyond l and m
  const txTop = 180 + (midY - 22) / tanT;
  const txBot = 180 + (midY - 204) / tanT;

  // In SVG coords (0° right, 90° down): upward transversal ray is at -theta deg; downward ray is at 180-theta deg
  const upRayDeg = 360 - theta;
  const downRayDeg = 180 - theta;

  // Triangle mode calculations: B(66, 178), C(294, 178), A(apexX, 54)
  const bx = 66;
  const by = 178;
  const cxPt = 294;
  const cyPt = 178;
  const ay = 54;
  const angleB = Math.round((Math.atan2(by - ay, apexX - bx) * 180) / Math.PI);
  const angleC = Math.round((Math.atan2(cyPt - ay, cxPt - apexX) * 180) / Math.PI);
  const angleA = 180 - angleB - angleC;

  return (
    <SimShell
      icon={<Triangle className="h-5 w-5" />}
      titleHi="समांतर रेखाएँ, तिर्यक रेखा एवं त्रिभुज कोण योग एक्सप्लोरर"
      titleEn="Parallel Lines, Transversal & Triangle Angle Sum Explorer"
      subtitleHi="तिर्यक रेखा का कोण θ घुमाकर संगत, एकांतर व क्रमागत अंतः कोणों के नियम लाइव सत्यापित करें।"
      subtitleEn="Drag transversal angle θ (35°–145°) or slide Triangle apex A to verify angle theorems dynamically."
    >
      <div className="no-print flex flex-wrap gap-2">
        <SimPillButton active={mode === "parallel"} onClick={() => setMode("parallel")}>
          <span>{t("समांतर रेखाएँ व तिर्यक रेखा", "Parallel Lines & Transversal")}</span>
        </SimPillButton>
        <SimPillButton active={mode === "triangle"} onClick={() => setMode("triangle")}>
          <span>{t("त्रिभुज कोण योग (180°)", "Triangle Angle Sum (180°)")}</span>
        </SimPillButton>
      </div>

      <div className="rounded-paper border border-hairline bg-canvas p-2.5">
        <svg
          viewBox="0 0 360 220"
          className="w-full h-auto max-w-full block select-none"
          role="img"
          aria-label={
            mode === "parallel"
              ? t("समांतर रेखाएँ एवं तिर्यक रेखा कोण", "Parallel lines and transversal angles")
              : t("त्रिभुज कोण योग 180 डिग्री प्रमाण", "Triangle angle sum 180 degrees proof")
          }
        >
          {mode === "parallel" ? (
            <g>
              {/* Angle Arcs */}
              {focus === "corresponding" && (
                <>
                  <path d={describeArc(ix1, y1, 24, upRayDeg, 360)} fill="#3B6CE8" fillOpacity="0.32" stroke="#1E3A8A" strokeWidth="1.5" />
                  <path d={describeArc(ix2, y2, 24, upRayDeg, 360)} fill="#3B6CE8" fillOpacity="0.32" stroke="#1E3A8A" strokeWidth="1.5" />
                  <text x={ix1 + 26} y={y1 - 8} fontSize="10" fontWeight="800" fill="#1E3A8A">
                    ∠1={theta}°
                  </text>
                  <text x={ix2 + 26} y={y2 - 8} fontSize="10" fontWeight="800" fill="#1E3A8A">
                    ∠5={theta}°
                  </text>
                </>
              )}

              {focus === "alternate" && (
                <>
                  <path d={describeArc(ix1, y1, 24, downRayDeg, 180)} fill="#059669" fillOpacity="0.32" stroke="#047857" strokeWidth="1.5" />
                  <path d={describeArc(ix2, y2, 24, upRayDeg, 360)} fill="#059669" fillOpacity="0.32" stroke="#047857" strokeWidth="1.5" />
                  <text x={ix1 - 46} y={y1 + 18} fontSize="10" fontWeight="800" fill="#047857">
                    ∠3={theta}°
                  </text>
                  <text x={ix2 + 26} y={y2 - 8} fontSize="10" fontWeight="800" fill="#047857">
                    ∠5={theta}°
                  </text>
                </>
              )}

              {focus === "cointerior" && (
                <>
                  <path d={describeArc(ix1, y1, 24, 0, downRayDeg)} fill="#D97706" fillOpacity="0.34" stroke="#B45309" strokeWidth="1.5" />
                  <path d={describeArc(ix2, y2, 24, upRayDeg, 360)} fill="#3B6CE8" fillOpacity="0.32" stroke="#1E3A8A" strokeWidth="1.5" />
                  <text x={ix1 + 24} y={y1 + 20} fontSize="10" fontWeight="800" fill="#B45309">
                    ∠4={supp}°
                  </text>
                  <text x={ix2 + 26} y={y2 - 8} fontSize="10" fontWeight="800" fill="#1E3A8A">
                    ∠5={theta}°
                  </text>
                </>
              )}

              {/* Parallel Lines l and m */}
              <line x1="24" y1={y1} x2="336" y2={y1} stroke="var(--text-ink)" strokeWidth="2.2" />
              <line x1="24" y1={y2} x2="336" y2={y2} stroke="var(--text-ink)" strokeWidth="2.2" />
              <text x="330" y={y1 - 8} fontSize="11" fontWeight="800" fill="var(--text-ink)">
                l
              </text>
              <text x="330" y={y2 - 8} fontSize="11" fontWeight="800" fill="var(--text-ink)">
                m
              </text>
              {/* Parallel markers */}
              <path d={`M44,${y1 - 5} L52,${y1} L44,${y1 + 5}`} fill="none" stroke="#059669" strokeWidth="2" />
              <path d={`M44,${y2 - 5} L52,${y2} L44,${y2 + 5}`} fill="none" stroke="#059669" strokeWidth="2" />

              {/* Transversal t */}
              <line
                x1={txTop}
                y1="22"
                x2={txBot}
                y2="204"
                stroke="#D97706"
                strokeWidth="2.4"
                strokeLinecap="round"
              />
              <circle cx={ix1} cy={y1} r="3.8" fill="#1E3A8A" />
              <circle cx={ix2} cy={y2} r="3.8" fill="#1E3A8A" />
            </g>
          ) : (
            <g>
              {/* Parallel helper line through A */}
              <line
                x1="30"
                y1={ay}
                x2="330"
                y2={ay}
                stroke="#059669"
                strokeWidth="1.6"
                strokeDasharray="5 4"
              />
              <text x="36" y={ay - 8} fontSize="9.5" fontWeight="700" fill="#059669">
                D
              </text>
              <text x="318" y={ay - 8} fontSize="9.5" fontWeight="700" fill="#059669">
                E (DE ∥ BC)
              </text>

              {/* Triangle ABC */}
              <polygon
                points={`${apexX},${ay} ${bx},${by} ${cxPt},${cyPt}`}
                fill="#3B6CE8"
                fillOpacity="0.1"
                stroke="#1E3A8A"
                strokeWidth="2.4"
              />

              {/* Angle Labels */}
              <circle cx={apexX} cy={ay} r="5" fill="#D97706" />
              <text x={apexX} y={ay - 10} textAnchor="middle" fontSize="10.5" fontWeight="800" fill="#D97706">
                A ({angleA}°)
              </text>
              <text x={apexX - 38} y={ay + 15} fontSize="9.5" fontWeight="700" fill="#1E3A8A">
                ∠B={angleB}°
              </text>
              <text x={apexX + 12} y={ay + 15} fontSize="9.5" fontWeight="700" fill="#059669">
                ∠C={angleC}°
              </text>

              <text x={bx - 12} y={by + 16} fontSize="10.5" fontWeight="800" fill="#1E3A8A">
                B ({angleB}°)
              </text>
              <text x={cxPt - 18} y={cyPt + 16} fontSize="10.5" fontWeight="800" fill="#059669">
                C ({angleC}°)
              </text>
            </g>
          )}
        </svg>
      </div>

      {/* Controls */}
      <div className="no-print space-y-3">
        {mode === "parallel" ? (
          <>
            <SimSlider
              id="sim-transversal-theta"
              labelHi="तिर्यक रेखा कोण (θ)"
              labelEn="Transversal Angle (θ)"
              value={theta}
              min={35}
              max={145}
              step={1}
              displayValue={`θ = ${theta}°`}
              onChange={setTheta}
            />
            <div className="flex flex-wrap gap-2">
              <SimPillButton
                active={focus === "corresponding"}
                onClick={() => setFocus("corresponding")}
              >
                <span>{t("संगत कोण", "Corresponding")}</span>
              </SimPillButton>
              <SimPillButton
                active={focus === "alternate"}
                onClick={() => setFocus("alternate")}
              >
                <span>{t("एकांतर अंतः कोण", "Alternate Interior")}</span>
              </SimPillButton>
              <SimPillButton
                active={focus === "cointerior"}
                onClick={() => setFocus("cointerior")}
              >
                <span>{t("क्रमागत अंतः कोण (180°)", "Co-interior (180°)")}</span>
              </SimPillButton>
            </div>
          </>
        ) : (
          <SimSlider
            id="sim-tri-apex"
            labelHi="शीर्ष A की स्थिति खिसकाएँ"
            labelEn="Slide Vertex A Along Parallel Line DE"
            value={apexX}
            min={95}
            max={265}
            step={1}
            displayValue={`∠A=${angleA}°, ∠B=${angleB}°, ∠C=${angleC}°`}
            onChange={setApexX}
          />
        )}
      </div>

      {/* Formula Proof */}
      <div className="rounded-paper border border-hairline bg-surface-subtle p-3.5 text-xs sm:text-sm">
        {mode === "parallel" ? (
          focus === "corresponding" ? (
            <BiMathText
              hi={`संगत कोण बराबर होते हैं: $\\angle 1 = \\angle 5 = ${theta}^\\circ$ (और रैखिक युग्म $\\angle 1 + \\angle 2 = ${theta}^\\circ + ${supp}^\\circ = 180^\\circ$)`}
              en={`Corresponding angles are equal: $\\angle 1 = \\angle 5 = ${theta}^\\circ$ (Linear pair: $\\angle 1 + \\angle 2 = ${theta}^\\circ + ${supp}^\\circ = 180^\\circ$)`}
            />
          ) : focus === "alternate" ? (
            <BiMathText
              hi={`एकांतर अंतः कोण (Z-आकृति) बराबर होते हैं: $\\angle 3 = \\angle 5 = ${theta}^\\circ$`}
              en={`Alternate interior angles (Z-shape) are equal: $\\angle 3 = \\angle 5 = ${theta}^\\circ$`}
            />
          ) : (
            <BiMathText
              hi={`तिर्यक रेखा के एक ही ओर के अंतः कोण संपूरक होते हैं: $\\angle 4 + \\angle 5 = ${supp}^\\circ + ${theta}^\\circ = 180^\\circ$`}
              en={`Co-interior angles on the same side are supplementary: $\\angle 4 + \\angle 5 = ${supp}^\\circ + ${theta}^\\circ = 180^\\circ$`}
            />
          )
        ) : (
          <BiMathText
            hi={`रेखा $DE \\parallel BC$ से एकांतर कोण बराबर हैं $\\Rightarrow \\angle A + \\angle B + \\angle C = ${angleA}^\\circ + ${angleB}^\\circ + ${angleC}^\\circ = 180^\\circ$`}
            en={`By $DE \\parallel BC$ alternate interior angles $\\Rightarrow \\angle A + \\angle B + \\angle C = ${angleA}^\\circ + ${angleB}^\\circ + ${angleC}^\\circ = 180^\\circ$`}
          />
        )}
      </div>
    </SimShell>
  );
}

/* ============================================================================
   9. Circle Chord & Angle at Centre Theorem Explorer (bseb-9-math-ch9..ch13)
   ============================================================================ */

function CircleCentreTheoremSim() {
  const { t } = useLanguage();
  const svgRef = useRef<SVGSVGElement | null>(null);
  const draggingRef = useRef(false);

  const [centralAngle, setCentralAngle] = useState(110); // 60..160 deg
  const [pAngleDeg, setPAngleDeg] = useState(255); // SVG deg along major arc (180..360)

  const ox = 170;
  const oy = 126;
  const r = 92;

  const halfAlpha = centralAngle / 2;
  const aDeg = 90 + halfAlpha;
  const bDeg = 90 - halfAlpha;

  const minPDeg = aDeg + 20;
  const maxPDeg = 360 + bDeg - 20;
  const clampedP = Math.max(minPDeg, Math.min(maxPDeg, pAngleDeg));

  const pt = (deg: number) => {
    const rad = (deg * Math.PI) / 180;
    return { x: ox + r * Math.cos(rad), y: oy + r * Math.sin(rad) };
  };

  const pA = pt(aDeg);
  const pB = pt(bDeg);
  const pP = pt(clampedP);

  // Exact vector verification of inscribed angle ∠APB
  const vPAx = pA.x - pP.x;
  const vPAy = pA.y - pP.y;
  const vPBx = pB.x - pP.x;
  const vPBy = pB.y - pP.y;
  const cosApb =
    (vPAx * vPBx + vPAy * vPBy) /
    (Math.hypot(vPAx, vPAy) * Math.hypot(vPBx, vPBy));
  const inscribedDeg = (Math.acos(Math.max(-1, Math.min(1, cosApb))) * 180) / Math.PI;

  const updatePointerAngle = useCallback(
    (clientX: number, clientY: number) => {
      const svg = svgRef.current;
      if (!svg) return;
      const rect = svg.getBoundingClientRect();
      const sx = ((clientX - rect.left) / rect.width) * 340;
      const sy = ((clientY - rect.top) / rect.height) * 248;
      let deg = (Math.atan2(sy - oy, sx - ox) * 180) / Math.PI;
      if (deg < 0) deg += 360;
      if (deg < 90) deg += 360;
      setPAngleDeg(Math.max(minPDeg, Math.min(maxPDeg, Math.round(deg))));
    },
    [minPDeg, maxPDeg]
  );

  return (
    <SimShell
      icon={<Gauge className="h-5 w-5" />}
      titleHi="वृत्त की जीवा एवं केंद्र पर अंतरित कोण प्रमेय (∠AOB = 2∠APB)"
      titleEn="Circle Chord & Angle at Centre Theorem Explorer"
      subtitleHi="दीर्घ चाप पर बिंदु P को घुमाएँ और देखें कि केंद्र का कोण हमेशा परिधि के कोण का ठीक दोगुना रहता है।"
      subtitleEn="Drag point P around the major arc and verify ∠AOB = 2 × ∠APB stays mathematically exact."
    >
      <div className="rounded-paper border border-hairline bg-canvas p-2.5">
        <svg
          ref={svgRef}
          viewBox="0 0 340 248"
          className="w-full h-auto max-w-full block select-none touch-none"
          role="img"
          aria-label={t("वृत्त केंद्र कोण प्रमेय चित्र", "Circle central angle theorem diagram")}
          onPointerMove={(e) => {
            if (!draggingRef.current) return;
            updatePointerAngle(e.clientX, e.clientY);
          }}
          onPointerUp={() => {
            draggingRef.current = false;
          }}
          onPointerLeave={() => {
            draggingRef.current = false;
          }}
        >
          {/* Circle */}
          <circle
            cx={ox}
            cy={oy}
            r={r}
            fill="var(--bg-surface)"
            stroke="var(--border-strong)"
            strokeWidth="2.2"
          />

          {/* Central Angle Sector */}
          <path
            d={describeArc(ox, oy, 26, bDeg, aDeg)}
            fill="#D97706"
            fillOpacity="0.32"
            stroke="#D97706"
            strokeWidth="1.5"
          />

          {/* Chord AB */}
          <line
            x1={pA.x}
            y1={pA.y}
            x2={pB.x}
            y2={pB.y}
            stroke="#059669"
            strokeWidth="2.4"
          />

          {/* Radii OA, OB */}
          <line x1={ox} y1={oy} x2={pA.x} y2={pA.y} stroke="#D97706" strokeWidth="2" />
          <line x1={ox} y1={oy} x2={pB.x} y2={pB.y} stroke="#D97706" strokeWidth="2" />

          {/* Inscribed Chords PA, PB */}
          <line x1={pP.x} y1={pP.y} x2={pA.x} y2={pA.y} stroke="#1E3A8A" strokeWidth="2.2" />
          <line x1={pP.x} y1={pP.y} x2={pB.x} y2={pB.y} stroke="#1E3A8A" strokeWidth="2.2" />

          {/* Center O */}
          <circle cx={ox} cy={oy} r="4.5" fill="#D97706" />
          <text x={ox + 7} y={oy - 4} fontSize="10.5" fontWeight="800" fill="var(--text-ink)">
            O
          </text>
          <text
            x={ox}
            y={oy + 38}
            textAnchor="middle"
            fontSize="10.5"
            fontWeight="800"
            fill="#B45309"
          >
            {centralAngle}°
          </text>

          {/* Points A & B */}
          <circle cx={pA.x} cy={pA.y} r="4.5" fill="#059669" />
          <text x={pA.x - 14} y={pA.y + 13} fontSize="11" fontWeight="800" fill="#059669">
            A
          </text>
          <circle cx={pB.x} cy={pB.y} r="4.5" fill="#059669" />
          <text x={pB.x + 6} y={pB.y + 13} fontSize="11" fontWeight="800" fill="#059669">
            B
          </text>

          {/* Draggable Point P */}
          <g
            className="cursor-grab active:cursor-grabbing"
            onPointerDown={(e) => {
              draggingRef.current = true;
              (e.currentTarget as Element).setPointerCapture?.(e.pointerId);
              updatePointerAngle(e.clientX, e.clientY);
            }}
          >
            <circle cx={pP.x} cy={pP.y} r="14" fill="#3B6CE8" fillOpacity="0.18" />
            <circle cx={pP.x} cy={pP.y} r="6.5" fill="#1E3A8A" stroke="#FFFFFF" strokeWidth="2" />
            <text
              x={pP.x + (pP.x < ox ? -32 : 12)}
              y={pP.y - 8}
              fontSize="10.5"
              fontWeight="800"
              fill="#1E3A8A"
            >
              P ({inscribedDeg.toFixed(1)}°)
            </text>
          </g>
        </svg>
      </div>

      {/* Controls */}
      <div className="no-print grid grid-cols-1 sm:grid-cols-2 gap-3">
        <SimSlider
          id="sim-circle-p"
          labelHi="दीर्घ चाप पर बिंदु P घुमाएँ"
          labelEn="Move Point P on Major Arc"
          value={Math.round(clampedP)}
          min={Math.round(minPDeg)}
          max={Math.round(maxPDeg)}
          step={1}
          displayValue={`∠APB = ${inscribedDeg.toFixed(1)}°`}
          onChange={setPAngleDeg}
        />
        <SimSlider
          id="sim-circle-aob"
          labelHi="केंद्रीय कोण (∠AOB)"
          labelEn="Central Angle (∠AOB)"
          value={centralAngle}
          min={60}
          max={160}
          step={2}
          displayValue={`∠AOB = ${centralAngle}°`}
          onChange={setCentralAngle}
        />
      </div>

      {/* Exact Theorem Proof */}
      <div className="rounded-paper border border-hairline bg-surface-subtle p-3.5 space-y-1.5 text-xs sm:text-sm">
        <div className="font-bold text-indigo-ink">
          <BiMathText
            hi={`$\\angle AOB = 2 \\times \\angle APB \\Rightarrow ${centralAngle}^\\circ = 2 \\times ${inscribedDeg.toFixed(1)}^\\circ$`}
            en={`$\\angle AOB = 2 \\times \\angle APB \\Rightarrow ${centralAngle}^\\circ = 2 \\times ${inscribedDeg.toFixed(1)}^\\circ$`}
          />
        </div>
        <p className="text-ink-secondary leading-relaxed">
          {t(
            "ध्यान दें: बिंदु P को पूरे दीर्घ चाप पर कहीं भी ले जाएँ, एक ही वृत्तखंड के कोण (∠APB) सदैव बराबर रहते हैं!",
            "Notice: Wherever you drag P along the major arc, angles in the same segment (∠APB) stay strictly equal!"
          )}
        </p>
      </div>
    </SimShell>
  );
}

/* ============================================================================
   10. India Physical Divisions & River/Monsoon Explorer (bseb-9-sst-ch4..ch7)
   ============================================================================ */

type IndiaZoneId = "himalayas" | "plains" | "thar" | "deccan" | "coastal";

interface IndiaZoneInfo {
  id: IndiaZoneId;
  nameHi: string;
  nameEn: string;
  color: string;
  reliefHi: string;
  reliefEn: string;
  bsebHi: string;
  bsebEn: string;
}

const INDIA_ZONES: IndiaZoneInfo[] = [
  {
    id: "himalayas",
    nameHi: "हिमालय पर्वत श्रृंखला",
    nameEn: "The Himalayan Mountains",
    color: "#6366F1",
    reliefHi:
      "विश्व की सबसे युवा वलित पर्वत श्रृंखला (2400 km लंबी)। तीन समांतर श्रेणियाँ: हिमाद्रि (महान हिमालय), हिमाचल (मध्य) और शिवालिक (बाह्य)।",
    reliefEn:
      "Young fold mountain arc (2,400 km long) with 3 parallel ranges: Himadri (Greater), Himachal (Lesser), and Shiwaliks (Outer).",
    bsebHi: "बिहार बोर्ड मुख्य बिंदु: हिमालय भारत को मध्य एशिया की बर्फीली हवाओं से बचाता है और गंगा-ब्रह्मपुत्र को बारहमासी जल देता है।",
    bsebEn: "Bihar Board Key Point: Himalayas block freezing Central Asian winds and feed perennial rivers like Ganga & Brahmaputra.",
  },
  {
    id: "plains",
    nameHi: "उत्तरी गंगा-बिहार मैदान",
    nameEn: "Northern Ganga-Bihar Plains",
    color: "#059669",
    reliefHi:
      "सिंधु, गंगा और ब्रह्मपुत्र द्वारा लाई गई उपजाऊ जलोढ़ मिट्टी (भाबर, तराई, भांगर, खादर) से निर्मित समतल क्षेत्र — भारत का अन्न भंडार।",
    reliefEn:
      "Fertile alluvial plains built by Indus, Ganga, and Brahmaputra (Bhabar, Terai, Bhangar, Khadar) — India's granary.",
    bsebHi: "बिहार बोर्ड मुख्य बिंदु: बिहार का अधिकांश भाग मध्य गंगा मैदान में है; नई जलोढ़ मिट्टी 'खादर' अत्यंत उपजाऊ होती है।",
    bsebEn: "Bihar Board Key Point: Bihar lies in the fertile Middle Ganga Plain; newer alluvial soil 'Khadar' is renewed by annual floods.",
  },
  {
    id: "thar",
    nameHi: "थार मरुस्थल (भारतीय मरुस्थल)",
    nameEn: "The Indian (Thar) Desert",
    color: "#D97706",
    reliefHi:
      "अरावली पहाड़ियों के पश्चिमी किनारे पर बालू के टिब्बों (बरकान) से ढका शुष्क क्षेत्र। वार्षिक वर्षा 150 mm से कम; लूनी एकमात्र बड़ी नदी।",
    reliefEn:
      "Arid sandy plain west of the Aravalli Hills with crescent-shaped Barchan dunes, < 150 mm annual rainfall, and Luni as its main river.",
    bsebHi: "बिहार बोर्ड मुख्य बिंदु: अरावली के समांतर बहने के कारण अरब सागर की मानसून शाखा यहाँ कम वर्षा करती है।",
    bsebEn: "Bihar Board Key Point: Aravalli range runs parallel to Arabian Sea monsoon winds, causing low rainfall in Thar.",
  },
  {
    id: "deccan",
    nameHi: "दक्कन प्रायद्वीपीय पठार",
    nameEn: "The Peninsular Deccan Plateau",
    color: "#B45309",
    reliefHi:
      "गोंडवाना भूमि का प्राचीनतम कठोर भूभाग, आग्नेय व रूपांतरित शैलों से निर्मित। काली मिट्टी (रेगुर) कपास की खेती के लिए प्रसिद्ध है।",
    reliefEn:
      "Oldest stable landmass from Gondwanaland made of igneous & metamorphic rocks. Famous for Black (Regur) cotton soil and rich minerals.",
    bsebHi: "बिहार बोर्ड मुख्य बिंदु: गोदावरी को 'दक्षिण गंगा' कहा जाता है; छोटानागपुर पठार खनिज संपदा से समृद्ध है।",
    bsebEn: "Bihar Board Key Point: Godavari is called 'Dakshin Ganga'; Chotanagpur Plateau is India's mineral heartland.",
  },
  {
    id: "coastal",
    nameHi: "तटीय मैदान एवं द्वीप समूह",
    nameEn: "Coastal Plains & Islands",
    color: "#0284C7",
    reliefHi:
      "पश्चिमी तट (कोंकण, कन्नड़, मालाबार) संकरा है जबकि पूर्वी तट (उत्तरी सरकार, कोरोमंडल) चौड़ा है जहाँ महानदी, गोदावरी, कृष्णा, कावेरी डेल्टा बनाती हैं।",
    reliefEn:
      "Narrow Western Coast (Konkan, Malabar) & wider Eastern Coast (Coromandel) with fertile deltas + Lakshadweep & Andaman-Nicobar islands.",
    bsebHi: "बिहार बोर्ड मुख्य बिंदु: चिल्का झील (ओडिशा) भारत की सबसे बड़ी खारे पानी की झील है; लक्षद्वीप प्रवाल (Coral) द्वीप है।",
    bsebEn: "Bihar Board Key Point: Chilika Lake (Odisha) is India's largest saltwater lake; Lakshadweep consists of coral islands.",
  },
];

function IndiaGeographySim() {
  const { t } = useLanguage();
  const reducedMotion = usePrefersReducedMotion();
  const [selectedId, setSelectedId] = useState<IndiaZoneId>("plains");
  const [showMonsoon, setShowMonsoon] = useState(true);
  const phase = useAnimationPhase(true, reducedMotion);

  const selected = INDIA_ZONES.find((z) => z.id === selectedId) ?? INDIA_ZONES[1];
  const dashOffset = reducedMotion ? 0 : -(phase * 28);

  return (
    <SimShell
      icon={<Mountain className="h-5 w-5" />}
      titleHi="भारत के भौतिक विभाजन, नदियाँ एवं मानसून एक्सप्लोरर"
      titleEn="India Physical Divisions & River/Monsoon Explorer"
      subtitleHi="भारत के किसी भी भौतिक प्रदेश पर टैप करें और नदियों व दक्षिण-पश्चिम मानसून के प्रवाह को देखें।"
      subtitleEn="Tap any of India's 5 physiographic zones and toggle live SW Monsoon & river flow animation."
    >
      <div className="grid grid-cols-1 md:grid-cols-12 gap-4 items-center">
        <div className="md:col-span-6 rounded-paper border border-hairline bg-canvas p-2.5">
          <svg
            viewBox="0 0 320 300"
            className="w-full h-auto max-w-full block select-none"
            role="img"
            aria-label={t("भारत के 5 भौतिक प्रदेशों का मानचित्र", "Schematic Map of India's 5 Physical Divisions")}
          >
            {/* Ocean Background Labels */}
            <text x="28" y="242" fontSize="8.5" fontWeight="600" fill="var(--text-muted)">
              {t("अरब सागर", "Arabian Sea")}
            </text>
            <text x="228" y="238" fontSize="8.5" fontWeight="600" fill="var(--text-muted)">
              {t("बंगाल की खाड़ी", "Bay of Bengal")}
            </text>

            {/* 1. Himalayas Arc */}
            <path
              d="M110,22 L152,18 L182,48 L224,78 L278,76 L296,94 L268,104 L216,96 L168,72 L124,62 L94,46 Z"
              fill="#6366F1"
              fillOpacity={selectedId === "himalayas" ? 0.58 : 0.28}
              stroke="#4F46E5"
              strokeWidth={selectedId === "himalayas" ? 2.8 : 1.5}
              className="cursor-pointer transition-all"
              onClick={() => setSelectedId("himalayas")}
            />

            {/* 3. Thar Desert */}
            <path
              d="M62,96 L112,84 L118,136 L76,144 L54,122 Z"
              fill="#F59E0B"
              fillOpacity={selectedId === "thar" ? 0.58 : 0.28}
              stroke="#D97706"
              strokeWidth={selectedId === "thar" ? 2.8 : 1.5}
              className="cursor-pointer transition-all"
              onClick={() => setSelectedId("thar")}
            />

            {/* 2. Northern Ganga-Bihar Plains */}
            <path
              d="M112,64 L166,74 L218,98 L272,104 L262,126 L218,136 L120,136 L112,84 Z"
              fill="#10B981"
              fillOpacity={selectedId === "plains" ? 0.56 : 0.28}
              stroke="#059669"
              strokeWidth={selectedId === "plains" ? 2.8 : 1.5}
              className="cursor-pointer transition-all"
              onClick={() => setSelectedId("plains")}
            />

            {/* 4. Deccan Peninsular Plateau */}
            <path
              d="M84,144 L218,138 L206,184 L158,266 L142,266 L96,192 Z"
              fill="#D97706"
              fillOpacity={selectedId === "deccan" ? 0.48 : 0.22}
              stroke="#B45309"
              strokeWidth={selectedId === "deccan" ? 2.8 : 1.5}
              className="cursor-pointer transition-all"
              onClick={() => setSelectedId("deccan")}
            />

            {/* 5. Coastal Plains (West & East strips) + Islands */}
            <g
              className="cursor-pointer"
              onClick={() => setSelectedId("coastal")}
            >
              <path
                d="M72,146 L86,146 L98,194 L144,268 L138,278 L86,198 Z"
                fill="#0284C7"
                fillOpacity={selectedId === "coastal" ? 0.65 : 0.34}
                stroke="#0369A1"
                strokeWidth={selectedId === "coastal" ? 2.4 : 1.3}
              />
              <path
                d="M218,138 L230,144 L214,192 L162,276 L154,268 L204,186 Z"
                fill="#0284C7"
                fillOpacity={selectedId === "coastal" ? 0.65 : 0.34}
                stroke="#0369A1"
                strokeWidth={selectedId === "coastal" ? 2.4 : 1.3}
              />
              {/* Lakshadweep & Andaman-Nicobar */}
              <circle cx="88" cy="256" r="4.5" fill="#0284C7" />
              <circle cx="96" cy="264" r="3.2" fill="#0284C7" />
              <circle cx="256" cy="254" r="4.5" fill="#0284C7" />
              <circle cx="262" cy="268" r="4" fill="#0284C7" />
            </g>

            {/* Animated River Flow Dashes (Ganga & Godavari) */}
            <path
              d="M142,74 Q178,108 216,118 T242,138"
              fill="none"
              stroke="#2563EB"
              strokeWidth="2.4"
              strokeDasharray="6 4"
              strokeDashoffset={dashOffset}
              strokeLinecap="round"
            />
            <path
              d="M114,186 Q158,188 204,196"
              fill="none"
              stroke="#2563EB"
              strokeWidth="2"
              strokeDasharray="5 4"
              strokeDashoffset={dashOffset}
              strokeLinecap="round"
            />

            {/* Bihar Marker */}
            <circle cx="206" cy="116" r="4.2" fill="#DC2626" stroke="#FFFFFF" strokeWidth="1.4" />
            <text x="206" y="108" textAnchor="middle" fontSize="8" fontWeight="800" fill="var(--text-ink)">
              {t("बिहार", "Bihar")}
            </text>

            {/* Animated SW Monsoon Flow Arrows */}
            {showMonsoon && (
              <g
                fill="none"
                stroke="#0EA5E9"
                strokeWidth="2"
                strokeDasharray="7 5"
                strokeDashoffset={dashOffset * 1.2}
                strokeLinecap="round"
              >
                <path d="M36,216 Q68,196 102,174" />
                <path d="M46,258 Q88,236 122,208" />
                <path d="M238,224 Q248,176 232,126" />
              </g>
            )}

            {/* Region Short Labels */}
            <text x="150" y="50" textAnchor="middle" fontSize="8.5" fontWeight="800" fill="var(--text-ink)">
              {t("हिमालय", "Himalayas")}
            </text>
            <text x="86" y="118" textAnchor="middle" fontSize="8" fontWeight="800" fill="var(--text-ink)">
              {t("थार", "Thar")}
            </text>
            <text x="156" y="115" textAnchor="middle" fontSize="8.5" fontWeight="800" fill="var(--text-ink)">
              {t("गंगा मैदान", "Ganga Plains")}
            </text>
            <text x="148" y="182" textAnchor="middle" fontSize="8.5" fontWeight="800" fill="var(--text-ink)">
              {t("दक्कन पठार", "Deccan")}
            </text>
          </svg>
        </div>

        {/* Zone Fact Card */}
        <div className="md:col-span-6 space-y-3 min-w-0">
          <div className="rounded-paper border border-hairline bg-surface-subtle p-4 space-y-2.5">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <h3 className="text-sm sm:text-base font-bold text-ink flex items-center gap-1.5">
                <MapPin className="h-4 w-4 shrink-0" style={{ color: selected.color }} />
                <BiText hi={selected.nameHi} en={selected.nameEn} />
              </h3>
              <SimPillButton
                active={showMonsoon}
                onClick={() => setShowMonsoon((s) => !s)}
                className="no-print"
              >
                <Wind className="h-3.5 w-3.5" />
                <span>{t("मानसून प्रवाह", "Monsoon Flow")}</span>
              </SimPillButton>
            </div>
            <p className="text-xs sm:text-sm text-ink leading-relaxed">
              <BiText hi={selected.reliefHi} en={selected.reliefEn} />
            </p>
          </div>

          <div className="rounded-paper border border-amber-warm/30 bg-surface-warm p-3 text-xs sm:text-sm text-ink leading-relaxed">
            <BiText hi={selected.bsebHi} en={selected.bsebEn} />
          </div>
        </div>
      </div>

      {/* 5 Zone Buttons */}
      <div className="no-print flex flex-wrap gap-2">
        {INDIA_ZONES.map((z) => (
          <SimPillButton
            key={z.id}
            active={selectedId === z.id}
            onClick={() => setSelectedId(z.id)}
          >
            <span className="h-2.5 w-2.5 rounded-full shrink-0" style={{ backgroundColor: z.color }} />
            <span>{t(z.nameHi, z.nameEn)}</span>
          </SimPillButton>
        ))}
      </div>
    </SimShell>
  );
}

/* ============================================================================
   11. Three Organs of Indian Democracy Visualizer (bseb-9-sst-ch8..ch10)
   ============================================================================ */

type OrganId = "legislature" | "executive" | "judiciary";

interface OrganDetail {
  id: OrganId;
  nameHi: string;
  nameEn: string;
  subHi: string;
  subEn: string;
  color: string;
  powersHi: string;
  powersEn: string;
  check1Hi: string;
  check1En: string;
  check2Hi: string;
  check2En: string;
}

const DEMOCRACY_ORGANS: Record<OrganId, OrganDetail> = {
  legislature: {
    id: "legislature",
    nameHi: "विधायिका (संसद)",
    nameEn: "Legislature (Parliament)",
    subHi: "लोकसभा + राज्यसभा + राष्ट्रपति",
    subEn: "Lok Sabha + Rajya Sabha + President",
    color: "#1E3A8A",
    powersHi:
      "देश के लिए कानून बनाना, वार्षिक बजट पारित करना और संविधान में संशोधन करने की सर्वोच्च शक्ति संसद के पास होती है।",
    powersEn:
      "Supreme law-making body: drafts & passes laws, approves the Union Budget, and amends the Constitution.",
    check1Hi: "कार्यपालिका पर नियंत्रण: प्रश्नकाल, बहस और लोकसभा में अविश्वास प्रस्ताव (No-Confidence Motion) द्वारा।",
    check1En: "Check on Executive: Question Hour, debates, and No-Confidence Motion in Lok Sabha.",
    check2Hi: "न्यायपालिका से संतुलन: संसद न्यायाधीशों के विरुद्ध महाभियोग (Impeachment) प्रक्रिया चला सकती है।",
    check2En: "Check on Judiciary: Parliament can initiate impeachment of judges for proved misbehaviour.",
  },
  executive: {
    id: "executive",
    nameHi: "कार्यपालिका (Executive)",
    nameEn: "Executive",
    subHi: "प्रधानमंत्री + मंत्रिपरिषद + प्रशासन",
    subEn: "PM + Council of Ministers + Civil Services",
    color: "#059669",
    powersHi:
      "संसद द्वारा बनाए गए कानूनों और सरकारी नीतियों को देश भर में लागू करना तथा दैनिक शासन चलाना कार्यपालिका का मुख्य कार्य है।",
    powersEn:
      "Implements laws passed by Parliament, formulates national policies, and runs day-to-day administration.",
    check1Hi: "विधायिका के साथ समन्वय: मंत्रिपरिषद प्रमुख विधेयक व धन विधेयक (Money Bill) संसद में प्रस्तुत करती है।",
    check1En: "Relation with Legislature: Council of Ministers introduces major Bills and the Budget in Parliament.",
    check2Hi: "न्यायपालिका नियुक्ति: राष्ट्रपति (कार्यपालिका प्रमुख) कॉलेजियम की सलाह पर न्यायाधीशों की नियुक्ति करते हैं।",
    check2En: "Relation with Judiciary: President appoints Supreme Court & High Court judges via constitutional process.",
  },
  judiciary: {
    id: "judiciary",
    nameHi: "न्यायपालिका (Judiciary)",
    nameEn: "Judiciary",
    subHi: "सर्वोच्च न्यायालय + उच्च न्यायालय (पटना HC)",
    subEn: "Supreme Court + High Courts + District Courts",
    color: "#D97706",
    powersHi:
      "एक स्वतंत्र एवं एकीकृत न्यायपालिका जो संविधान की व्याख्या करती है, विवादों का निपटारा करती है और नागरिकों के मौलिक अधिकारों की रक्षा करती है।",
    powersEn:
      "Independent & integrated court system interpreting the Constitution, resolving disputes, and guarding Fundamental Rights.",
    check1Hi: "विधायिका पर नियंत्रण (न्यायिक समीक्षा): संविधान-विरोधी कानून को असंवैधानिक घोषित कर रद्द कर सकती है।",
    check1En: "Check on Legislature (Judicial Review): Can strike down any law that violates the Basic Structure.",
    check2Hi: "कार्यपालिका पर नियंत्रण: सरकारी आदेशों की वैधता जाँचना और मौलिक अधिकारों हेतु रिट (Writs) जारी करना।",
    check2En: "Check on Executive: Reviews executive actions and issues Writs to protect citizens' Fundamental Rights.",
  },
};

function IndianDemocracySim() {
  const { t } = useLanguage();
  const reducedMotion = usePrefersReducedMotion();
  const [active, setActive] = useState<OrganId>("legislature");
  const phase = useAnimationPhase(true, reducedMotion);

  const dashOffset = reducedMotion ? 0 : -(phase * 26);
  const organ = DEMOCRACY_ORGANS[active];

  return (
    <SimShell
      icon={<Scale className="h-5 w-5" />}
      titleHi="भारतीय लोकतंत्र के तीन अंग — शक्ति संतुलन (Checks & Balances)"
      titleEn="Three Organs of Indian Democracy — Checks & Balances"
      subtitleHi="संसद, कार्यपालिका या न्यायपालिका पर टैप करें और उनके बीच संवैधानिक नियंत्रण की धारा देखें।"
      subtitleEn="Tap Legislature, Executive, or Judiciary to animate constitutional checks-and-balances."
    >
      <div className="grid grid-cols-1 md:grid-cols-12 gap-4 items-center">
        <div className="md:col-span-6 rounded-paper border border-hairline bg-canvas p-2.5">
          <svg
            viewBox="0 0 360 240"
            className="w-full h-auto max-w-full block select-none"
            role="img"
            aria-label={t("भारतीय लोकतंत्र के तीन अंग आरेख", "Three Organs of Indian Democracy Diagram")}
          >
            {/* Animated Checks & Balances Arrows */}
            <path
              d="M142,66 Q94,104 82,152"
              fill="none"
              stroke={active === "legislature" || active === "executive" ? "#1E3A8A" : "var(--border-strong)"}
              strokeWidth={active === "legislature" || active === "executive" ? 2.6 : 1.5}
              strokeDasharray="6 4"
              strokeDashoffset={dashOffset}
            />
            <path
              d="M218,66 Q266,104 278,152"
              fill="none"
              stroke={active === "legislature" || active === "judiciary" ? "#D97706" : "var(--border-strong)"}
              strokeWidth={active === "legislature" || active === "judiciary" ? 2.6 : 1.5}
              strokeDasharray="6 4"
              strokeDashoffset={dashOffset}
            />
            <path
              d="M138,194 Q180,214 222,194"
              fill="none"
              stroke={active === "executive" || active === "judiciary" ? "#059669" : "var(--border-strong)"}
              strokeWidth={active === "executive" || active === "judiciary" ? 2.6 : 1.5}
              strokeDasharray="6 4"
              strokeDashoffset={dashOffset}
            />

            {/* Center Constitution Badge */}
            <circle
              cx="180"
              cy="132"
              r="30"
              fill="var(--bg-surface)"
              stroke="var(--border-strong)"
              strokeWidth="1.6"
            />
            <text x="180" y="129" textAnchor="middle" fontSize="8.5" fontWeight="800" fill="var(--text-ink)">
              {t("संविधान", "Constitution")}
            </text>
            <text x="180" y="141" textAnchor="middle" fontSize="7.5" fontWeight="600" fill="var(--text-muted)">
              {t("सर्वोच्च", "Supreme")}
            </text>

            {/* Top Node: Legislature */}
            <g className="cursor-pointer" onClick={() => setActive("legislature")}>
              <rect
                x="104"
                y="16"
                width="152"
                height="48"
                rx="10"
                fill={active === "legislature" ? "#1E3A8A" : "var(--bg-surface)"}
                stroke="#1E3A8A"
                strokeWidth={active === "legislature" ? 2.6 : 1.6}
              />
              <text
                x="180"
                y="37"
                textAnchor="middle"
                fontSize="11"
                fontWeight="800"
                fill={active === "legislature" ? "#FFFFFF" : "var(--text-ink)"}
              >
                {t("विधायिका (संसद)", "Legislature")}
              </text>
              <text
                x="180"
                y="52"
                textAnchor="middle"
                fontSize="8.5"
                fill={active === "legislature" ? "#DBEAFE" : "var(--text-secondary)"}
              >
                {t("कानून निर्माण", "Makes Laws")}
              </text>
            </g>

            {/* Bottom-Left Node: Executive */}
            <g className="cursor-pointer" onClick={() => setActive("executive")}>
              <rect
                x="14"
                y="158"
                width="132"
                height="50"
                rx="10"
                fill={active === "executive" ? "#059669" : "var(--bg-surface)"}
                stroke="#059669"
                strokeWidth={active === "executive" ? 2.6 : 1.6}
              />
              <text
                x="80"
                y="180"
                textAnchor="middle"
                fontSize="11"
                fontWeight="800"
                fill={active === "executive" ? "#FFFFFF" : "var(--text-ink)"}
              >
                {t("कार्यपालिका", "Executive")}
              </text>
              <text
                x="80"
                y="195"
                textAnchor="middle"
                fontSize="8.5"
                fill={active === "executive" ? "#D1FAE5" : "var(--text-secondary)"}
              >
                {t("कानून लागू करना", "Implements Laws")}
              </text>
            </g>

            {/* Bottom-Right Node: Judiciary */}
            <g className="cursor-pointer" onClick={() => setActive("judiciary")}>
              <rect
                x="214"
                y="158"
                width="132"
                height="50"
                rx="10"
                fill={active === "judiciary" ? "#D97706" : "var(--bg-surface)"}
                stroke="#D97706"
                strokeWidth={active === "judiciary" ? 2.6 : 1.6}
              />
              <text
                x="280"
                y="180"
                textAnchor="middle"
                fontSize="11"
                fontWeight="800"
                fill={active === "judiciary" ? "#FFFFFF" : "var(--text-ink)"}
              >
                {t("न्यायपालिका", "Judiciary")}
              </text>
              <text
                x="280"
                y="195"
                textAnchor="middle"
                fontSize="8.5"
                fill={active === "judiciary" ? "#FEF3C7" : "var(--text-secondary)"}
              >
                {t("संविधान की रक्षा", "Guards Rights")}
              </text>
            </g>
          </svg>
        </div>

        {/* Constitutional Detail Card */}
        <div className="md:col-span-6 space-y-3 min-w-0">
          <div className="rounded-paper border border-hairline bg-surface-subtle p-4 space-y-2">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <h3 className="text-sm sm:text-base font-bold text-ink flex items-center gap-1.5">
                <Landmark className="h-4 w-4 shrink-0" style={{ color: organ.color }} />
                <BiText hi={organ.nameHi} en={organ.nameEn} />
              </h3>
              <Badge variant={active === "legislature" ? "indigo" : active === "executive" ? "emerald" : "amber"}>
                {t(organ.subHi, organ.subEn)}
              </Badge>
            </div>
            <p className="text-xs sm:text-sm text-ink leading-relaxed">
              <BiText hi={organ.powersHi} en={organ.powersEn} />
            </p>
          </div>

          <div className="rounded-paper border border-amber-warm/30 bg-surface-warm p-3 space-y-1.5 text-xs sm:text-sm text-ink">
            <div className="text-[11px] font-bold uppercase tracking-wider text-amber-ink">
              {t("शक्ति संतुलन (Checks & Balances)", "Checks & Balances")}
            </div>
            <p className="leading-relaxed">
              <BiText hi={organ.check1Hi} en={organ.check1En} />
            </p>
            <p className="leading-relaxed">
              <BiText hi={organ.check2Hi} en={organ.check2En} />
            </p>
          </div>
        </div>
      </div>

      {/* Organ Buttons */}
      <div className="no-print flex flex-wrap gap-2">
        {(["legislature", "executive", "judiciary"] as const).map((id) => (
          <SimPillButton key={id} active={active === id} onClick={() => setActive(id)}>
            <span>{t(DEMOCRACY_ORGANS[id].nameHi, DEMOCRACY_ORGANS[id].nameEn)}</span>
          </SimPillButton>
        ))}
      </div>
    </SimShell>
  );
}

/* ============================================================================
   12A. World History 1789-1945 Cause-Effect Stepper (bseb-9-sst-ch1..ch3)
   ============================================================================ */

interface HistoryMilestone {
  year: string;
  titleHi: string;
  titleEn: string;
  causeHi: string;
  causeEn: string;
  effectHi: string;
  effectEn: string;
}

const HISTORY_MILESTONES: HistoryMilestone[] = [
  {
    year: "1789",
    titleHi: "फ्रांसीसी क्रांति (बास्तील पतन)",
    titleEn: "French Revolution (Storming of Bastille)",
    causeHi: "तीन एस्टेट्स की असमान कर प्रणाली, राजकोष का खाली होना और रोटी के दामों में भारी वृद्धि।",
    causeEn: "Unfair taxation on the Third Estate, empty treasury, and severe subsistence crisis.",
    effectHi: "स्वतंत्रता, समानता व बंधुत्व (Liberty, Equality, Fraternity) का उद्घोष जिसने आधुनिक लोकतंत्र व भारतीय संविधान को प्रेरित किया।",
    effectEn: "Proclaimed Liberty, Equality & Fraternity — inspiring modern democracies and India's Constitution.",
  },
  {
    year: "1848",
    titleHi: "औद्योगिक व समाजवादी विचारों का उभार",
    titleEn: "Industrialization & Socialist Ideas",
    causeHi: "यूरोप में कारखानों के विस्तार से मज़दूरों के लंबे काम के घंटे, कम वेतन और शहरी असमानता बढ़ी।",
    causeEn: "Rapid factory growth caused long working hours, low wages, and stark class inequality in Europe.",
    effectHi: "कार्ल मार्क्स व समाजवादियों ने श्रमिक अधिकारों और संपत्ति के सामाजिक स्वामित्व का सिद्धांत दिया।",
    effectEn: "Thinkers like Karl Marx championed workers' rights and cooperative/social ownership of production.",
  },
  {
    year: "1917",
    titleHi: "रूसी क्रांति (बोल्शेविक क्रांति)",
    titleEn: "Russian Revolution (Oct 1917)",
    causeHi: "प्रथम विश्व युद्ध से तबाही, ज़ार निकोलस II का निरंकुश शासन और किसानों-मज़दूरों की भुखमरी।",
    causeEn: "World War I devastation, Tsar Nicholas II's autocracy, and acute food shortages for workers & peasants.",
    effectHi: "लेनिन की 'अप्रैल थीसिस' (शांति, भूमि, रोटी) लागू हुई; विश्व का पहला समाजवादी राज्य (USSR) बना।",
    effectEn: "Lenin's April Theses (Peace, Land, Bread) led to the world's first socialist state (USSR).",
  },
  {
    year: "1933",
    titleHi: "वर्साय की संधि और नाज़ीवाद का उदय",
    titleEn: "Treaty of Versailles & Rise of Nazism",
    causeHi: "1919 की कठोर वर्साय संधि का अपमान और 1929 की महामंदी से जर्मनी में बेरोज़गारी चरम पर पहुँची।",
    causeEn: "Harsh 1919 Versailles Treaty penalties combined with the 1929 Great Depression wrecked Germany's economy.",
    effectHi: "हिटलर ने वाइमर गणराज्य को समाप्त कर तानाशाही व नस्लीय अत्याचार शुरू किया — द्वितीय विश्व युद्ध की नींव पड़ी।",
    effectEn: "Hitler dismantled Weimar democracy, unleashed racial terror, and triggered aggressive expansionism.",
  },
  {
    year: "1945",
    titleHi: "द्वितीय विश्व युद्ध का अंत व संयुक्त राष्ट्र (UN)",
    titleEn: "End of WWII & Birth of United Nations",
    causeHi: "1939 में पोलैंड पर आक्रमण से शुरू हुए विश्व युद्ध में करोड़ों जानें गईं और फ़ासीवादी शक्तियाँ पराजित हुईं।",
    causeEn: "Global war triggered in 1939 ended with the defeat of Axis powers after immense human loss.",
    effectHi: "विश्व शांति हेतु 1945 में संयुक्त राष्ट्र (UN) बना और एशिया-अफ्रीका (भारत 1947 सहित) में उपनिवेशवाद का अंत तेज़ हुआ।",
    effectEn: "United Nations was founded in 1945 for peace, accelerating decolonization across Asia & Africa (including India 1947).",
  },
];

function HistoryStepperSim() {
  const { t } = useLanguage();
  const reducedMotion = usePrefersReducedMotion();
  const [idx, setIdx] = useState(0);
  const [autoPlay, setAutoPlay] = useState(false);

  useEffect(() => {
    if (!autoPlay || reducedMotion) return;
    const timer = window.setInterval(() => {
      setIdx((prev) => (prev + 1) % HISTORY_MILESTONES.length);
    }, 3200);
    return () => window.clearInterval(timer);
  }, [autoPlay, reducedMotion]);

  const item = HISTORY_MILESTONES[idx];
  const progressPct = (idx / (HISTORY_MILESTONES.length - 1)) * 100;

  return (
    <SimShell
      icon={<History className="h-5 w-5" />}
      titleHi="विश्व इतिहास (1789–1945) — कारण व प्रभाव टाइमलाइन स्टेपर"
      titleEn="World History (1789–1945) Cause-Effect Stepper"
      subtitleHi="प्रत्येक ऐतिहासिक मोड़ पर टैप करें और देखें कैसे एक घटना ने अगली क्रांति व विश्व व्यवस्था को जन्म दिया।"
      subtitleEn="Step through 1789–1945 milestones to trace how each crisis caused the next historic transformation."
    >
      <div className="rounded-paper border border-hairline bg-canvas p-2.5">
        <svg
          viewBox="0 0 360 116"
          className="w-full h-auto max-w-full block select-none"
          role="img"
          aria-label={t("1789 से 1945 विश्व इतिहास टाइमलाइन", "1789 to 1945 World History Timeline")}
        >
          {/* Base Timeline Track */}
          <line x1="36" y1="54" x2="324" y2="54" stroke="var(--border-strong)" strokeWidth="4" strokeLinecap="round" />
          {/* Active Progress Fill */}
          <line
            x1="36"
            y1="54"
            x2={36 + (288 * progressPct) / 100}
            y2="54"
            stroke="#1E3A8A"
            strokeWidth="4.5"
            strokeLinecap="round"
          />

          {HISTORY_MILESTONES.map((m, i) => {
            const nx = 36 + i * 72;
            const isActive = i === idx;
            const isPast = i < idx;
            return (
              <g key={m.year} className="cursor-pointer" onClick={() => setIdx(i)}>
                {isActive && (
                  <circle cx={nx} cy="54" r="16" fill="#3B6CE8" fillOpacity="0.2" />
                )}
                <circle
                  cx={nx}
                  cy="54"
                  r={isActive ? 10 : 7.5}
                  fill={isActive ? "#D97706" : isPast ? "#1E3A8A" : "var(--bg-surface)"}
                  stroke={isActive ? "#B45309" : "#1E3A8A"}
                  strokeWidth="2.2"
                />
                <text
                  x={nx}
                  y="30"
                  textAnchor="middle"
                  fontSize={isActive ? "11.5" : "10"}
                  fontWeight="800"
                  fill={isActive ? "#B45309" : "var(--text-ink)"}
                >
                  {m.year}
                </text>
                <text
                  x={nx}
                  y="86"
                  textAnchor="middle"
                  fontSize="8.5"
                  fontWeight="600"
                  fill="var(--text-secondary)"
                >
                  {i + 1} / 5
                </text>
              </g>
            );
          })}
        </svg>
      </div>

      {/* Controls */}
      <div className="no-print flex flex-wrap items-center gap-2">
        <SimPillButton active={autoPlay} onClick={() => setAutoPlay((a) => !a)}>
          {autoPlay ? <Pause className="h-4 w-4" /> : <Play className="h-4 w-4" />}
          <span>{autoPlay ? t("रोकें", "Pause") : t("ऑटो-प्ले", "Auto-Play")}</span>
        </SimPillButton>
        {HISTORY_MILESTONES.map((m, i) => (
          <SimPillButton key={m.year} active={idx === i} onClick={() => setIdx(i)}>
            <span>{m.year}</span>
          </SimPillButton>
        ))}
      </div>

      {/* Cause -> Effect Card */}
      <div className="rounded-paper border border-hairline bg-surface-subtle p-4 space-y-3">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <h3 className="text-sm sm:text-base font-bold text-ink">
            <BiText hi={`${item.year}: ${item.titleHi}`} en={`${item.year}: ${item.titleEn}`} />
          </h3>
          <Badge variant="indigo">{t(`चरण ${idx + 1} / 5`, `Milestone ${idx + 1} / 5`)}</Badge>
        </div>
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 text-xs sm:text-sm">
          <div className="rounded-lg bg-surface border border-hairline p-3 space-y-1">
            <div className="text-[11px] font-bold uppercase text-amber-ink">
              {t("मुख्य कारण (Cause)", "Root Cause")}
            </div>
            <p className="text-ink leading-relaxed">
              <BiText hi={item.causeHi} en={item.causeEn} />
            </p>
          </div>
          <div className="rounded-lg bg-surface border border-hairline p-3 space-y-1">
            <div className="text-[11px] font-bold uppercase text-emerald-ink">
              {t("ऐतिहासिक प्रभाव (Effect)", "Historic Impact")}
            </div>
            <p className="text-ink leading-relaxed">
              <BiText hi={item.effectHi} en={item.effectEn} />
            </p>
          </div>
        </div>
      </div>
    </SimShell>
  );
}

/* ============================================================================
   12B. Village Economy & Disaster Preparedness Interactive Flow (bseb-9-sst-ch11..ch14)
   ============================================================================ */

interface FlowNode {
  id: string;
  labelHi: string;
  labelEn: string;
  color: string;
  detailHi: string;
  detailEn: string;
  biharHi: string;
  biharEn: string;
}

const ECONOMY_NODES: FlowNode[] = [
  {
    id: "land",
    labelHi: "भूमि (Land)",
    labelEn: "Land",
    color: "#059669",
    detailHi: "उत्पादन का प्रथम व स्थिर प्राकृतिक साधन (खेत, जल, खनिज)। बहुविध फसल प्रणाली (Multiple Cropping) से एक ही भूमि पर उपज बढ़ाई जाती है।",
    detailEn: "Fixed primary natural resource (soil, water, minerals). Multiple cropping & modern irrigation raise yield on the same land.",
    biharHi: "बिहार संदर्भ: गंगा के मैदान में खरीफ (धान), रबी (गेहूँ) व जायद (मक्का/सब्जी) से वर्ष में 3 फसलें उगाई जाती हैं।",
    biharEn: "Bihar Context: Fertile Ganga plains support Kharif (paddy), Rabi (wheat), and Zaid (maize/vegetables) crops.",
  },
  {
    id: "labour",
    labelHi: "श्रम (Labour)",
    labelEn: "Labour",
    color: "#1E3A8A",
    detailHi: "उत्पादन में शारीरिक व मानसिक कार्य करने वाले श्रमिक। छोटे किसान स्वयं व परिवार के साथ खेती करते हैं जबकि बड़े किसान खेतिहर मज़दूर लगाते हैं।",
    detailEn: "Human physical and mental effort required for farming, dairy, transport, and village enterprises.",
    biharHi: "बिहार संदर्भ: प्रच्छन्न बेरोज़गारी (Disguised Unemployment) घटाने के लिए गैर-कृषि कार्य (डेयरी, दुकान, हस्तशिल्प) ज़रूरी हैं।",
    biharEn: "Bihar Context: Expanding non-farm work (dairy, transport, small shops) reduces disguised unemployment in villages.",
  },
  {
    id: "capital",
    labelHi: "भौतिक पूँजी (Physical Capital)",
    labelEn: "Physical Capital",
    color: "#D97706",
    detailHi: "दो प्रकार: (1) स्थायी पूँजी — औज़ार, ट्रैक्टर, नलकूप जो वर्षों चलें; (2) कार्यशील पूँजी — बीज, खाद और नकद राशि जो उत्पादन में तुरंत उपयोग होती है।",
    detailEn: "Two types: Fixed Capital (tools, tractors, tube wells) and Working Capital (seeds, fertilizers, cash in hand).",
    biharHi: "बिहार संदर्भ: KCC (किसान क्रेडिट कार्ड) और स्वयं सहायता समूह (जीविका/SHG) किसानों को सस्ते ब्याज पर पूँजी उपलब्ध कराते हैं।",
    biharEn: "Bihar Context: Kisan Credit Cards and Jeevika SHGs help small farmers avoid high-interest moneylenders.",
  },
  {
    id: "human",
    labelHi: "मानव पूँजी (Human Capital)",
    labelEn: "Human Capital",
    color: "#7C3AED",
    detailHi: "शिक्षा, स्वास्थ्य और कौशल प्रशिक्षण में निवेश से जनसंख्या 'दायित्व' के बजाय देश की सबसे बड़ी 'परिसंपत्ति' बनती है।",
    detailEn: "Investment in education, healthcare, and vocational skills turns population from a liability into a productive asset.",
    biharHi: "बिहार संदर्भ: शिक्षित व स्वस्थ युवा आधुनिक कृषि, डिजिटल सेवाओं और उद्यमिता से गाँव की आय कई गुना बढ़ा सकते हैं।",
    biharEn: "Bihar Context: Educated, healthy youth drive modern agriculture, ICT services, and rural entrepreneurship.",
  },
];

const DISASTER_NODES: FlowNode[] = [
  {
    id: "warning",
    labelHi: "पूर्व चेतावनी (Warning)",
    labelEn: "Early Warning",
    color: "#1E3A8A",
    detailHi: "मौसम विभाग (IMD), नदी जल-स्तर अलर्ट और सामुदायिक सायरन से बाढ़ या चक्रवात के आने से पहले लोगों को सतर्क करना।",
    detailEn: "Timely IMD weather alerts, river-gauge monitoring, and local announcements before floods or storms strike.",
    biharHi: "बिहार संदर्भ: कोसी, गंडक और बागमती नदियों के जलस्तर की मानसून के दौरान नियमित निगरानी जीवन बचाती है।",
    biharEn: "Bihar Context: Monitoring Kosi, Gandak, and Bagmati water levels during monsoon saves thousands of lives.",
  },
  {
    id: "response",
    labelHi: "आपात बचाव (Response)",
    labelEn: "Emergency Response",
    color: "#DC2626",
    detailHi: "आपातकालीन किट (टॉर्च, सूखा राशन, ORS, ज़रूरी कागज़ात) के साथ ऊँचे सुरक्षित स्थान पर जाना; भूकंप में 'झुको-ढको-पकड़ो' (Drop-Cover-Hold)।",
    detailEn: "Evacuating to high shelters with emergency kits (torch, dry food, ORS, documents); Drop-Cover-Hold during earthquakes.",
    biharHi: "बिहार संदर्भ: SDRF/NDRF और विद्यालय आपदा प्रबंधन समिति मिलकर सुरक्षित निकासी व प्राथमिक उपचार करते हैं।",
    biharEn: "Bihar Context: SDRF/NDRF and School Disaster Committees coordinate safe evacuation and first aid.",
  },
  {
    id: "relief",
    labelHi: "राहत व पुनर्वास (Relief)",
    labelEn: "Relief & Rehab",
    color: "#D97706",
    detailHi: "स्वच्छ पेयजल (क्लोरीन/उबला पानी), सामुदायिक रसोई, स्वास्थ्य शिविर और पशुओं के चारे की व्यवस्था कर महामारी रोकना।",
    detailEn: "Providing boiled/chlorinated drinking water, community kitchens, medical camps, and livestock shelter to prevent outbreaks.",
    biharHi: "बिहार संदर्भ: बाढ़ के बाद ब्लीचिंग पाउडर छिड़काव और स्वच्छ जल से हैज़ा व डायरिया जैसी बीमारियाँ रोकी जाती हैं।",
    biharEn: "Bihar Context: Post-flood bleaching powder sanitation and safe water prevent water-borne diseases.",
  },
  {
    id: "mitigation",
    labelHi: "आपदा न्यूनीकरण (Mitigation)",
    labelEn: "Resilient Mitigation",
    color: "#059669",
    detailHi: "भूकंपरोधी भवन निर्माण, तटबंध मज़बूत करना, वृक्षारोपण और विद्यालयों में नियमित मॉक ड्रिल कर भविष्य के नुकसान को कम करना।",
    detailEn: "Earthquake-resistant construction, embankment maintenance, afforestation, and regular school mock drills.",
    biharHi: "बिहार संदर्भ: उत्तरी बिहार भूकंप ज़ोन IV–V में आता है, इसलिए सुरक्षित निर्माण व मुख्यमंत्री विद्यालय सुरक्षा कार्यक्रम अति आवश्यक हैं।",
    biharEn: "Bihar Context: North Bihar lies in Seismic Zones IV–V, making safe construction and school safety drills vital.",
  },
];

function EconomyDisasterFlowSim({ chapterId }: { chapterId: string }) {
  const { t } = useLanguage();
  const reducedMotion = usePrefersReducedMotion();
  const defaultTrack =
    chapterId === "bseb-9-sst-ch13" || chapterId === "bseb-9-sst-ch14"
      ? "disaster"
      : "economy";

  const [track, setTrack] = useState<"economy" | "disaster">(defaultTrack);
  const [selectedIdx, setSelectedIdx] = useState(0);
  const phase = useAnimationPhase(true, reducedMotion);

  const nodes = track === "economy" ? ECONOMY_NODES : DISASTER_NODES;
  const current = nodes[selectedIdx] ?? nodes[0];
  const dashOffset = reducedMotion ? 0 : -(phase * 24);

  const nodeCoords = [
    { x: 90, y: 42 },
    { x: 270, y: 42 },
    { x: 270, y: 158 },
    { x: 90, y: 158 },
  ];

  return (
    <SimShell
      icon={
        track === "economy" ? (
          <Layers className="h-5 w-5" />
        ) : (
          <ShieldAlert className="h-5 w-5" />
        )
      }
      titleHi={
        track === "economy"
          ? "ग्रामीण अर्थव्यवस्था — उत्पादन के 4 साधन (इंटरैक्टिव चक्र)"
          : "बिहार आपदा प्रबंधन एवं बाढ़ सुरक्षा चक्र"
      }
      titleEn={
        track === "economy"
          ? "Village Economy — 4 Factors of Production Flow"
          : "Bihar Flood & Disaster Preparedness Cycle"
      }
      subtitleHi="प्रत्येक चरण पर टैप करें और ग्रामीण विकास व आपदा सुरक्षा के बीच सीधा संबंध समझें।"
      subtitleEn="Switch between Village Economy and Disaster Preparedness cycles; tap any stage for Bihar context."
    >
      <div className="no-print flex flex-wrap gap-2">
        <SimPillButton
          active={track === "economy"}
          onClick={() => {
            setTrack("economy");
            setSelectedIdx(0);
          }}
        >
          <Globe2 className="h-4 w-4" />
          <span>{t("ग्रामीण अर्थव्यवस्था चक्र", "Village Economy Flow")}</span>
        </SimPillButton>
        <SimPillButton
          active={track === "disaster"}
          onClick={() => {
            setTrack("disaster");
            setSelectedIdx(0);
          }}
        >
          <ShieldAlert className="h-4 w-4" />
          <span>{t("आपदा सुरक्षा चक्र", "Disaster Preparedness")}</span>
        </SimPillButton>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-12 gap-4 items-center">
        <div className="md:col-span-6 rounded-paper border border-hairline bg-canvas p-2.5">
          <svg
            viewBox="0 0 360 202"
            className="w-full h-auto max-w-full block select-none"
            role="img"
            aria-label={
              track === "economy"
                ? t("ग्रामीण अर्थव्यवस्था के 4 स्तंभ", "Four Factors of Village Economy")
                : t("आपदा प्रबंधन के 4 चरण", "Four Stages of Disaster Management")
            }
          >
            {/* Animated Circular Flow Loop */}
            <rect
              x="90"
              y="42"
              width="180"
              height="116"
              rx="22"
              fill="none"
              stroke={track === "economy" ? "#059669" : "#D97706"}
              strokeWidth="2.4"
              strokeDasharray="8 5"
              strokeDashoffset={dashOffset}
            />

            {/* Center Goal Pill */}
            <rect
              x="128"
              y="84"
              width="104"
              height="32"
              rx="16"
              fill="var(--bg-surface)"
              stroke="var(--border-strong)"
              strokeWidth="1.5"
            />
            <text x="180" y="103" textAnchor="middle" fontSize="9.5" fontWeight="800" fill="var(--text-ink)">
              {track === "economy"
                ? t("ग्रामीण समृद्धि", "Rural Growth")
                : t("सुरक्षित बिहार", "Safe Bihar")}
            </text>

            {/* 4 Interactive Stage Boxes */}
            {nodes.map((n, i) => {
              const pos = nodeCoords[i];
              const active = i === selectedIdx;
              return (
                <g key={n.id} className="cursor-pointer" onClick={() => setSelectedIdx(i)}>
                  <rect
                    x={pos.x - 68}
                    y={pos.y - 22}
                    width="136"
                    height="44"
                    rx="10"
                    fill={active ? n.color : "var(--bg-surface)"}
                    stroke={n.color}
                    strokeWidth={active ? 2.6 : 1.6}
                  />
                  <text
                    x={pos.x}
                    y={pos.y - 2}
                    textAnchor="middle"
                    fontSize="10"
                    fontWeight="800"
                    fill={active ? "#FFFFFF" : "var(--text-ink)"}
                  >
                    {i + 1}. {t(n.labelHi, n.labelEn)}
                  </text>
                  <text
                    x={pos.x}
                    y={pos.y + 12}
                    textAnchor="middle"
                    fontSize="8"
                    fill={active ? "#F8FAFC" : "var(--text-muted)"}
                  >
                    {t("विवरण देखें", "Tap to inspect")}
                  </text>
                </g>
              );
            })}
          </svg>
        </div>

        {/* Stage Info Card */}
        <div className="md:col-span-6 space-y-3 min-w-0">
          <div className="rounded-paper border border-hairline bg-surface-subtle p-4 space-y-2">
            <h3 className="text-sm sm:text-base font-bold text-ink">
              <BiText
                hi={`${selectedIdx + 1}. ${current.labelHi}`}
                en={`${selectedIdx + 1}. ${current.labelEn}`}
              />
            </h3>
            <p className="text-xs sm:text-sm text-ink leading-relaxed">
              <BiText hi={current.detailHi} en={current.detailEn} />
            </p>
          </div>

          <div className="rounded-paper border border-amber-warm/30 bg-surface-warm p-3 text-xs sm:text-sm text-ink leading-relaxed">
            <BiText hi={current.biharHi} en={current.biharEn} />
          </div>
        </div>
      </div>

      {/* Stage Buttons */}
      <div className="no-print flex flex-wrap gap-2">
        {nodes.map((n, i) => (
          <SimPillButton key={n.id} active={selectedIdx === i} onClick={() => setSelectedIdx(i)}>
            <span>
              {i + 1}. {t(n.labelHi, n.labelEn)}
            </span>
          </SimPillButton>
        ))}
      </div>
    </SimShell>
  );
}

/* ============================================================================
   Main Exported Entry Component
   ============================================================================ */

export interface InteractiveConceptSimProps {
  chapterId: string;
  className?: string;
}

export function InteractiveConceptSim({
  chapterId,
  className,
}: InteractiveConceptSimProps) {
  const simId = getInteractiveSimId(chapterId);
  if (!simId) return null;

  return (
    <div className={cn("min-w-0 max-w-full", className)} data-sim-id={simId}>
      {simId === "states-of-matter" && <StatesOfMatterSim />}
      {simId === "bohr-atom" && <BohrAtomSim />}
      {simId === "cell-explorer" && <CellExplorerSim />}
      {simId === "motion-vt-graph" && <MotionVtGraphSim />}
      {simId === "sound-wave" && <SoundWaveSim />}
      {simId === "irrational-spiral" && <IrrationalSpiralSim />}
      {simId === "coordinate-linear" && <CoordinateLinearSim />}
      {simId === "parallel-angles" && <ParallelAnglesSim />}
      {simId === "circle-centre-theorem" && <CircleCentreTheoremSim />}
      {simId === "india-geography" && <IndiaGeographySim />}
      {simId === "indian-democracy" && <IndianDemocracySim />}
      {simId === "history-stepper" && <HistoryStepperSim />}
      {simId === "economy-disaster-flow" && (
        <EconomyDisasterFlowSim key={chapterId} chapterId={chapterId} />
      )}
    </div>
  );
}
