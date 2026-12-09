"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, Modal, PageHeader, Pagination, Panel, StatusBadge } from "@/components/ui";
import { api, apiData, apiPage } from "@/lib/api";
import { money } from "@/lib/format";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import { Plus } from "lucide-react";
import { useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type InputRow = { id: number; employee?: { full_name: string; employee_number: string }; period?: { code: string }; component_type: string; component_id: number; amount: string; description?: string; status: string; source: string };
type Meta = { payroll_periods: { id: number; code: string }[] };
type EmployeeOption = { id: number; employee_number: string; full_name: string };
type Component = { id: number; name: string; code: string };

export default function PayrollInputsPage() {
  const { can } = useAuth();
  const [rows, setRows] = useState<InputRow[]>([]);
  const [meta, setMeta] = useState<Meta | null>(null);
  const [employees, setEmployees] = useState<EmployeeOption[]>([]);
  const [earnings, setEarnings] = useState<Component[]>([]);
  const [deductions, setDeductions] = useState<Component[]>([]);
  const [page, setPage] = useState(1);
  const [pagination, setPagination] = useState({ lastPage: 1, total: 0 });
  const [open, setOpen] = useState(false);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [form, setForm] = useState({ payroll_period_id: "", employee_id: "", component_type: "earning", component_id: "", amount: "", description: "" });

  function load() {
    apiPage<InputRow>(`/payroll-inputs?page=${page}`)
      .then((data) => { setRows(data.data); setPagination({ lastPage: data.lastPage, total: data.total }); })
      .catch((exception) => setError(exception.message));
  }

  useEffect(load, [page]);
  useEffect(() => {
    apiData<Meta>("/organization/meta").then(setMeta).catch(() => undefined);
    apiPage<EmployeeOption>("/employees?per_page=200").then((data) => setEmployees(data.data)).catch(() => undefined);
    apiData<Component[]>("/earning-types?active_only=1").then(setEarnings).catch(() => undefined);
    apiData<Component[]>("/deduction-types?active_only=1").then(setDeductions).catch(() => undefined);
  }, []);

  async function create(event: React.FormEvent) {
    event.preventDefault();
    setSaving(true);
    try {
      await api("/payroll-inputs", { method: "POST", body: JSON.stringify({ ...form, approve: true }) });
      setOpen(false);
      load();
    } catch (exception) {
      setError((exception as Error).message);
    } finally {
      setSaving(false);
    }
  }

  async function approve(id: number) {
    try {
      await api(`/payroll-inputs/${id}/approve`, { method: "POST" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  const components = form.component_type === "earning" ? earnings : deductions;

  return (
    <div>
      <PageHeader
        eyebrow="Payroll gathering"
        title="Payroll inputs"
        description="One-time allowances, bonuses, commissions, deductions and arrears. Only approved inputs enter the payroll calculation."
        actions={<button className={buttonPrimary} onClick={() => setOpen(true)}><Plus size={15} /> Add input</button>}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <Panel title="Submitted inputs" subtitle={`${pagination.total} records`}>
        <div className="overflow-x-auto">
          <Table>
            <TableHeader><TableRow><TableHead>Employee</TableHead><TableHead>Period</TableHead><TableHead>Type</TableHead><TableHead>Component</TableHead><TableHead className="text-right">Amount</TableHead><TableHead>Source</TableHead><TableHead>Status</TableHead><TableHead /></TableRow></TableHeader>
            <TableBody>
              {rows.length === 0 ? <TableRow><TableCell colSpan={8}>No payroll inputs.</TableCell></TableRow> : rows.map((row) => (
                <TableRow key={row.id} className="hover:bg-slate-50">
                  <TableCell>{row.employee?.full_name}<div className="text-xs text-slate-500">{row.employee?.employee_number}</div></TableCell>
                  <TableCell>{row.period?.code}</TableCell>
                  <TableCell>{row.component_type}</TableCell>
                  <TableCell>{earnings.concat(deductions).find((component) => component.id === row.component_id)?.name ?? `#${row.component_id}`}</TableCell>
                  <TableCell className="text-right tabular-nums">{money(row.amount)}</TableCell>
                  <TableCell>{row.source}</TableCell>
                  <TableCell><StatusBadge status={row.status} /></TableCell>
                  <TableCell className="text-right">{can("payroll.approve") && row.status === "pending" ? <button className={buttonSecondary} onClick={() => approve(row.id)}>Approve</button> : null}</TableCell>
                </TableRow>
              ))}
            </TableBody>
          </Table>
        </div>
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>

      <Modal open={open} onClose={() => setOpen(false)} title="Add payroll input" description="Submitted against an open payroll period; approve before calculation." footer={
        <>
          <button className={buttonSecondary} onClick={() => setOpen(false)}>Cancel</button>
          <button className={buttonPrimary} form="input-form" disabled={saving}>{saving ? "Saving…" : "Submit input"}</button>
        </>
      }>
        <form id="input-form" onSubmit={create} className="space-y-4">
          <div><label className={label}>Payroll period</label><select className={input} required value={form.payroll_period_id} onChange={(event) => setForm({ ...form, payroll_period_id: event.target.value })}><option value="">Select…</option>{meta?.payroll_periods.map((period) => <option key={period.id} value={period.id}>{period.code}</option>)}</select></div>
          <div><label className={label}>Employee</label><select className={input} required value={form.employee_id} onChange={(event) => setForm({ ...form, employee_id: event.target.value })}><option value="">Select…</option>{employees.map((employee) => <option key={employee.id} value={employee.id}>{employee.employee_number} · {employee.full_name}</option>)}</select></div>
          <div className="grid grid-cols-2 gap-4">
            <div><label className={label}>Component type</label><select className={input} value={form.component_type} onChange={(event) => setForm({ ...form, component_type: event.target.value, component_id: "" })}><option value="earning">Earning</option><option value="deduction">Deduction</option></select></div>
            <div><label className={label}>Component</label><select className={input} required value={form.component_id} onChange={(event) => setForm({ ...form, component_id: event.target.value })}><option value="">Select…</option>{components.map((component) => <option key={component.id} value={component.id}>{component.name}</option>)}</select></div>
          </div>
          <div><label className={label}>Amount (GHS)</label><input className={input} type="number" step="0.01" required value={form.amount} onChange={(event) => setForm({ ...form, amount: event.target.value })} /></div>
          <div><label className={label}>Description</label><input className={input} value={form.description} onChange={(event) => setForm({ ...form, description: event.target.value })} /></div>
        </form>
      </Modal>
    </div>
  );
}
