"use client";

import { ArrowRight, Menu, X } from "lucide-react";
import Image from "next/image";
import Link from "next/link";
import { useState } from "react";
import { cn } from "@/lib/ui";

const navigation = [
  { label: "Product", href: "/#product" },
  { label: "Modules", href: "/#modules" },
  { label: "Workflow", href: "/#workflow" },
  { label: "Reports", href: "/#reports" },
  { label: "Documentation", href: "/doc" },
];

export function SiteHeader() {
  const [open, setOpen] = useState(false);

  return (
    <header className="sticky top-0 z-50 border-b border-slate-900/[0.06] bg-[#faf9f6]/85 backdrop-blur-md">
      <div className="mx-auto flex h-16 max-w-6xl items-center justify-between gap-4 px-5 sm:px-8">
        <Link href="/" className="flex items-center gap-2.5" onClick={() => setOpen(false)}>
          <Image
            src="/logo.png"
            alt=""
            width={36}
            height={36}
            priority
            className="h-9 w-9 rounded-xl object-cover shadow-sm ring-1 ring-emerald-900/10"
          />
          <span className="leading-none">
            <span className="block text-[15px] font-semibold tracking-tight text-slate-950">Sammedtech Payroll</span>
            <span className="mt-1 block text-[10px] font-medium uppercase tracking-[0.18em] text-slate-500">Workforce Accounting</span>
          </span>
        </Link>

        <nav className="hidden items-center gap-1 lg:flex" aria-label="Primary">
          {navigation.map((item) => (
            <Link
              key={item.label}
              href={item.href}
              className="rounded-full px-3.5 py-2 text-[13px] font-medium text-slate-600 transition hover:bg-white/80 hover:text-slate-950"
            >
              {item.label}
            </Link>
          ))}
        </nav>

        <div className="hidden items-center gap-2 lg:flex">
          <Link
            href="/login"
            className="rounded-full px-4 py-2 text-[13px] font-medium text-slate-700 transition hover:bg-white hover:text-slate-950"
          >
            Sign in
          </Link>
          <Link
            href="/dashboard"
            className="inline-flex items-center gap-1.5 rounded-full bg-[#0c3a2b] px-4 py-2 text-[13px] font-semibold text-white shadow-sm transition hover:bg-emerald-800"
          >
            Open app
            <ArrowRight size={14} />
          </Link>
        </div>

        <button
          type="button"
          onClick={() => setOpen((value) => !value)}
          className="inline-flex h-10 w-10 items-center justify-center rounded-full border border-slate-200 bg-white/70 text-slate-700 lg:hidden"
          aria-expanded={open}
          aria-controls="mobile-navigation"
          aria-label={open ? "Close navigation" : "Open navigation"}
        >
          {open ? <X size={18} /> : <Menu size={18} />}
        </button>
      </div>

      <div
        id="mobile-navigation"
        className={cn(
          "border-t border-slate-900/[0.06] bg-[#faf9f6] px-5 pb-5 pt-3 lg:hidden",
          open ? "block" : "hidden",
        )}
      >
        <nav className="flex flex-col" aria-label="Mobile">
          {navigation.map((item) => (
            <Link
              key={item.label}
              href={item.href}
              onClick={() => setOpen(false)}
              className="rounded-lg px-3 py-2.5 text-sm font-medium text-slate-700 hover:bg-white"
            >
              {item.label}
            </Link>
          ))}
        </nav>
        <div className="mt-3 grid grid-cols-2 gap-2 border-t border-slate-200 pt-4">
          <Link
            href="/login"
            onClick={() => setOpen(false)}
            className="rounded-full border border-slate-300 px-4 py-2.5 text-center text-sm font-semibold text-slate-800"
          >
            Sign in
          </Link>
          <Link
            href="/dashboard"
            onClick={() => setOpen(false)}
            className="rounded-full bg-[#0c3a2b] px-4 py-2.5 text-center text-sm font-semibold text-white"
          >
            Open app
          </Link>
        </div>
      </div>
    </header>
  );
}
