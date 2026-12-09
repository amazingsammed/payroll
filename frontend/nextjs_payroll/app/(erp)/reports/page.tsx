"use client";

import { ErrorBanner, Loading, PageHeader, Panel, StatCard } from "@/components/ui";
import { api, apiData, queryString } from "@/lib/api";
import { money, number, titleCase } from "@/lib/format";
import type { PayrollRun, ReportRow } from "@/lib/types";
import { buttonPrimary, cn, input, label } from "@/lib/ui";
import { Download, FileBarChart2 } from "lucide-react";
import { useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type Dimension = { id: number; name: string; slot_number: number };

const reportTabs = [
  ["register", "Payroll register"],
  ["paye", "PAYE schedule"],
  ["ssnit", "SSNIT schedule"],
  ["dimension", "Cost by dimension"],
  ["headcount", "Headcount"],
  ["trial", "Trial balance"],
] as const;

export default function ReportsPage() {
  const [tab, setTab] = useState<(typeof reportTabs)[number][0]>("register");
  const [runs, setRuns] = useState<PayrollRun[]>([]);
  const [dimensions, setDimensions] = useState<Dimension[]>([]);
  const [runId, setRunId] = useState("");
  const [dimensionId, setDimensionId] = useState("");
  const [rows, setRows] = useState<ReportRow[]>([]);
  const [totals, setTotals] = useState<Record<string, string> | null>(null);
  const [headcount, setHeadcount] = useState<{ total: number; by_department: { department: string; headcount: number }[]; by_type: { employment_type: string; headcount: number }[] } | null>(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    api<{ data: PayrollRun[] }>("/payroll-runs?per_page=50").then((response) => {
      setRuns(response.data);
      if (response.data[0]) setRunId(String(response.data[0].id));
    }).catch((exception) => setError(exception.message));
    apiData<Dimension[]>("/analysis-dimensions").then((data) => {
      setDimensions(data);
      if (data[0]) setDimensionId(String(data[0].id));
    }).catch(() => undefined);
  }, []);

  useEffect(() => {
    if (!runId && tab !== "headcount" && tab !== "trial") return;

    const endpoint = {
      register: `/reports/payroll-register${queryString({ payroll_run_id: runId })}`,
      paye: `/reports/paye-schedule${queryString({ payroll_run_id: runId })}`,
      ssnit: `/reports/ssnit-schedule${queryString({ payroll_run_id: runId })}`,
      dimension: dimensionId ? `/reports/cost-by-dimension${queryString({ analysis_dimension_id: dimensionId })}` : null,
      headcount: "/reports/headcount",
      trial: "/accounting/trial-balance",
    }[tab];

    if (!endpoint) {
      return;
    }

    apiData<Record<string, unknown>>(endpoint)
      .then((data) => {
        if (tab === "headcount") {
          setHeadcount(data as unknown as typeof headcount);
        } else if (tab === "trial") {
          setRows((data.rows as ReportRow[]) ?? []);
          setTotals({ debit: String(data.total_debit), credit: String(data.total_credit) });
        } else {
          setRows((data.rows as ReportRow[]) ?? []);
          setTotals((data.totals as Record<string, string>) ?? null);
        }
      })
      .catch((exception) => setError(exception.message))
      .finally(() => setLoading(false));
  }, [tab, runId, dimensionId]);

  const columns = rows[0] ? Object.keys(rows[0]) : [];
  const currencyColumns = new Set(["gross", "net", "paye", "pension", "basic_salary", "gross_earnings", "taxable_earnings", "employee_pension", "employer_pension", "total_deductions", "net_pay", "employer_cost", "amount", "debit", "credit", "balance", "ytd_paye", "pensionable_earnings", "tier1_employee", "tier2_employee", "tier3_employee", "tier1_employer", "employee_total", "employer_total"]);

  return (
    <div>
      <PageHeader
        eyebrow="Reporting"
        title="Payroll and financial reports"
        description="Reconcile payroll results to statutory schedules and the general ledger. Every report is drillable back to the employee and journal line."
        actions={<button className={buttonPrimary}><Download size={15} /> Export from Data centre</button>}
      />

      <div className="mb-4 flex flex-wrap gap-1 border-b border-slate-200">
        {reportTabs.map(([key, label]) => (
          <button key={key} onClick={() => setTab(key)} className={cn("border-b-2 px-4 py-2.5 text-sm font-medium", tab === key ? "border-emerald-600 text-emerald-700" : "border-transparent text-slate-500 hover:text-slate-800")}>{label}</button>
        ))}
      </div>

      <div className="mb-4 flex flex-wrap items-end gap-3 rounded-xl border border-slate-200 bg-white px-4 py-3">
        {tab !== "dimension" && tab !== "headcount" && tab !== "trial" ? (
          <div className="w-72"><label className={label}>Payroll run</label><select className={input} value={runId} onChange={(event) => setRunId(event.target.value)}>{runs.map((run) => <option key={run.id} value={run.id}>{run.run_number} · {run.period?.code} ({run.status})</option>)}</select></div>
        ) : null}
        {tab === "dimension" ? (
          <div className="w-72"><label className={label}>Analytic dimension</label><select className={input} value={dimensionId} onChange={(event) => setDimensionId(event.target.value)}>{dimensions.map((dimension) => <option key={dimension.id} value={dimension.id}>{String(dimension.slot_number).padStart(2, "0")} · {dimension.name}</option>)}</select></div>
        ) : null}
        <div className="ml-auto flex items-center gap-2 text-xs text-slate-500"><FileBarChart2 size={14} /> Figures in GHS · posted ledger data only</div>
      </div>

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      {loading ? <Loading label="Preparing report" /> : tab === "headcount" && headcount ? (
        <div className="grid gap-5 lg:grid-cols-3">
          <StatCard label="Total active headcount" value={number(headcount.total, 0)} />
          <Panel title="By department" className="lg:col-span-2">
            <div className="divide-y divide-slate-100">{headcount.by_department.map((row) => <div key={row.department} className="flex justify-between px-5 py-3 text-sm"><span>{row.department}</span><span className="font-semibold tabular-nums">{row.headcount}</span></div>)}</div>
          </Panel>
          <Panel title="By employment type" className="lg:col-span-3">
            <div className="grid gap-3 p-5 sm:grid-cols-3">{headcount.by_type.map((row) => <div key={row.employment_type} className="rounded-lg border border-slate-100 bg-slate-50 p-3 text-sm"><p className="text-xs uppercase tracking-wide text-slate-500">{titleCase(row.employment_type)}</p><p className="mt-1 text-xl font-semibold">{row.headcount}</p></div>)}</div>
          </Panel>
        </div>
      ) : (
        <Panel
          title={reportTabs.find(([key]) => key === tab)?.[1]}
          subtitle={`${rows.length} rows`}
          actions={totals ? <div className="flex flex-wrap gap-3 text-xs text-slate-500">{Object.entries(totals).map(([key, value]) => <span key={key}>{titleCase(key)}: <strong className="text-slate-800">{currencyColumns.has(key) ? money(value) : value}</strong></span>)}</div> : null}
        >
          <div className="overflow-x-auto">
            <Table>
              <TableHeader><TableRow>{columns.map((column) => <TableHead key={column} className={currencyColumns.has(column) ? "text-right" : ""}>{titleCase(column)}</TableHead>)}</TableRow></TableHeader>
              <TableBody>
                {rows.length === 0 ? <TableRow><TableCell colSpan={Math.max(1, columns.length)}>No data for this selection.</TableCell></TableRow> : rows.map((row, index) => (
                  <TableRow key={index} className="hover:bg-slate-50">
                    {columns.map((column) => <TableCell key={column} className={currencyColumns.has(column) ? "text-right tabular-nums" : ""}>{currencyColumns.has(column) ? money(row[column]) : String(row[column] ?? "—")}</TableCell>)}
                  </TableRow>
                ))}
              </TableBody>
            </Table>
          </div>
        </Panel>
      )}
    </div>
  );
}
