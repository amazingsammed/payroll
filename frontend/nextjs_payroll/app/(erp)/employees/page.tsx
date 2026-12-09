"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, EmptyState, Modal, PageHeader, Pagination, Panel, StatusBadge } from "@/components/ui";
import { api, apiData, queryString } from "@/lib/api";
import { date, money, titleCase } from "@/lib/format";
import type { Employee, Paginated } from "@/lib/types";
import { buttonPrimary, buttonSecondary, input, label, table, td, th } from "@/lib/ui";
import { Plus, Search } from "lucide-react";
import Link from "next/link";
import { useCallback, useEffect, useState } from "react";

type Meta = {
  departments: { id: number; name: string }[];
  branches: { id: number; name: string }[];
  job_grades: { id: number; name: string }[];
  payroll_groups: { id: number; name: string }[];
};

const emptyForm = {
  employee_number: "",
  first_name: "",
  last_name: "",
  email: "",
  phone: "",
  employment_date: new Date().toISOString().slice(0, 10),
  employment_type: "permanent",
  employee_category: "junior",
  department_id: "",
  branch_id: "",
  job_grade_id: "",
  payroll_group_id: "",
  job_title: "",
  tin: "",
  ssnit_number: "",
  bank_name: "",
  bank_account_name: "",
  bank_account_number: "",
  basic_salary: "",
};

