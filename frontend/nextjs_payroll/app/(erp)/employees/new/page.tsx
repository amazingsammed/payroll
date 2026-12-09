"use client";

import { ErrorBanner, Loading, PageHeader, Panel } from "@/components/ui";
import { apiData } from "@/lib/api";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { useEffect, useMemo, useState } from "react";

type Dimension = { id: number; code: string; name: string; metadata?: Record<string, unknown> | null };
type AnalysisCode = { id: number; code: string; name: string; dimensions: Dimension[] };
type SalaryStep = { number: number; monthly_basic: number };
type SalaryGrade = { id: number; code: string; name: string; steps: SalaryStep[]; minimum_basic: number; maximum_basic: number };
type Meta = {
  analysis_codes: AnalysisCode[];
  salary_grades: SalaryGrade[];
  payroll_groups: { id: number; name: string }[];
  departments: { id: number; code: string; name: string }[];
  branches: { id: number; code: string; name: string }[];
};

const initialForm = {
  employee_number: "",
  first_name: "",
  middle_name: "",
  last_name: "",
  email: "",
  phone: "",
  gender: "",
  marital_status: "",
  number_of_children: "",
  section: "",
  rank_class: "",
  nationality: "Ghanaian",
  residential_address: "",
  employment_date: new Date().toISOString().slice(0, 10),
  confirmation_date: "",
  exit_date: "",
  employment_status: "active",
  employment_type: "permanent",
  contract_type: "indefinite",
  employee_category: "junior",
  department_code: "",
  branch_code: "",
  job_title: "",
  salary_grade_id: "",
  salary_step: "",
  payroll_group_id: "",
  tin: "",
  ssnit_number: "",
  bank_name: "",
  bank_account_name: "",
  bank_account_number: "",
  payment_method: "bank",
};

