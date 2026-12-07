export function cn(...classes: (string | false | null | undefined)[]): string {
  return classes.filter(Boolean).join(" ");
}

export const card = "rounded-xl border border-slate-200 bg-white shadow-[0_1px_2px_rgba(16,24,40,0.04)]";
export const cardHeader = "flex flex-wrap items-center justify-between gap-3 border-b border-slate-100 px-5 py-4";
export const cardBody = "p-5";
export const input =
  "w-full rounded-lg border border-slate-300 bg-white px-3 py-2 text-sm text-slate-900 shadow-sm outline-none transition focus:border-emerald-500 focus:ring-2 focus:ring-emerald-500/20 disabled:bg-slate-50";
export const label = "mb-1.5 block text-xs font-semibold uppercase tracking-wide text-slate-500";
export const buttonPrimary =
  "inline-flex items-center justify-center gap-2 rounded-lg bg-emerald-700 px-3.5 py-2 text-sm font-semibold text-white shadow-sm transition hover:bg-emerald-800 focus:outline-none focus:ring-2 focus:ring-emerald-500/40 disabled:cursor-not-allowed disabled:opacity-50";
export const buttonSecondary =
  "inline-flex items-center justify-center gap-2 rounded-lg border border-slate-300 bg-white px-3.5 py-2 text-sm font-semibold text-slate-700 shadow-sm transition hover:bg-slate-50 disabled:opacity-50";
export const buttonDanger =
  "inline-flex items-center justify-center gap-2 rounded-lg border border-rose-200 bg-rose-50 px-3.5 py-2 text-sm font-semibold text-rose-700 transition hover:bg-rose-100 disabled:opacity-50";
export const buttonGhost =
  "inline-flex items-center justify-center gap-2 rounded-lg px-2.5 py-1.5 text-sm font-medium text-slate-600 transition hover:bg-slate-100";
export const table = "w-full border-collapse text-left text-sm";
export const th = "whitespace-nowrap border-b border-slate-200 bg-slate-50 px-3 py-2.5 text-[11px] font-semibold uppercase tracking-wide text-slate-500";
export const td = "border-b border-slate-100 px-3 py-3 align-middle text-slate-700";
export const badgeBase = "inline-flex items-center gap-1 rounded-full px-2 py-0.5 text-[11px] font-semibold";

export function statusTone(status: string): string {
  const tones: Record<string, string> = {
    posted: "bg-emerald-50 text-emerald-700 ring-1 ring-emerald-200",
    paid: "bg-emerald-50 text-emerald-700 ring-1 ring-emerald-200",
    approved: "bg-emerald-50 text-emerald-700 ring-1 ring-emerald-200",
    active: "bg-emerald-50 text-emerald-700 ring-1 ring-emerald-200",
    confirmed: "bg-emerald-50 text-emerald-700 ring-1 ring-emerald-200",
    calculated: "bg-sky-50 text-sky-700 ring-1 ring-sky-200",
    validated: "bg-sky-50 text-sky-700 ring-1 ring-sky-200",
    review: "bg-amber-50 text-amber-700 ring-1 ring-amber-200",
    pending: "bg-amber-50 text-amber-700 ring-1 ring-amber-200",
    submitted: "bg-amber-50 text-amber-700 ring-1 ring-amber-200",
    draft: "bg-slate-100 text-slate-600 ring-1 ring-slate-200",
    open: "bg-sky-50 text-sky-700 ring-1 ring-sky-200",
    closed: "bg-slate-100 text-slate-600 ring-1 ring-slate-200",
    reversed: "bg-rose-50 text-rose-700 ring-1 ring-rose-200",
    rejected: "bg-rose-50 text-rose-700 ring-1 ring-rose-200",
    terminated: "bg-rose-50 text-rose-700 ring-1 ring-rose-200",
    failed: "bg-rose-50 text-rose-700 ring-1 ring-rose-200",
    exported: "bg-indigo-50 text-indigo-700 ring-1 ring-indigo-200",
    completed: "bg-emerald-50 text-emerald-700 ring-1 ring-emerald-200",
  };
  return tones[status] ?? "bg-slate-100 text-slate-600 ring-1 ring-slate-200";
}
