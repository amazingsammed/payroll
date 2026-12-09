"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, Loading, PageHeader, Panel, StatCard, StatusBadge } from "@/components/ui";
import { apiData } from "@/lib/api";
import { date, money, number, titleCase } from "@/lib/format";
import type { PayrollRun } from "@/lib/types";
import { buttonSecondary } from "@/lib/ui";
import { AlertTriangle, ArrowUpRight, Banknote, CalendarCheck2, Clock3, ShieldCheck, Users, Wallet } from "lucide-react";
import Link from "next/link";
import { useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type DashboardData = {
  headcount: number;
  latest_run: PayrollRun | null;
  previous_run: PayrollRun | null;
  variance: { gross: string; net: string; paye: string; cost: string } | null;
  department_cost: { id: number; name: string; gross: string; net: string }[];
  pending: { leave_applications: number; timesheets: number; payroll_inputs: number; payroll_runs: number };
  recent_runs: PayrollRun[];
  statutory_coverage: { code: string; effective_to: string | null } | null;
};

type Coverage = { covered: boolean; rule_set: { code: string; name: string } | null; warning: string | null };

export default function DashboardPage() {
  const { user, can } = useAuth();
  const [data, setData] = useState<DashboardData | null>(null);
  const [coverage, setCoverage] = useState<Coverage | null>(null);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    apiData<DashboardData>("/payroll-runs/dashboard")
      .then(setData)
      .catch((exception) => setError(exception.message));

    if (can("payroll.view")) {
      apiData<Coverage>(`/statutory/coverage?date=${new Date().toISOString().slice(0, 10)}`)
        .then(setCoverage)
        .catch(() => undefined);
    }
  }, [can]);

  if (error) return <ErrorBanner message={error} />;
  if (!data) return <Loading label="Loading payroll control centre" />;

  const run = data.latest_run;
  const maxDepartment = Math.max(1, ...data.department_cost.map((department) => Number(department.gross)));
  const variance = data.variance;

  return (
    <div>
      <PageHeader
        eyebrow="Control centre"
        title={`Good day, ${user.name.split(" ")[0]}`}
        description="Live position of the payroll cycle, statutory coverage and approval queues for the current organization."
        actions={
          <>
            <Link href="/reports" className={buttonSecondary}>
              Management reports
            </Link>
            {can("payroll.view") ? (
              <Link href="/payroll" className="inline-flex items-center gap-2 rounded-lg bg-emerald-700 px-3.5 py-2 text-sm font-semibold text-white shadow-sm hover:bg-emerald-800">
                Open payroll <ArrowUpRight size={15} />
              </Link>
            ) : null}
          </>
        }
      />

      {coverage && !coverage.covered ? (
        <div className="mb-5 flex items-start gap-3 rounded-xl border border-amber-200 bg-amber-50 px-4 py-3 text-sm text-amber-800">
          <AlertTriangle size={18} className="mt-0.5 shrink-0" />
          <div>
            <p className="font-semibold">Statutory configuration gap</p>
            <p className="mt-0.5 text-xs">{coverage.warning}</p>
          </div>
        </div>
      ) : coverage?.warning ? (
        <div className="mb-5 flex items-start gap-3 rounded-xl border border-amber-200 bg-amber-50 px-4 py-3 text-sm text-amber-800">
          <ShieldCheck size={18} className="mt-0.5 shrink-0" />
          <div>
            <p className="font-semibold">Statutory schedule notice</p>
            <p className="mt-0.5 text-xs">{coverage.warning}</p>
          </div>
        </div>
      ) : null}

      <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
        <StatCard label="Headcount" value={number(data.headcount, 0)} hint="Active employees across the organization" icon={<Users size={16} />} />
        <StatCard
          label="Latest gross payroll"
          value={run ? money(run.totals.gross) : "—"}
          hint={run ? `${run.run_number} · ${run.employee_count} employees` : "No payroll run yet"}
          icon={<Wallet size={16} />}
        />
        <StatCard label="PAYE liability" value={run ? money(run.totals.paye) : "—"} hint="Employee income tax withheld" tone="warning" icon={<Banknote size={16} />} />
        <StatCard label="Employer cost" value={run ? money(run.totals.employer_cost) : "—"} hint="Gross plus employer pension" tone="positive" icon={<ShieldCheck size={16} />} />
      </div>

      <div className="mt-5 grid gap-5 xl:grid-cols-[1.4fr_1fr]">
        <Panel
          title="Latest payroll run"
          subtitle={run ? `${run.period?.code} · payment ${date(run.period?.payment_date)}` : "No run yet"}
          actions={run ? <StatusBadge status={run.status} /> : null}
        >
          {run ? (
            <div className="grid gap-4 p-5 sm:grid-cols-3">
              {[
                ["Gross earnings", run.totals.gross],
                ["Total deductions", run.totals.deductions],
                ["Net pay", run.totals.net_pay],
                ["Employee pension", run.totals.employee_pension],
                ["Employer pension", run.totals.employer_pension],
                ["Employees", String(run.employee_count)],
              ].map(([label, value]) => (
                <div key={label} className="rounded-lg border border-slate-100 bg-slate-50/60 p-3">
                  <p className="text-[11px] font-semibold uppercase tracking-wide text-slate-500">{label}</p>
                  <p className="mt-1 text-base font-semibold tabular-nums text-slate-900">{label === "Employees" ? value : money(value)}</p>
                </div>
              ))}
              {variance ? (
                <div className="sm:col-span-3 rounded-lg border border-emerald-100 bg-emerald-50/60 p-3 text-xs text-emerald-800">
                  Movement vs previous run — gross <strong>{money(variance.gross)}</strong>, net <strong>{money(variance.net)}</strong>, PAYE <strong>{money(variance.paye)}</strong>.
                </div>
              ) : null}
              <div className="sm:col-span-3 flex flex-wrap gap-2 border-t border-slate-100 pt-3">
                <Link href={`/payroll/${run.id}`} className={buttonSecondary}>Open payroll run</Link>
                <Link href="/accounting" className={buttonSecondary}>Payroll ledger</Link>
                <Link href="/reports" className={buttonSecondary}>Reconcile reports</Link>
              </div>
            </div>
          ) : (
            <div className="p-6 text-sm text-slate-500">Create a payroll period and run to begin processing.</div>
          )}
        </Panel>

        <Panel title="Approval queues" subtitle="Items waiting on an authorised person">
          <div className="divide-y divide-slate-100">
            {[
              { label: "Leave applications", value: data.pending.leave_applications, icon: CalendarCheck2, href: "/leave" },
              { label: "Timesheets", value: data.pending.timesheets, icon: Clock3, href: "/timesheets" },
              { label: "Payroll inputs", value: data.pending.payroll_inputs, icon: Banknote, href: "/payroll-inputs" },
              { label: "Payroll runs in workflow", value: data.pending.payroll_runs, icon: Wallet, href: "/payroll" },
            ].map((item) => {
              const Icon = item.icon;
              return (
                <Link key={item.label} href={item.href} className="flex items-center justify-between gap-3 px-5 py-3.5 hover:bg-slate-50">
                  <div className="flex items-center gap-3">
                    <span className="rounded-lg bg-slate-100 p-2 text-slate-500"><Icon size={15} /></span>
                    <span className="text-sm text-slate-700">{item.label}</span>
                  </div>
                  <span className={item.value > 0 ? "rounded-full bg-amber-100 px-2.5 py-0.5 text-xs font-semibold text-amber-700" : "text-xs text-slate-400"}>{item.value}</span>
                </Link>
              );
            })}
          </div>
        </Panel>
      </div>

      <div className="mt-5 grid gap-5 xl:grid-cols-[1fr_1.1fr]">
        <Panel title="Payroll cost by department" subtitle={run ? `Gross earnings · ${run.period?.code}` : "Awaiting calculation"}>
          <div className="space-y-4 p-5">
            {data.department_cost.length === 0 ? (
              <p className="text-sm text-slate-500">No calculated payroll data available.</p>
            ) : (
              data.department_cost.map((department) => (
                <div key={department.id ?? department.name}>
                  <div className="mb-1 flex items-center justify-between text-xs">
                    <span className="font-medium text-slate-700">{department.name}</span>
                    <span className="tabular-nums text-slate-500">{money(department.gross)}</span>
                  </div>
                  <div className="h-2 overflow-hidden rounded-full bg-slate-100">
                    <div className="h-full rounded-full bg-emerald-500" style={{ width: `${Math.max(2, (Number(department.gross) / maxDepartment) * 100)}%` }} />
                  </div>
                </div>
              ))
            )}
          </div>
        </Panel>

        <Panel title="Recent payroll runs" subtitle="Workflow status and ledger linkage" actions={<Link href="/payroll" className="text-xs font-semibold text-emerald-700">View all</Link>}>
          <div className="overflow-x-auto">
            <Table>
              <TableHeader>
                <TableRow>
                  <TableHead>Run</TableHead>
                  <TableHead>Period</TableHead>
                  <TableHead>Status</TableHead>
                  <TableHead className="text-right">Net pay</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {data.recent_runs.length === 0 ? (
                  <TableRow><TableCell colSpan={4}>No runs recorded.</TableCell></TableRow>
                ) : (
                  data.recent_runs.slice(0, 6).map((recent) => (
                    <TableRow key={recent.id} className="hover:bg-slate-50">
                      <TableCell><Link className="font-medium text-slate-900 hover:text-emerald-700" href={`/payroll/${recent.id}`}>{recent.run_number}</Link></TableCell>
                      <TableCell>{recent.period?.code}</TableCell>
                      <TableCell><StatusBadge status={recent.status} /></TableCell>
                      <TableCell className="text-right tabular-nums">{money(recent.totals.net_pay)}</TableCell>
                    </TableRow>
                  ))
                )}
              </TableBody>
            </Table>
          </div>
        </Panel>
      </div>

      <p className="mt-6 text-xs text-slate-400">
        Statutory schedule: {coverage?.rule_set?.code ?? "Not resolved"} · {coverage?.rule_set?.name ?? "Configure PAYE and SSNIT rules before processing"} · {titleCase(user.roles[0]?.slug ?? "member")}
      </p>
    </div>
  );
}
