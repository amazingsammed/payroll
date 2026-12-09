"use client";

import { ArrowRight, LockKeyhole, Mail, ShieldCheck, Sparkles } from "lucide-react";
import Image from "next/image";
import { useRouter } from "next/navigation";
import { useState } from "react";
import { input, label } from "@/lib/ui";

export default function LoginPage() {
  const router = useRouter();
  const [email, setEmail] = useState("admin@samtech.com");
  const [password, setPassword] = useState("Password@123");
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);

  async function submit(event: React.FormEvent) {
    event.preventDefault();
    setLoading(true);
    setError(null);

    try {
      const response = await fetch("/api/auth/login", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ email, password, device_name: "nextjs-erp" }),
      });
      const data = await response.json();

      if (!response.ok) {
        throw new Error(data?.message ?? "Unable to sign in.");
      }

      router.replace("/dashboard");
      router.refresh();
    } catch (exception) {
      setError(exception instanceof Error ? exception.message : "Unable to sign in.");
    } finally {
      setLoading(false);
    }
  }

  return (
    <div className="grid min-h-screen bg-slate-950 lg:grid-cols-[1.1fr_1fr]">
      <div className="relative hidden overflow-hidden lg:flex lg:flex-col lg:justify-between lg:p-12">
        <div className="absolute inset-0 bg-[radial-gradient(circle_at_20%_20%,rgba(16,185,129,0.22),transparent_45%),radial-gradient(circle_at_80%_70%,rgba(56,189,248,0.14),transparent_45%)]" />
        <div className="relative">
          <div className="flex items-center gap-3">
            <Image
              src="/logo.png"
              alt=""
              width={40}
              height={40}
              priority
              className="h-10 w-10 rounded-xl object-cover"
            />
            <div>
              <p className="text-sm font-semibold text-white">Sammedtech Payroll</p>
              <p className="text-[10px] uppercase tracking-[0.22em] text-slate-400">Workforce accounting</p>
            </div>
          </div>
        </div>

        <div className="relative max-w-xl">
          <p className="mb-4 inline-flex items-center gap-2 rounded-full border border-emerald-400/30 bg-emerald-400/10 px-3 py-1 text-xs font-medium text-emerald-300">
            <Sparkles size={13} /> Built for Ghana statutory compliance
          </p>
          <h1 className="text-4xl font-semibold leading-tight tracking-tight text-white">
            Payroll, people and the general ledger — reconciled in one system.
          </h1>
          <p className="mt-5 text-sm leading-6 text-slate-400">
            Effective-dated PAYE, three-tier SSNIT, configurable earnings and deductions, ten analytical dimensions on every
            journal line, and a payroll ledger that never silently drifts.
          </p>
          <div className="mt-8 grid grid-cols-3 gap-4 border-t border-slate-800 pt-6">
            {[
              ["2026", "GRA schedule"],
              ["18.5%", "SSNIT total"],
              ["10", "Analytic slots"],
            ].map(([value, label]) => (
              <div key={label}>
                <p className="text-2xl font-semibold text-white">{value}</p>
                <p className="text-xs text-slate-500">{label}</p>
              </div>
            ))}
          </div>
        </div>

        <div className="relative flex items-center gap-2 text-xs text-slate-500">
          <ShieldCheck size={14} /> Role-based access · immutable posted payroll · audited configuration
        </div>
      </div>

      <div className="flex items-center justify-center bg-slate-50 px-6 py-12">
        <div className="w-full max-w-md">
          <div className="mb-8 lg:hidden">
            <Image
              src="/logo.png"
              alt=""
              width={40}
              height={40}
              priority
              className="h-10 w-10 rounded-xl object-cover"
            />
            <h1 className="mt-4 text-xl font-semibold text-slate-900">Sammedtech Payroll</h1>
          </div>

          <h2 className="text-2xl font-semibold tracking-tight text-slate-900">Sign in</h2>
          <p className="mt-1 text-sm text-slate-500">Use your work account to access the payroll workspace.</p>

          <form onSubmit={submit} className="mt-7 space-y-5">
            <div>
              <label className={label}>Work email</label>
              <div className="relative">
                <Mail size={16} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" />
                <input className={`${input} pl-9`} type="email" value={email} onChange={(event) => setEmail(event.target.value)} required />
              </div>
            </div>
            <div>
              <label className={label}>Password</label>
              <div className="relative">
                <LockKeyhole size={16} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" />
                <input className={`${input} pl-9`} type="password" value={password} onChange={(event) => setPassword(event.target.value)} required />
              </div>
            </div>

            {error ? <div className="rounded-lg border border-rose-200 bg-rose-50 px-3 py-2.5 text-sm text-rose-700">{error}</div> : null}

            <button type="submit" disabled={loading} className="flex w-full items-center justify-center gap-2 rounded-lg bg-slate-900 px-4 py-2.5 text-sm font-semibold text-white transition hover:bg-slate-800 disabled:opacity-60">
              {loading ? "Signing in…" : "Enter workspace"}
              {!loading ? <ArrowRight size={16} /> : null}
            </button>
          </form>

          <div className="mt-8 rounded-xl border border-slate-200 bg-white p-4">
            <p className="text-xs font-semibold uppercase tracking-wide text-slate-500">Demonstration accounts</p>
            <div className="mt-3 space-y-2 text-xs text-slate-600">
              <p><span className="font-semibold text-slate-800">Administrator</span> · admin@samtech.com / Password@123</p>
              <p><span className="font-semibold text-slate-800">Payroll officer</span> · payroll@samtech.com / Password@123</p>
              <p><span className="font-semibold text-slate-800">Employee</span> · ama.mensah@samtech.com / Password@123</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
