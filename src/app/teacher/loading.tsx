import React from "react";

export default function TeacherRouteLoading() {
  return (
    <div className="max-w-5xl mx-auto space-y-5 animate-pulse" aria-busy="true" aria-live="polite">
      <div className="h-9 w-64 rounded-lg bg-surface-subtle" />
      <div className="h-28 rounded-paper bg-surface-subtle border border-hairline" />
      <div className="space-y-3">
        <div className="h-24 rounded-paper bg-surface-subtle border border-hairline" />
        <div className="h-24 rounded-paper bg-surface-subtle border border-hairline" />
        <div className="h-24 rounded-paper bg-surface-subtle border border-hairline" />
      </div>
    </div>
  );
}
