import React from "react";

export default function StudentRouteLoading() {
  return (
    <div className="max-w-5xl mx-auto space-y-5 animate-pulse" aria-busy="true" aria-live="polite">
      <div className="h-9 w-56 rounded-lg bg-surface-subtle" />
      <div className="h-32 rounded-paper bg-surface-subtle border border-hairline" />
      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div className="h-36 rounded-paper bg-surface-subtle border border-hairline" />
        <div className="h-36 rounded-paper bg-surface-subtle border border-hairline" />
      </div>
      <div className="h-56 rounded-paper bg-surface-subtle border border-hairline" />
    </div>
  );
}
