"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, Loading, Modal, PageHeader, Panel, StatCard, StatusBadge } from "@/components/ui";
import { api, apiData, downloadUrl, queryString } from "@/lib/api";
import { date, dateTime, money, titleCase } from "@/lib/format";
import type { Paginated, PayrollRun } from "@/lib/types";
import { badgeBase, buttonDanger, buttonGhost, buttonPrimary, buttonSecondary, cn, table, td, th } from "@/lib/ui";
import { AlertTriangle, ArrowLeft, Banknote, CheckCircle2, FileText, Landmark, Play, Send, ShieldCheck } from "lucide-react";
import Link from "next/link";
import { useParams } from "next/navigation";
import { useCallback, useEffect, useState } from "react";

type Result = {
  id: number;
  employee: { employee_number: string; full_name: string; department?: string; branch?: string; grade?: string };
  basic_salary: string;
  gross_earnings: string;
  taxable_earnings: string;
  employee_pension: string;
  employer_pension: string;
  paye: string;
  total_deductions: string;
  net_pay: string;
  employer_cost: string;
  payable_days: string;
  period_days: string;
  warnings?: string[] | null;
  unapplied_deductions: string;
  breakdown: {
    earnings?: { code: string; name: string; amount: string }[];
    deductions?: { code: string; name: string; amount: string; statutory: boolean }[];
    statutory?: Record<string, string | boolean>;
    totals?: Record<string, string>;
    ytd?: Record<string, string>;
  };
};

type Preview = { lines: { description: string; account_code: string; account_name: string; debit: string; credit: string; allocation_percentage: number; assignments: Record<string, number> }[]; total_debit: string; total_credit: string; balanced: boolean };

const steps = ["draft", "calculated", "validated", "review", "approved", "posted"];