export default function NewEmployeePage() {
  const router = useRouter();
  const [meta, setMeta] = useState<Meta | null>(null);
  const [form, setForm] = useState(initialForm);
  const [error, setError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);

  useEffect(() => {
    apiData<Meta>("/business/meta").then(setMeta).catch((exception) => setError(exception.message));
  }, []);

  const codes = useMemo(() => new Map((meta?.analysis_codes ?? []).map((code) => [code.code, code])), [meta]);
  const options = (code: string): Dimension[] => codes.get(code)?.dimensions ?? [];
  const selectedGrade = meta?.salary_grades.find((grade) => String(grade.id) === form.salary_grade_id);

  function set<K extends keyof typeof initialForm>(key: K, value: (typeof initialForm)[K]) {
    setForm((current) => ({ ...current, [key]: value }));
  }

  function chooseGrade(value: string) {
    const grade = meta?.salary_grades.find((item) => String(item.id) === value);
    setForm((current) => ({ ...current, salary_grade_id: value, salary_step: grade?.steps[0] ? String(grade.steps[0].number) : "" }));
  }

  async function submit(event: React.FormEvent) {
    event.preventDefault();
    setSaving(true);
    setError(null);
    try {
      const department = options("department").find((item) => item.code === form.department_code);
      const branch = options("branch").find((item) => item.code === form.branch_code);
      const departmentId = (department?.metadata?.department_id as number | undefined) ?? meta?.departments.find((item) => item.code === form.department_code)?.id;
      const branchId = (branch?.metadata?.branch_id as number | undefined) ?? meta?.branches.find((item) => item.code === form.branch_code)?.id;

      const payload: Record<string, unknown> = {
        ...form,
        department_id: departmentId ?? null,
        branch_id: branchId ?? null,
        salary_grade_id: form.salary_grade_id ? Number(form.salary_grade_id) : null,
        salary_step: form.salary_step ? Number(form.salary_step) : null,
        payroll_group_id: form.payroll_group_id ? Number(form.payroll_group_id) : null,
      };
      delete payload.department_code;
      delete payload.branch_code;
      Object.entries(payload).forEach(([key, value]) => {
        if (value === "" || value === null) delete payload[key];
      });

      const employee = await apiData<{ id: number }>("/employees", { method: "POST", body: JSON.stringify(payload) });
      router.push(`/employees/${employee.id}`);
    } catch (exception) {
      const typed = exception as { message: string; errors?: Record<string, string[]> };
      setError(typed.errors ? Object.values(typed.errors).flat().join(" ") : typed.message);
    } finally {
      setSaving(false);
    }
  }

  if (!meta) return error ? <ErrorBanner message={error} /> : <Loading label="Loading form options" />;

  return (
    <div>
      <PageHeader
        eyebrow="Human resources"
        title="Register employee"
        description="Create the employee record, businessal placement and opening salary from the configured lookup lists."
        actions={<Link href="/employees" className={buttonSecondary}>Back to employees</Link>}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <form onSubmit={submit} className="space-y-5">
        <Panel title="Personal details">
          <div className="grid gap-4 p-5 sm:grid-cols-2 lg:grid-cols-3">
            <Field label="Employee number"><input className={input} required value={form.employee_number} onChange={(event) => set("employee_number", event.target.value)} /></Field>
            <Field label="First name"><input className={input} required value={form.first_name} onChange={(event) => set("first_name", event.target.value)} /></Field>
            <Field label="Middle name"><input className={input} value={form.middle_name} onChange={(event) => set("middle_name", event.target.value)} /></Field>
            <Field label="Last name"><input className={input} required value={form.last_name} onChange={(event) => set("last_name", event.target.value)} /></Field>
            <Field label="Email"><input className={input} type="email" value={form.email} onChange={(event) => set("email", event.target.value)} /></Field>
            <Field label="Phone"><input className={input} value={form.phone} onChange={(event) => set("phone", event.target.value)} /></Field>
            <Field label="Gender">
              <select className={input} value={form.gender} onChange={(event) => set("gender", event.target.value)}>
                <option value="">Select…</option>
                {options("gender").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Marital status">
              <select className={input} value={form.marital_status} onChange={(event) => set("marital_status", event.target.value)}>
                <option value="">Select…</option>
                {options("marital_status").map((item) => <option key={item.id} value={item.name}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Number of children"><input className={input} type="number" min={0} max={50} value={form.number_of_children} onChange={(event) => set("number_of_children", event.target.value)} /></Field>
            <Field label="Nationality"><input className={input} value={form.nationality} onChange={(event) => set("nationality", event.target.value)} /></Field>
            <Field label="Residential address"><input className={input} value={form.residential_address} onChange={(event) => set("residential_address", event.target.value)} /></Field>
          </div>
        </Panel>

        <Panel title="Employment and business">
          <div className="grid gap-4 p-5 sm:grid-cols-2 lg:grid-cols-3">
            <Field label="Date engaged"><input className={input} type="date" required value={form.employment_date} onChange={(event) => set("employment_date", event.target.value)} /></Field>
            <Field label="Date confirmed"><input className={input} type="date" value={form.confirmation_date} onChange={(event) => set("confirmation_date", event.target.value)} /></Field>
            <Field label="Date terminated"><input className={input} type="date" value={form.exit_date} onChange={(event) => set("exit_date", event.target.value)} /></Field>
            <Field label="Section">
              <select className={input} value={form.section} onChange={(event) => set("section", event.target.value)}>
                <option value="">Select…</option>
                {options("section").map((item) => <option key={item.id} value={item.name}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Rank / class">
              <select className={input} value={form.rank_class} onChange={(event) => set("rank_class", event.target.value)}>
                <option value="">Select…</option>
                {options("rank_class").map((item) => <option key={item.id} value={item.name}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Employment status">
              <select className={input} value={form.employment_status} onChange={(event) => set("employment_status", event.target.value)}>
                {options("employment_status").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Employment type">
              <select className={input} value={form.employment_type} onChange={(event) => set("employment_type", event.target.value)}>
                {options("employee_type").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Employee category">
              <select className={input} value={form.employee_category} onChange={(event) => set("employee_category", event.target.value)}>
                {options("employee_category").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Contract type">
              <select className={input} value={form.contract_type} onChange={(event) => set("contract_type", event.target.value)}>
                {options("contract_type").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Job title"><input className={input} value={form.job_title} onChange={(event) => set("job_title", event.target.value)} /></Field>
            <Field label="Department">
              <select className={input} value={form.department_code} onChange={(event) => set("department_code", event.target.value)}>
                <option value="">Select…</option>
                {options("department").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Branch">
              <select className={input} value={form.branch_code} onChange={(event) => set("branch_code", event.target.value)}>
                <option value="">Select…</option>
                {options("branch").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Payroll group">
              <select className={input} value={form.payroll_group_id} onChange={(event) => set("payroll_group_id", event.target.value)}>
                <option value="">Select…</option>
                {meta.payroll_groups.map((item) => <option key={item.id} value={item.id}>{item.name}</option>)}
              </select>
            </Field>
          </div>
        </Panel>

        <Panel title="Opening salary">
          <div className="grid gap-4 p-5 sm:grid-cols-2 lg:grid-cols-3">
            <Field label="Salary grade">
              <select className={input} value={form.salary_grade_id} onChange={(event) => chooseGrade(event.target.value)}>
                <option value="">Select…</option>
                {meta.salary_grades.map((grade) => <option key={grade.id} value={grade.id}>{grade.code} · {grade.name}</option>)}
              </select>
            </Field>
            <Field label="Salary step">
              <select className={input} value={form.salary_step} onChange={(event) => set("salary_step", event.target.value)} disabled={!selectedGrade}>
                <option value="">Select…</option>
                {(selectedGrade?.steps ?? []).map((step) => <option key={step.number} value={step.number}>Step {step.number} · {step.monthly_basic}</option>)}
              </select>
            </Field>
          </div>
        </Panel>

        <Panel title="Statutory and banking">
          <div className="grid gap-4 p-5 sm:grid-cols-2 lg:grid-cols-3">
            <Field label="TIN"><input className={input} value={form.tin} onChange={(event) => set("tin", event.target.value)} /></Field>
            <Field label="SSNIT number"><input className={input} value={form.ssnit_number} onChange={(event) => set("ssnit_number", event.target.value)} /></Field>
            <Field label="Payment method">
              <select className={input} value={form.payment_method} onChange={(event) => set("payment_method", event.target.value)}>
                {options("payment_method").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Bank">
              <select className={input} value={form.bank_name} onChange={(event) => set("bank_name", event.target.value)}>
                <option value="">Select…</option>
                {options("bank").map((item) => <option key={item.id} value={item.name}>{item.name}</option>)}
              </select>
            </Field>
            <Field label="Account name"><input className={input} value={form.bank_account_name} onChange={(event) => set("bank_account_name", event.target.value)} /></Field>
            <Field label="Account number"><input className={input} value={form.bank_account_number} onChange={(event) => set("bank_account_number", event.target.value)} /></Field>
          </div>
        </Panel>

        <div className="flex justify-end gap-3">
          <Link href="/employees" className={buttonSecondary}>Cancel</Link>
          <button className={buttonPrimary} disabled={saving} type="submit">{saving ? "Saving…" : "Create employee"}</button>
        </div>
      </form>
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
