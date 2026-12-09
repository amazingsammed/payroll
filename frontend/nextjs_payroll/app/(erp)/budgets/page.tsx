"use client";

import { useState } from "react";
import { ErrorBanner, PageHeader, Panel, StatusBadge } from "@/components/ui";
import { api, apiData } from "@/lib/api";
import { money, number } from "@/lib/format";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { Calculator, TrendingUp } from "lucide-react";
import { useEffect } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type Budget = { id: number; year: number; name: string; status: string; total_amount: string; lines?: { id: number; month: number; amount: string; headcount?: number }[] };
type Scenario = { employees: number; monthly_basic_current: string; monthly_basic_projected: string; annual_cost_current: string; annual_cost_projected: string; annual_impact: string };

export default function BudgetsPage() {
  const [budgets, setBudgets] = useState<Budget[]>([]);
  const [scenario, setScenario] = useState<Scenario | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  function load() {
    apiData<Budget[]>("/budgets").then(setBudgets).catch((exception) => setError(exception.message));
  }

  useEffect(load, []);

  async function runScenario(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setBusy(true);
    setError(null);
    const data = new FormData(event.currentTarget);
    try {
      const response = await apiData<Scenario>("/budgets/scenario", {
        method: "POST",
        body: JSON.stringify({
          percentage_increment: data.get("percentage_increment"),
          employer_cost_uplift_percent: data.get("employer_cost_uplift_percent"),
        }),
      });
      setScenario(response);
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setBusy(false);
    }
  }

  async function approve(id: number) {
    try {
      await api(`/budgets/${id}/approve`, { method: "POST" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  return (
    <div>
      <PageHeader eyebrow="Planning" title="Payroll budgeting & forecasting" description="Budget by month and dimension, then forecast salary increments through the same compensation assumptions used by payroll." />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="grid gap-5 lg:grid-cols-[1.3fr_1fr]">
        <Panel title="Approved and draft budgets" subtitle={`${budgets.length} budget(s)`}>
          <div className="overflow-x-auto">
            <Table>
              <TableHeader><TableRow><TableHead>Budget</TableHead><TableHead>Year</TableHead><TableHead className="text-right">Budgeted</TableHead><TableHead>Status</TableHead><TableHead /></TableRow></TableHeader>
              <TableBody>
                {budgets.length === 0 ? <TableRow><TableCell colSpan={5}>No payroll budgets yet.</TableCell></TableRow> : budgets.map((budget) => (
                  <TableRow key={budget.id}>
                    <TableCell><div className="font-medium text-slate-800">{budget.name}</div><div className="text-xs text-slate-500">{budget.lines?.length ?? 0} monthly lines</div></TableCell>
                    <TableCell>{budget.year}</TableCell>
                    <TableCell className="text-right tabular-nums">{money(budget.total_amount)}</TableCell>
                    <TableCell><StatusBadge status={budget.status} /></TableCell>
                    <TableCell className="text-right">{budget.status !== "approved" ? <button className={buttonSecondary} onClick={() => approve(budget.id)}>Approve</button> : null}</TableCell>
                  </TableRow>
                ))}
              </TableBody>
            </Table>
          </div>
        </Panel>

        <Panel title="Increment scenario" subtitle="Project annual employer cost from current effective salaries">
          <form onSubmit={runScenario} className="space-y-4 p-5">
            <div><label className={label}>Salary increment (%)</label><input name="percentage_increment" className={input} type="number" step="0.1" defaultValue="10" required /></div>
            <div><label className={label}>Employer cost uplift (%)</label><input name="employer_cost_uplift_percent" className={input} type="number" step="0.1" defaultValue="18.5" /></div>
            <button className={buttonPrimary} disabled={busy}><Calculator size={15} /> {busy ? "Forecasting…" : "Run forecast"}</button>
          </form>
          {scenario ? (
            <div className="space-y-3 border-t border-slate-100 p-5 text-sm">
              <Row label="Employees in scope" value={number(scenario.employees, 0)} />
              <Row label="Current monthly basic" value={money(scenario.monthly_basic_current)} />
              <Row label="Projected monthly basic" value={money(scenario.monthly_basic_projected)} />
              <Row label="Current annual employer cost" value={money(scenario.annual_cost_current)} />
              <Row label="Projected annual employer cost" value={money(scenario.annual_cost_projected)} strong />
              <div className="flex items-center gap-2 rounded-lg bg-emerald-50 px-3 py-2 text-emerald-800"><TrendingUp size={15} /><span>Annual impact {money(scenario.annual_impact)}</span></div>
            </div>
          ) : null}
        </Panel>
      </div>
    </div>
  );
}

function Row({ label: fieldLabel, value, strong }: { label: string; value: string; strong?: boolean }) {
  return <div className="flex items-center justify-between gap-3"><span className="text-slate-500">{fieldLabel}</span><span className={strong ? "font-semibold text-slate-900" : "text-slate-800"}>{value}</span></div>;
}
