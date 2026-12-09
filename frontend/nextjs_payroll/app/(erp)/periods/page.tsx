"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, Modal, PageHeader, Panel, StatusBadge } from "@/components/ui";
import { DataTable, type DataTableColumn } from "@/components/ui/data-table";
import { api, apiData } from "@/lib/api";
import { date } from "@/lib/format";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { Pencil, Plus, Trash2 } from "lucide-react";
import { useEffect, useState } from "react";

type Period = {
  id: number;
  code: string;
  name?: string | null;
  start_date: string;
  end_date: string;
  payment_date?: string | null;
  status: string;
  working_days: number;
  payroll_group_id: number;
};

type Form = { code: string; name: string; start_date: string; end_date: string; status: string };

const emptyForm: Form = { code: "", name: "", start_date: "", end_date: "", status: "open" };

export default function PeriodsPage() {
  const { can } = useAuth();
  const [periods, setPeriods] = useState<Period[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [modal, setModal] = useState<{ editing?: Period } | null>(null);
  const [form, setForm] = useState<Form>(emptyForm);
  const [saving, setSaving] = useState(false);
  const manage = can("payroll.configure");

  function load() {
    apiData<Period[]>("/payroll-periods").then(setPeriods).catch((exception) => setError(exception.message));
  }

  useEffect(() => {
    load();
  }, []);

  function open(period?: Period) {
    setForm(
      period
        ? {
            code: period.code,
            name: period.name ?? "",
            start_date: period.start_date?.slice(0, 10) ?? "",
            end_date: period.end_date?.slice(0, 10) ?? "",
            status: period.status,
          }
        : emptyForm,
    );
    setModal({ editing: period });
  }

  async function submit(event: React.FormEvent) {
    event.preventDefault();
    setSaving(true);
    setError(null);
    try {
      const editing = modal?.editing;
      await api(editing ? `/payroll-periods/${editing.id}` : "/payroll-periods", {
        method: editing ? "PUT" : "POST",
        body: JSON.stringify({ ...form, name: form.name || form.code }),
      });
      setModal(null);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function remove(period: Period) {
    if (!window.confirm(`Delete period “${period.name ?? period.code}”?`)) return;
    try {
      await api(`/payroll-periods/${period.id}`, { method: "DELETE" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  const columns: DataTableColumn<Period>[] = [
    { key: "code", header: "Code", cell: (period) => <span className="font-mono text-xs">{period.code}</span>, sortValue: (period) => period.code },
    { key: "name", header: "Name", cell: (period) => <span className="font-medium text-slate-800">{period.name ?? "—"}</span>, sortValue: (period) => period.name ?? "" },
    { key: "start", header: "Start", cell: (period) => date(period.start_date), sortValue: (period) => period.start_date },
    { key: "end", header: "End", cell: (period) => date(period.end_date), sortValue: (period) => period.end_date },
    { key: "days", header: "Working days", headerClassName: "text-right", className: "text-right tabular-nums", cell: (period) => period.working_days, sortValue: (period) => period.working_days },
    { key: "payment", header: "Payment date", cell: (period) => period.payment_date ? date(period.payment_date) : "—", sortValue: (period) => period.payment_date ?? "" },
    { key: "status", header: "Status", cell: (period) => <StatusBadge status={period.status} /> },
  ];

  return (
    <div>
      <PageHeader
        eyebrow="Payroll configuration"
        title="Payroll periods"
        description="Create the periods employees and payroll runs use. Employee item effective dates must fall inside a configured period."
        actions={manage ? <button className={buttonPrimary} onClick={() => open()}><Plus size={15} /> New period</button> : null}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <Panel title="Period register" subtitle="Code, name, start date and end date">
        <DataTable
          columns={columns}
          data={periods}
          getRowId={(period) => period.id}
          searchText={(period) => `${period.code} ${period.name ?? ""} ${period.status}`}
          searchPlaceholder="Search period code or name…"
          emptyMessage="No payroll periods created."
          pageSize={10}
          actionsHeader="Actions"
          actions={(period) => manage ? (
            <div className="flex justify-end gap-1">
              <button className="rounded-md p-1.5 text-slate-500 hover:bg-slate-100" onClick={() => open(period)} title="Edit period"><Pencil size={14} /></button>
              <button className="rounded-md p-1.5 text-rose-500 hover:bg-rose-50" onClick={() => remove(period)} title="Delete period"><Trash2 size={14} /></button>
            </div>
          ) : null}
        />
      </Panel>

      <Modal open={modal !== null} onClose={() => setModal(null)} title={modal?.editing ? "Edit payroll period" : "New payroll period"} footer={
        <>
          <button className={buttonSecondary} onClick={() => setModal(null)}>Cancel</button>
          <button className={buttonPrimary} form="period-form" disabled={saving}>{saving ? "Saving…" : "Save period"}</button>
        </>
      }>
        <form id="period-form" onSubmit={submit} className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Code</label><input className={input} required value={form.code} onChange={(event) => setForm({ ...form, code: event.target.value })} placeholder="2027-01" /></div>
            <div><label className={label}>Name</label><input className={input} required value={form.name} onChange={(event) => setForm({ ...form, name: event.target.value })} placeholder="January 2027" /></div>
            <div><label className={label}>Start date</label><input className={input} type="date" required value={form.start_date} onChange={(event) => setForm({ ...form, start_date: event.target.value })} /></div>
            <div><label className={label}>End date</label><input className={input} type="date" required value={form.end_date} onChange={(event) => setForm({ ...form, end_date: event.target.value })} /></div>
          </div>
          {modal?.editing ? (
            <div>
              <label className={label}>Status</label>
              <select className={input} value={form.status} onChange={(event) => setForm({ ...form, status: event.target.value })}>
                {["open", "data_collection", "calculated", "closed"].map((status) => <option key={status} value={status}>{status}</option>)}
              </select>
            </div>
          ) : null}
        </form>
      </Modal>
    </div>
  );
}
