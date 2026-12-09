"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, Modal, PageHeader, Pagination, Panel, StatCard, StatusBadge } from "@/components/ui";
import { DataTable, type DataTableColumn } from "@/components/ui/data-table";
import { api, apiData } from "@/lib/api";
import { date, money, titleCase } from "@/lib/format";
import type { Paginated, PayrollRun } from "@/lib/types";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { Plus, Wallet } from "lucide-react";
import Link from "next/link";
import { useEffect, useState } from "react";

type Meta = {
  payroll_groups: { id: number; name: string; code: string }[];
  payroll_periods: { id: number; code: string; payroll_group_id: number; status: string; payment_date: string }[];
  statutory_rule_sets?: { id: number; code: string; name: string }[];
};

export default function PayrollPage() {
  const { can } = useAuth();
  const [runs, setRuns] = useState<PayrollRun[]>([]);
  const [meta, setMeta] = useState<Meta | null>(null);
  const [page, setPage] = useState(1);
  const [pagination, setPagination] = useState({ lastPage: 1, total: 0 });
  const [error, setError] = useState<string | null>(null);
  const [open, setOpen] = useState(false);
  const [saving, setSaving] = useState(false);
  const [form, setForm] = useState({ payroll_group_id: "", payroll_period_id: "", type: "regular", notes: "" });

  function load() {
    api<Paginated<PayrollRun>>(`/payroll-runs?page=${page}`)
      .then((response) => {
        setRuns(response.data);
        setPagination({ lastPage: response.last_page, total: response.total });
      })
      .catch((exception) => setError(exception.message));
  }

  useEffect(load, [page]);
  useEffect(() => {
    Promise.all([apiData<Meta>("/business/meta"), apiData<{ id: number; code: string; name: string }[]>("/statutory/rule-sets").catch(() => [])])
      .then(([metaData, ruleSets]) => setMeta({ ...metaData, statutory_rule_sets: ruleSets }))
      .catch(() => undefined);
  }, []);

  const periods = meta?.payroll_periods.filter((period) => String(period.payroll_group_id) === form.payroll_group_id) ?? [];

  async function createRun(event: React.FormEvent) {
    event.preventDefault();
    setSaving(true);
    setError(null);
    try {
      await api("/payroll-runs", { method: "POST", body: JSON.stringify(form) });
      setOpen(false);
      setForm({ payroll_group_id: "", payroll_period_id: "", type: "regular", notes: "" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  const latest = runs[0];

  const columns: DataTableColumn<PayrollRun>[] = [
    {
      key: "run",
      header: "Run",
      sortValue: (run) => run.run_number,
      cell: (run) => (
        <div>
          <Link href={`/payroll/${run.id}`} className="font-semibold text-slate-900 hover:text-emerald-700">{run.run_number}</Link>
          <div className="text-xs text-slate-500">{titleCase(run.type)}</div>
        </div>
      ),
    },
    { key: "period", header: "Period", cell: (run) => <>{run.period?.code}<div className="text-xs text-slate-500">{date(run.period?.payment_date)}</div></> },
    { key: "group", header: "Group", cell: (run) => run.payroll_group?.name },
    { key: "status", header: "Status", cell: (run) => <StatusBadge status={run.status} /> },
    { key: "employees", header: "Employees", headerClassName: "text-right", className: "text-right tabular-nums", cell: (run) => run.employee_count, sortValue: (run) => run.employee_count },
    { key: "gross", header: "Gross", headerClassName: "text-right", className: "text-right tabular-nums", cell: (run) => money(run.totals.gross), sortValue: (run) => Number(run.totals.gross) },
    { key: "net", header: "Net", headerClassName: "text-right", className: "text-right tabular-nums", cell: (run) => money(run.totals.net_pay), sortValue: (run) => Number(run.totals.net_pay) },
    { key: "journal", header: "Journal", cell: (run) => run.journal ? <StatusBadge status={run.journal.status} /> : <span className="text-xs text-slate-400">Not generated</span> },
  ];

  return (
    <div>
      <PageHeader
        eyebrow="Payroll processing"
        title="Payroll runs"
        description="Calculate, validate, approve and post payroll. Posted runs are immutable and corrections use controlled reversal."
        actions={
          can("payroll.calculate") ? (
            <button className={buttonPrimary} onClick={() => setOpen(true)}><Plus size={15} /> New payroll run</button>
          ) : null
        }
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      {latest ? (
        <div className="mb-5 grid gap-4 sm:grid-cols-2 xl:grid-cols-4">
          <StatCard label="Latest gross" value={money(latest.totals.gross)} hint={`${latest.run_number} · ${latest.employee_count} employees`} icon={<Wallet size={16} />} />
          <StatCard label="Net payable" value={money(latest.totals.net_pay)} hint="After PAYE, pension and deductions" tone="positive" />
          <StatCard label="PAYE" value={money(latest.totals.paye)} hint="GRA monthly liability" tone="warning" />
          <StatCard label="Employer cost" value={money(latest.totals.employer_cost)} hint="Including employer pension" />
        </div>
      ) : null}

      <Panel title="Run history" subtitle="Payroll group and period control the employee population and statutory schedule">
        <DataTable
          columns={columns}
          data={runs}
          getRowId={(run) => run.id}
          searchText={(run) => `${run.run_number} ${run.period?.code ?? ""} ${run.payroll_group?.name ?? ""} ${run.status}`}
          searchPlaceholder="Search run, period or group…"
          emptyMessage="No payroll runs yet. Create one to begin."
          showPagination={false}
        />
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>

      <Modal open={open} onClose={() => setOpen(false)} title="Create payroll run" description="A regular run for the same group and period is blocked unless explicitly forced." footer={
        <>
          <button className={buttonSecondary} onClick={() => setOpen(false)}>Cancel</button>
          <button className={buttonPrimary} form="run-form" disabled={saving}>{saving ? "Creating…" : "Create run"}</button>
        </>
      }>
        <form id="run-form" onSubmit={createRun} className="space-y-4">
          <div>
            <label className={label}>Payroll group</label>
            <select className={input} required value={form.payroll_group_id} onChange={(event) => setForm({ ...form, payroll_group_id: event.target.value, payroll_period_id: "" })}>
              <option value="">Select group…</option>
              {meta?.payroll_groups.map((group) => <option key={group.id} value={group.id}>{group.name} ({group.code})</option>)}
            </select>
          </div>
          <div>
            <label className={label}>Payroll period</label>
            <select className={input} required value={form.payroll_period_id} onChange={(event) => setForm({ ...form, payroll_period_id: event.target.value })}>
              <option value="">Select period…</option>
              {periods.map((period) => <option key={period.id} value={period.id} disabled={period.status === "closed"}>{period.code} · pay {date(period.payment_date)}</option>)}
            </select>
          </div>
          <div>
            <label className={label}>Run type</label>
            <select className={input} value={form.type} onChange={(event) => setForm({ ...form, type: event.target.value })}>
              {["regular", "off_cycle", "bonus", "final_settlement", "correction"].map((type) => <option key={type} value={type}>{titleCase(type)}</option>)}
            </select>
          </div>
          <div><label className={label}>Notes</label><textarea className={input} rows={3} value={form.notes} onChange={(event) => setForm({ ...form, notes: event.target.value })} /></div>
        </form>
      </Modal>
    </div>
  );
}