export default function PayrollRunPage() {
  const params = useParams<{ id: string }>();
  const id = params.id;
  const { can } = useAuth();
  const [run, setRun] = useState<PayrollRun | null>(null);
  const [results, setResults] = useState<Result[]>([]);
  const [preview, setPreview] = useState<Preview | null>(null);
  const [tab, setTab] = useState("results");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState<string | null>(null);
  const [detail, setDetail] = useState<Result | null>(null);

  const load = useCallback(async () => {
    try {
      const [runData, resultsData] = await Promise.all([
        apiData<PayrollRun>(`/payroll-runs/${id}`),
        api<Paginated<Result>>(`/payroll-runs/${id}/results${queryString({ per_page: 100 })}`),
      ]);
      setRun(runData);
      setResults(resultsData.data);
    } catch (exception) {
      setError((exception as Error).message);
    }
  }, [id]);

  useEffect(() => { Promise.resolve().then(load); }, [load]);

  useEffect(() => {
    if (tab === "journal" && !preview) {
      apiData<Preview>(`/payroll-runs/${id}/journal-preview`).then(setPreview).catch((exception) => setError(exception.message));
    }
  }, [tab, id, preview]);

  async function act(action: string, payload?: unknown) {
    setBusy(action);
    setError(null);
    try {
      await api(`/payroll-runs/${id}/${action}`, { method: "POST", body: payload ? JSON.stringify(payload) : undefined });
      await load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setBusy(null);
    }
  }

  async function reverse() {
    const reason = window.prompt("Reason for reversing this posted payroll (required, auditable):");
    if (reason) await act("reverse", { reason });
  }

  async function paymentBatch() {
    setBusy("payment");
    setError(null);
    try {
      const batch = await apiData<{ id: number; reference: string }>(`/payroll-runs/${id}/payment-batch`, { method: "POST", body: JSON.stringify({ method: "bank_transfer" }) });
      await api(`/payment-batches/${batch.id}/export`, { method: "POST" });
      window.open(downloadUrl(`/payment-batches/${batch.id}/download`), "_blank");
      await load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setBusy(null);
    }
  }

  if (error && !run) return <ErrorBanner message={error} />;
  if (!run) return <Loading label="Loading payroll run" />;

  const statusIndex = steps.indexOf(run.status);
  const canCalculate = can("payroll.calculate") && ["draft", "calculated", "validated", "review"].includes(run.status);
  const canReview = can("payroll.review") && ["calculated", "validated"].includes(run.status);
  const canApprove = can("payroll.approve") && ["review", "validated"].includes(run.status);
  const canPost = can("payroll.post") && run.status === "approved";
  const canReverse = can("payroll.reverse") && run.status === "posted";

  return (
    <div>
      <Link href="/payroll" className="mb-4 inline-flex items-center gap-1.5 text-xs font-semibold text-slate-500 hover:text-slate-800"><ArrowLeft size={14} /> Payroll runs</Link>

      <PageHeader
        eyebrow={`${run.payroll_group?.name} · ${run.period?.code}`}
        title={run.run_number}
        description={`Payment date ${date(run.period?.payment_date)} · ${titleCase(run.type)} run · statutory schedule ${run.statutory_rule_set?.code ?? "resolved at calculation"}`}
        actions={
          <div className="flex flex-wrap gap-2">
            <StatusBadge status={run.status} />
            {canCalculate ? <button className={buttonSecondary} onClick={() => act("calculate")} disabled={busy !== null}><Play size={15} /> {busy === "calculate" ? "Calculating…" : "Calculate"}</button> : null}
            {canReview ? <button className={buttonSecondary} onClick={() => act("validate")} disabled={busy !== null}><ShieldCheck size={15} /> Validate</button> : null}
            {canReview ? <button className={buttonSecondary} onClick={() => act("submit")} disabled={busy !== null}><Send size={15} /> Submit for review</button> : null}
            {canApprove ? <button className={buttonPrimary} onClick={() => act("approve")} disabled={busy !== null}><CheckCircle2 size={15} /> Approve</button> : null}
            {canPost ? <button className={buttonPrimary} onClick={() => act("post")} disabled={busy !== null}><Landmark size={15} /> Post to ledger</button> : null}
            {can("payment.manage") && ["approved", "posted", "paid"].includes(run.status) ? <button className={buttonSecondary} onClick={paymentBatch} disabled={busy !== null}><Banknote size={15} /> Bank file</button> : null}
            {canReverse ? <button className={buttonDanger} onClick={reverse} disabled={busy !== null}><AlertTriangle size={15} /> Reverse</button> : null}
          </div>
        }
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="mb-5 flex flex-wrap items-center gap-2 rounded-xl border border-slate-200 bg-white px-5 py-4">
        {steps.map((step, index) => (
          <div key={step} className="flex items-center gap-2">
            <span className={cn("inline-flex items-center gap-1.5 rounded-full px-2.5 py-1 text-[11px] font-semibold", index <= statusIndex ? "bg-emerald-50 text-emerald-700 ring-1 ring-emerald-200" : "bg-slate-50 text-slate-400 ring-1 ring-slate-200")}>
              {index < statusIndex ? <CheckCircle2 size={12} /> : null}{titleCase(step)}
            </span>
            {index < steps.length - 1 ? <span className="hidden h-px w-5 bg-slate-200 sm:block" /> : null}
          </div>
        ))}
        {run.journal ? <span className={cn(badgeBase, "ml-auto bg-indigo-50 text-indigo-700 ring-1 ring-indigo-200")}>Journal {run.journal.journal_number} · {titleCase(run.journal.status)}</span> : null}
      </div>

      <div className="grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
        <StatCard label="Gross earnings" value={money(run.totals.gross)} hint={`${run.employee_count} employees`} />
        <StatCard label="PAYE" value={money(run.totals.paye)} hint="Progressive marginal tax" tone="warning" />
        <StatCard label="Employee pension" value={money(run.totals.employee_pension)} hint="Tier 1 + tier 2 + tier 3" />
        <StatCard label="Net pay" value={money(run.totals.net_pay)} hint={`Employer cost ${money(run.totals.employer_cost)}`} tone="positive" />
      </div>

      <div className="mt-5 overflow-hidden rounded-xl border border-slate-200 bg-white">
        <div className="flex gap-1 border-b border-slate-200 px-4">
          {[["results", `Employee results (${results.length})`], ["journal", "Journal preview"], ["exceptions", "Exceptions"]].map(([key, label]) => (
            <button key={key} onClick={() => setTab(key)} className={cn("border-b-2 px-4 py-3 text-sm font-medium", tab === key ? "border-emerald-600 text-emerald-700" : "border-transparent text-slate-500 hover:text-slate-800")}>{label}</button>
          ))}
        </div>

        {tab === "results" ? (
          <div className="overflow-x-auto">
            <table className={table}>
              <thead>
                <tr>
                  <th className={th}>Employee</th>
                  <th className={th}>Department</th>
                  <th className={`${th} text-right`}>Basic</th>
                  <th className={`${th} text-right`}>Gross</th>
                  <th className={`${th} text-right`}>PAYE</th>
                  <th className={`${th} text-right`}>Pension</th>
                  <th className={`${th} text-right`}>Deductions</th>
                  <th className={`${th} text-right`}>Net pay</th>
                  <th className={th}>Flags</th>
                </tr>
              </thead>
              <tbody>
                {results.length === 0 ? (
                  <tr><td className={td} colSpan={9}>Calculate the run to produce employee results.</td></tr>
                ) : results.map((result) => (
                  <tr key={result.id} className="cursor-pointer hover:bg-slate-50" onClick={() => setDetail(result)}>
                    <td className={td}><span className="font-medium text-slate-900">{result.employee.full_name}</span><div className="text-xs text-slate-500">{result.employee.employee_number}</div></td>
                    <td className={td}>{result.employee.department ?? "—"}</td>
                    <td className={`${td} text-right tabular-nums`}>{money(result.basic_salary)}</td>
                    <td className={`${td} text-right tabular-nums`}>{money(result.gross_earnings)}</td>
                    <td className={`${td} text-right tabular-nums`}>{money(result.paye)}</td>
                    <td className={`${td} text-right tabular-nums`}>{money(result.employee_pension)}</td>
                    <td className={`${td} text-right tabular-nums`}>{money(result.total_deductions)}</td>
                    <td className={`${td} text-right font-semibold tabular-nums`}>{money(result.net_pay)}</td>
                    <td className={td}>
                      {result.warnings?.length ? <span className="rounded-full bg-amber-50 px-2 py-0.5 text-[10px] font-semibold text-amber-700 ring-1 ring-amber-200">{result.warnings.length} warning</span> : <span className="text-xs text-slate-400">Clean</span>}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        ) : null}

        {tab === "journal" ? (
          <div>
            {!preview ? <div className="p-5"><Loading label="Building journal preview" /></div> : (
              <>
                <div className="flex flex-wrap items-center justify-between gap-3 border-b border-slate-100 px-5 py-3 text-sm">
                  <span className={cn(badgeBase, preview.balanced ? "bg-emerald-50 text-emerald-700 ring-1 ring-emerald-200" : "bg-rose-50 text-rose-700 ring-1 ring-rose-200")}>
                    {preview.balanced ? "Double entry balanced" : "Journal does not balance"}
                  </span>
                  <span className="text-xs text-slate-500">Debit {money(preview.total_debit)} · Credit {money(preview.total_credit)}</span>
                </div>
                <div className="max-h-[540px] overflow-auto">
                  <table className={table}>
                    <thead className="sticky top-0"><tr><th className={th}>Account</th><th className={th}>Description</th><th className={th}>Analysis</th><th className={`${th} text-right`}>Debit</th><th className={`${th} text-right`}>Credit</th></tr></thead>
                    <tbody>
                      {preview.lines.map((line, index) => (
                        <tr key={index}>
                          <td className={td}><div className="font-medium text-slate-800">{line.account_code}</div><div className="text-xs text-slate-500">{line.account_name}</div></td>
                          <td className={td}><div className="max-w-md truncate text-sm">{line.description}</div>{line.allocation_percentage < 100 ? <span className="text-[10px] font-semibold text-indigo-600">{line.allocation_percentage}% allocation</span> : null}</td>
                          <td className={td}><span className="text-xs text-slate-500">{Object.keys(line.assignments ?? {}).length} dimension{Object.keys(line.assignments ?? {}).length === 1 ? "" : "s"}</span></td>
                          <td className={`${td} text-right tabular-nums`}>{Number(line.debit) > 0 ? money(line.debit) : "—"}</td>
                          <td className={`${td} text-right tabular-nums`}>{Number(line.credit) > 0 ? money(line.credit) : "—"}</td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              </>
            )}
          </div>
        ) : null}

        {tab === "exceptions" ? (
          <div className="p-5">
            {run.exception_count === 0 && results.every((result) => !result.warnings?.length) ? (
              <div className="flex items-center gap-2 rounded-lg border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-800"><CheckCircle2 size={16} /> No calculation exceptions or warnings.</div>
            ) : (
              <div className="space-y-3">
                {Array.isArray(run.exceptions) && run.exceptions.map((exception: { employee_number?: string; employee_name?: string; message?: string }, index: number) => (
                  <div key={index} className="flex items-start gap-2 rounded-lg border border-rose-200 bg-rose-50 px-4 py-3 text-sm text-rose-700"><AlertTriangle size={16} className="mt-0.5" /> <span><strong>{exception.employee_name ?? exception.employee_number}</strong> — {exception.message}</span></div>
                ))}
                {results.filter((result) => result.warnings?.length).map((result) => (
                  <div key={result.id} className="rounded-lg border border-amber-200 bg-amber-50 px-4 py-3 text-sm text-amber-800">
                    <strong>{result.employee.full_name}</strong>
                    <ul className="mt-1 list-disc pl-5 text-xs">{result.warnings?.map((warning, index) => <li key={index}>{warning}</li>)}</ul>
                  </div>
                ))}
              </div>
            )}
          </div>
        ) : null}
      </div>

      <Modal open={detail !== null} onClose={() => setDetail(null)} title={detail ? `${detail.employee.full_name} — calculation breakdown` : ""} description={detail ? `${detail.employee.employee_number} · ${detail.payable_days}/${detail.period_days} payable days` : undefined} wide>
        {detail ? (
          <div className="space-y-5">
            <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
              {[["Gross", detail.gross_earnings], ["Taxable", detail.taxable_earnings], ["PAYE", detail.paye], ["Net", detail.net_pay]].map(([label, value]) => (
                <div key={label} className="rounded-lg border border-slate-100 bg-slate-50 p-3"><p className="text-[10px] font-semibold uppercase tracking-wide text-slate-500">{label}</p><p className="mt-1 font-semibold tabular-nums">{money(value)}</p></div>
              ))}
            </div>
            <div className="grid gap-4 md:grid-cols-2">
              <div>
                <h3 className="mb-2 text-xs font-semibold uppercase tracking-wide text-slate-500">Earnings</h3>
                <table className={table}><tbody>{detail.breakdown?.earnings?.map((earning) => <tr key={earning.code}><td className={td}>{earning.name}</td><td className={`${td} text-right tabular-nums`}>{money(earning.amount)}</td></tr>)}</tbody></table>
              </div>
              <div>
                <h3 className="mb-2 text-xs font-semibold uppercase tracking-wide text-slate-500">Deductions</h3>
                <table className={table}><tbody>{detail.breakdown?.deductions?.map((deduction) => <tr key={deduction.code}><td className={td}>{deduction.name}{deduction.statutory ? <span className="ml-1 text-[10px] text-emerald-600">statutory</span> : null}</td><td className={`${td} text-right tabular-nums`}>{money(deduction.amount)}</td></tr>)}</tbody></table>
              </div>
            </div>
            <div className="rounded-lg bg-slate-50 p-4 text-xs text-slate-600">
              <p>Statutory pension base: <strong>{money(String(detail.breakdown?.statutory?.pension_base ?? "0"))}</strong> · PAYE base: <strong>{money(String(detail.breakdown?.statutory?.paye_base ?? "0"))}</strong></p>
              <p className="mt-1">Employer pension: <strong>{money(detail.employer_pension)}</strong> · Employer cost: <strong>{money(detail.employer_cost)}</strong></p>
            </div>
          </div>
        ) : null}
      </Modal>
    </div>
  );
}
