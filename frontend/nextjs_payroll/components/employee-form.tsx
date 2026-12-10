"use client";

import Link from "next/link";
import { useMemo } from "react";
import { buttonPrimary, buttonSecondary, input, label } from "@/lib/ui";

export type EmployeeFormDimension = { id: number; code: string; name: string; metadata?: Record<string, unknown> | null };
export type EmployeeFormAnalysisCode = { id: number; code: string; name: string; dimensions: EmployeeFormDimension[] };
export type EmployeeFormSalaryStep = { number: number; monthly_basic: number };
export type EmployeeFormSalaryGrade = { id: number; code: string; name: string; steps: EmployeeFormSalaryStep[]; minimum_basic: number; maximum_basic: number };
export type EmployeeFormMeta = {
  analysis_codes: EmployeeFormAnalysisCode[];
  salary_grades: EmployeeFormSalaryGrade[];
  payroll_groups: { id: number; name: string }[];
  departments: { id: number; code: string; name: string }[];
  branches: { id: number; code: string; name: string }[];
  employee_categories?: { id: number; code: string; name: string; is_timesheet_based: boolean }[];
};

export type EmployeeFormValues = {
  employee_code: string;
  first_name: string;
  middle_name: string;
  last_name: string;
  date_of_birth: string;
  email: string;
  phone: string;
  gender: string;
  marital_status: string;
  number_of_children: string;
  section: string;
  rank_class: string;
  trade_union: string;
  nationality: string;
  residential_address: string;
  employment_date: string;
  confirmation_date: string;
  exit_date: string;
  employment_status: string;
  employment_type: string;
  contract_type: string;
  employee_category: string;
  department_code: string;
  branch_code: string;
  job_title: string;
  salary_grade_id: string;
  salary_step: string;
  payroll_group_id: string;
  tin: string;
  ssnit_number: string;
  bank_name: string;
  bank_account_name: string;
  bank_account_number: string;
  payment_method: string;
};