export default function EmployeesPage() {
  const { can } = useAuth();
  const [rows, setRows] = useState<Employee[]>([]);
  const [meta, setMeta] = useState<Meta | null>(null);
  const [search, setSearch] = useState("");
  const [department, setDepartment] = useState("");
  const [status, setStatus] = useState("");
  const [page, setPage] = useState(1);
  const [pagination, setPagination] = useState({ lastPage: 1, total: 0 });
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [open, setOpen] = useState(false);
  const [form, setForm] = useState(emptyForm);
  const [saving, setSaving] = useState(false);
  const [formError, setFormError] = useState<string | null>(null);

  const load = useCallback(() => {
    setLoading(true);
    const query = queryString({ search, department_id: department, employment_status: status, page, per_page: 20 });
    api<Paginated<Employee>>(`/employees${query}`)
      .then((response) => {
        setRows(response.data);
        setPagination({ lastPage: response.last_page, total: response.total });
      })
      .catch((exception) => setError(exception.message))
      .finally(() => setLoading(false));
  }, [search, department, status, page]);

  useEffect(() => {
    const timer = setTimeout(load, 250);
    return () => clearTimeout(timer);
  }, [load]);

  useEffect(() => {
    apiData<Meta>("/organization/meta").then(setMeta).catch(() => undefined);
  }, []);

  async function submit(event: React.FormEvent) {
    event.preventDefault();
    setSaving(true);
    setFormError(null);
    try {
      const payload: Record<string, unknown> = { ...form };
      ["department_id", "branch_id", "job_grade_id", "payroll_group_id"].forEach((key) => {
        if (!payload[key]) delete payload[key];
      });
      if (!payload.basic_salary) delete payload.basic_salary;
      await api("/employees", { method: "POST", body: JSON.stringify(payload) });
      setOpen(false);
      setForm(emptyForm);
      load();
    } catch (exception) {
      const typed = exception as { message: string; errors?: Record<string, string[]> };
      setFormError(typed.errors ? Object.values(typed.errors).flat().join(" ") : typed.message);
    } finally {
      setSaving(false);
    }
  }

  return (
    <div>
      <PageHeader
        eyebrow="Human resources"
        title="Employee register"
        description="A single effective-dated employee record drives compensation, statutory deductions, timesheets and self-service."
        actions={
          can("employee.create") ? (
            <button className={buttonPrimary} onClick={() => setOpen(true)}>
              <Plus size={15} /> New employee
            </button>
          ) : null
        }
      />

      <Panel>
        <div className="flex flex-wrap items-end gap-3 border-b border-slate-100 px-5 py-4">
          <div className="min-w-[240px] flex-1">
            <label className={label}>Search</label>
            <div className="relative">
              <Search size={15} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" />
              <input className={`${input} pl-9`} placeholder="Employee number, name, TIN, SSNIT…" value={search} onChange={(event) => { setSearch(event.target.value); setPage(1); }} />
            </div>
          </div>
          <div className="w-52">
            <label className={label}>Department</label>
            <select className={input} value={department} onChange={(event) => { setDepartment(event.target.value); setPage(1); }}>
              <option value="">All departments</option>
              {meta?.departments.map((item) => <option key={item.id} value={item.id}>{item.name}</option>)}
            </select>
          </div>
          <div className="w-44">
            <label className={label}>Status</label>
            <select className={input} value={status} onChange={(event) => { setStatus(event.target.value); setPage(1); }}>
              <option value="">All statuses</option>
              {["active", "confirmed", "probation", "on_leave", "suspended", "resigned", "terminated", "retired"].map((item) => (
                <option key={item} value={item}>{titleCase(item)}</option>
              ))}
            </select>
          </div>
        </div>

        {error ? <div className="p-5"><ErrorBanner message={error} /></div> : null}

        <div className="overflow-x-auto">
          <table className={table}>
            <thead>
              <tr>
                <th className={th}>Employee</th>
                <th className={th}>Job / Grade</th>
                <th className={th}>Department</th>
                <th className={th}>Branch</th>
                <th className={th}>Status</th>
                <th className={`${th} text-right`}>Basic salary</th>
                <th className={th}>Hired</th>
              </tr>
            </thead>
            <tbody>
              {loading ? (
                <tr><td className={td} colSpan={7}>Loading employees…</td></tr>
              ) : rows.length === 0 ? (
                <tr><td className={td} colSpan={7}><EmptyState title="No employees found" description="Adjust the filters or add your first employee." /></td></tr>
              ) : (
                rows.map((employee) => (
                  <tr key={employee.id} className="hover:bg-slate-50">
                    <td className={td}>
                      <Link href={`/employees/${employee.id}`} className="font-semibold text-slate-900 hover:text-emerald-700">{employee.full_name}</Link>
                      <div className="text-xs text-slate-500">{employee.employee_number}{employee.email ? ` · ${employee.email}` : ""}</div>
                    </td>
                    <td className={td}>
                      <div className="text-sm text-slate-800">{employee.employment.job_title ?? employee.employment.position?.title ?? "—"}</div>
                      <div className="text-xs text-slate-500">{employee.employment.grade?.name ?? "No grade"}{employee.employment.step ? ` · Step ${employee.employment.step.step_number}` : ""}</div>
                    </td>
                    <td className={td}>{employee.employment.department?.name ?? "—"}</td>
                    <td className={td}>{employee.employment.branch?.name ?? "—"}</td>
                    <td className={td}><StatusBadge status={employee.employment.status} /></td>
                    <td className={`${td} text-right tabular-nums`}>{employee.current_salary ? money(employee.current_salary.basic_salary, employee.current_salary.currency) : "Restricted"}</td>
                    <td className={td}>{date(employee.employment.date)}</td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>

      <Modal open={open} onClose={() => setOpen(false)} title="Register employee" description="Create the employee record and opening effective-dated salary." wide footer={
        <>
          <button className={buttonSecondary} onClick={() => setOpen(false)} type="button">Cancel</button>
          <button className={buttonPrimary} form="employee-form" disabled={saving} type="submit">{saving ? "Saving…" : "Create employee"}</button>
        </>
      }>
        <form id="employee-form" onSubmit={submit} className="space-y-5">
          {formError ? <ErrorBanner message={formError} /> : null}
          <div className="grid gap-4 sm:grid-cols-3">
            <Field label="Employee number"><input className={input} required value={form.employee_number} onChange={(e) => setForm({ ...form, employee_number: e.target.value })} /></Field>
            <Field label="First name"><input className={input} required value={form.first_name} onChange={(e) => setForm({ ...form, first_name: e.target.value })} /></Field>
            <Field label="Last name"><input className={input} required value={form.last_name} onChange={(e) => setForm({ ...form, last_name: e.target.value })} /></Field>
            <Field label="Email"><input className={input} type="email" value={form.email} onChange={(e) => setForm({ ...form, email: e.target.value })} /></Field>
            <Field label="Phone"><input className={input} value={form.phone} onChange={(e) => setForm({ ...form, phone: e.target.value })} /></Field>
            <Field label="Employment date"><input className={input} type="date" required value={form.employment_date} onChange={(e) => setForm({ ...form, employment_date: e.target.value })} /></Field>
            <Field label="Employment type">
              <select className={input} value={form.employment_type} onChange={(e) => setForm({ ...form, employment_type: e.target.value })}>
                {["permanent", "contract", "temporary", "casual", "intern", "consultant"].map((item) => <option key={item} value={item}>{titleCase(item)}</option>)}
              </select>
            </Field>
            <Field label="Employee category">
              <select className={input} value={form.employee_category} onChange={(e) => setForm({ ...form, employee_category: e.target.value })}>
                {["junior", "senior", "management", "executive", "casual", "general"].map((item) => <option key={item} value={item}>{titleCase(item)}</option>)}
              </select>
            </Field>
            <Field label="Job title"><input className={input} value={form.job_title} onChange={(e) => setForm({ ...form, job_title: e.target.value })} /></Field>
            <Field label="Department">
              <select className={input} value={form.department_id} onChange={(e) => setForm({ ...form, department_id: e.target.value })}>
                <option value="">Select…</option>
                {meta?.departments.map((item) => <option key={item.id} value={item.id}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Branch">
              <select className={input} value={form.branch_id} onChange={(e) => setForm({ ...form, branch_id: e.target.value })}>
                <option value="">Select…</option>
                {meta?.branches.map((item) => <option key={item.id} value={item.id}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Grade">
              <select className={input} value={form.job_grade_id} onChange={(e) => setForm({ ...form, job_grade_id: e.target.value })}>
                <option value="">Select…</option>
                {meta?.job_grades?.map((item) => <option key={item.id} value={item.id}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Payroll group">
              <select className={input} value={form.payroll_group_id} onChange={(e) => setForm({ ...form, payroll_group_id: e.target.value })}>
                <option value="">Select…</option>
                {meta?.payroll_groups.map((item) => <option key={item.id} value={item.id}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Basic salary (GHS)"><input className={input} type="number" step="0.01" min="0" value={form.basic_salary} onChange={(e) => setForm({ ...form, basic_salary: e.target.value })} /></Field>
            <Field label="TIN"><input className={input} value={form.tin} onChange={(e) => setForm({ ...form, tin: e.target.value })} /></Field>
            <Field label="SSNIT number"><input className={input} value={form.ssnit_number} onChange={(e) => setForm({ ...form, ssnit_number: e.target.value })} /></Field>
            <Field label="Bank"><input className={input} value={form.bank_name} onChange={(e) => setForm({ ...form, bank_name: e.target.value })} /></Field>
            <Field label="Account name"><input className={input} value={form.bank_account_name} onChange={(e) => setForm({ ...form, bank_account_name: e.target.value })} /></Field>
            <Field label="Account number"><input className={input} value={form.bank_account_number} onChange={(e) => setForm({ ...form, bank_account_number: e.target.value })} /></Field>
          </div>
        </form>
      </Modal>
    </div>
  );
}

function Field({ label: fieldLabel, children }: { label: string; children: React.ReactNode }) {
  return (
    <div>
      <label className={label}>{fieldLabel}</label>
      {children}
    </div>
  );
}