export const emptyEmployeeForm: EmployeeFormValues = {
  employee_code: "",
  first_name: "",
  middle_name: "",
  last_name: "",
  date_of_birth: "",
  email: "",
  phone: "",
  gender: "",
  marital_status: "",
  number_of_children: "0",
  section: "",
  rank_class: "",
  trade_union: "",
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

export function EmployeeForm({
  meta,
  values,
  onChange,
  onSubmit,
  submitting,
  submitLabel,
  cancelHref,
  disabledFields = [],
}: {
  meta: EmployeeFormMeta;
  values: EmployeeFormValues;
  onChange: <K extends keyof EmployeeFormValues>(key: K, value: EmployeeFormValues[K]) => void;
  onSubmit: (event: React.FormEvent) => void;
  submitting: boolean;
  submitLabel: string;
  cancelHref: string;
  disabledFields?: Array<keyof EmployeeFormValues>;
}) {
  const codes = useMemo(() => new Map(meta.analysis_codes.map((code) => [code.code, code])), [meta.analysis_codes]);
  const options = (code: string): EmployeeFormDimension[] => codes.get(code)?.dimensions ?? [];
  const selectedGrade = meta.salary_grades.find((grade) => String(grade.id) === values.salary_grade_id);
  const locked = (key: keyof EmployeeFormValues) => disabledFields.includes(key);

  function chooseGrade(value: string) {
    const grade = meta.salary_grades.find((item) => String(item.id) === value);
    onChange("salary_grade_id", value);
    onChange("salary_step", grade?.steps[0] ? String(grade.steps[0].number) : "");
  }

  return (
    <form onSubmit={onSubmit} className="space-y-5">
      <Panel title="Personal details">
        <div className="grid gap-4 p-5 sm:grid-cols-2 lg:grid-cols-3">
          <Field label="Employee code" required>
            <input className={input} required disabled={locked("employee_code")} value={values.employee_code} onChange={(event) => onChange("employee_code", event.target.value)} />
          </Field>
          <Field label="First name" required><input className={input} required value={values.first_name} onChange={(event) => onChange("first_name", event.target.value)} /></Field>
          <Field label="Middle name"><input className={input} value={values.middle_name} onChange={(event) => onChange("middle_name", event.target.value)} /></Field>
          <Field label="Last name" required><input className={input} required value={values.last_name} onChange={(event) => onChange("last_name", event.target.value)} /></Field>
          <Field label="Date of birth" required>
            <input className={input} type="date" required max={new Date().toISOString().slice(0, 10)} value={values.date_of_birth} onChange={(event) => onChange("date_of_birth", event.target.value)} />
          </Field>
          <Field label="Email" required><input className={input} type="email" required value={values.email} onChange={(event) => onChange("email", event.target.value)} /></Field>
          <Field label="Phone" required><input className={input} required value={values.phone} onChange={(event) => onChange("phone", event.target.value)} /></Field>
          <Field label="Gender" required>
            <select className={input} required value={values.gender} onChange={(event) => onChange("gender", event.target.value)}>
              <option value="">Select…</option>
              {options("gender").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
            </select>
          </Field>
          <Field label="Marital status" required>
            <select className={input} required value={values.marital_status} onChange={(event) => onChange("marital_status", event.target.value)}>
              <option value="">Select…</option>
              {options("marital_status").map((item) => <option key={item.id} value={item.name}>{item.name}</option>)}
            </select>
          </Field>
          <Field label="Number of children" required>
            <input className={input} type="number" required min={0} max={50} value={values.number_of_children} onChange={(event) => onChange("number_of_children", event.target.value)} />
          </Field>
          <Field label="Nationality" required><input className={input} required value={values.nationality} onChange={(event) => onChange("nationality", event.target.value)} /></Field>
          <Field label="Residential address" required><input className={input} required value={values.residential_address} onChange={(event) => onChange("residential_address", event.target.value)} /></Field>
        </div>
      </Panel>

      <Panel title="Employment and business">
        <div className="grid gap-4 p-5 sm:grid-cols-2 lg:grid-cols-3">
          <Field label="Date engaged" required>
            <input className={input} type="date" required disabled={locked("employment_date")} value={values.employment_date} onChange={(event) => onChange("employment_date", event.target.value)} />
          </Field>
          <Field label="Date confirmed"><input className={input} type="date" value={values.confirmation_date} onChange={(event) => onChange("confirmation_date", event.target.value)} /></Field>
          <Field label="Date terminated"><input className={input} type="date" value={values.exit_date} onChange={(event) => onChange("exit_date", event.target.value)} /></Field>
          <Field label="Section" required>
            <select className={input} required value={values.section} onChange={(event) => onChange("section", event.target.value)}>
              <option value="">Select…</option>
              {options("section").map((item) => <option key={item.id} value={item.name}>{item.name}</option>)}
            </select>
          </Field>
          <Field label="Rank / class" required>
            <select className={input} required value={values.rank_class} onChange={(event) => onChange("rank_class", event.target.value)}>
              <option value="">Select…</option>
              {options("rank_class").map((item) => <option key={item.id} value={item.name}>{item.name}</option>)}
            </select>
          </Field>
          <Field label="Trade union" required>
            <select className={input} required value={values.trade_union} onChange={(event) => onChange("trade_union", event.target.value)}>
              <option value="">Select…</option>
              {options("trade_union").map((item) => <option key={item.id} value={item.name}>{item.name}</option>)}
            </select>
          </Field>
          <Field label="Employment status" required>
            <select className={input} required value={values.employment_status} onChange={(event) => onChange("employment_status", event.target.value)}>
              {options("employment_status").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
            </select>
          </Field>
          <Field label="Employment type" required>
            <select className={input} required value={values.employment_type} onChange={(event) => onChange("employment_type", event.target.value)}>
              {options("employee_type").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
            </select>
          </Field>
          <Field label="Employee category" required>
            <select className={input} required value={values.employee_category} onChange={(event) => onChange("employee_category", event.target.value)}>
              <option value="">Select…</option>
              {(meta.employee_categories?.length
                ? meta.employee_categories
                : options("employee_category").map((item) => ({ id: item.id, code: item.code, name: item.name, is_timesheet_based: false }))
              ).map((item) => (
                <option key={item.id} value={item.code}>{item.name}{item.is_timesheet_based ? " · timesheet" : ""}</option>
              ))}
            </select>
          </Field>
          <Field label="Contract type" required>
            <select className={input} required value={values.contract_type} onChange={(event) => onChange("contract_type", event.target.value)}>
              {options("contract_type").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
            </select>
          </Field>
          <Field label="Job title" required><input className={input} required value={values.job_title} onChange={(event) => onChange("job_title", event.target.value)} /></Field>
          <Field label="Department" required>
            <select className={input} required value={values.department_code} onChange={(event) => onChange("department_code", event.target.value)}>
              <option value="">Select…</option>
              {options("department").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
            </select>
          </Field>
          <Field label="Branch" required>
            <select className={input} required value={values.branch_code} onChange={(event) => onChange("branch_code", event.target.value)}>
              <option value="">Select…</option>
              {options("branch").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
            </select>
          </Field>
          <Field label="Payroll group" required>
            <select className={input} required value={values.payroll_group_id} onChange={(event) => onChange("payroll_group_id", event.target.value)}>
              <option value="">Select…</option>
              {meta.payroll_groups.map((item) => <option key={item.id} value={item.id}>{item.name}</option>)}
            </select>
          </Field>
        </div>
      </Panel>

      <Panel title="Opening salary">
        <div className="grid gap-4 p-5 sm:grid-cols-2 lg:grid-cols-3">
          <Field label="Salary grade" required>
            <select className={input} required disabled={locked("salary_grade_id")} value={values.salary_grade_id} onChange={(event) => chooseGrade(event.target.value)}>
              <option value="">Select…</option>
              {meta.salary_grades.map((grade) => <option key={grade.id} value={grade.id}>{grade.code} · {grade.name}</option>)}
            </select>
          </Field>
          <Field label="Salary step" required>
            <select className={input} required disabled={locked("salary_step") || !selectedGrade} value={values.salary_step} onChange={(event) => onChange("salary_step", event.target.value)}>
              <option value="">Select…</option>
              {(selectedGrade?.steps ?? []).map((step) => <option key={step.number} value={step.number}>Step {step.number} · {step.monthly_basic}</option>)}
            </select>
          </Field>
        </div>
      </Panel>

      <Panel title="Statutory and banking">
        <div className="grid gap-4 p-5 sm:grid-cols-2 lg:grid-cols-3">
          <Field label="TIN" required><input className={input} required value={values.tin} onChange={(event) => onChange("tin", event.target.value)} /></Field>
          <Field label="SSNIT number" required><input className={input} required value={values.ssnit_number} onChange={(event) => onChange("ssnit_number", event.target.value)} /></Field>
          <Field label="Payment method" required>
            <select className={input} required value={values.payment_method} onChange={(event) => onChange("payment_method", event.target.value)}>
              {options("payment_method").map((item) => <option key={item.id} value={item.code}>{item.name}</option>)}
            </select>
          </Field>
          <Field label="Bank" required>
            <select className={input} required value={values.bank_name} onChange={(event) => onChange("bank_name", event.target.value)}>
              <option value="">Select…</option>
              {options("bank").map((item) => <option key={item.id} value={item.name}>{item.name}</option>)}
            </select>
          </Field>
          <Field label="Account name" required><input className={input} required value={values.bank_account_name} onChange={(event) => onChange("bank_account_name", event.target.value)} /></Field>
          <Field label="Account number" required><input className={input} required value={values.bank_account_number} onChange={(event) => onChange("bank_account_number", event.target.value)} /></Field>
        </div>
      </Panel>

      <div className="flex justify-end gap-3">
        <Link href={cancelHref} className={buttonSecondary}>Cancel</Link>
        <button className={buttonPrimary} disabled={submitting} type="submit">{submitting ? "Saving…" : submitLabel}</button>
      </div>
    </form>
  );
}

function Panel({ title, children }: { title: string; children: React.ReactNode }) {
  return (
    <section className="rounded-xl border border-slate-200 bg-white shadow-[0_1px_2px_rgba(16,24,40,0.04)]">
      <div className="border-b border-slate-100 px-5 py-4">
        <h2 className="text-sm font-semibold text-slate-900">{title}</h2>
      </div>
      {children}
    </section>
  );
}

function Field({ label: fieldLabel, required, children }: { label: string; required?: boolean; children: React.ReactNode }) {
  return (
    <div>
      <label className={label}>{fieldLabel}{required ? <span className="text-rose-500"> *</span> : null}</label>
      {children}
    </div>
  );
}
