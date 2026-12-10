"use client";

import { EmployeeForm, emptyEmployeeForm, type EmployeeFormMeta, type EmployeeFormValues } from "@/components/employee-form";
import { ErrorBanner, Loading, PageHeader } from "@/components/ui";
import { apiData } from "@/lib/api";
import { buttonSecondary } from "@/lib/ui";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { useEffect, useState } from "react";

export default function NewEmployeePage() {
  const router = useRouter();
  const [meta, setMeta] = useState<EmployeeFormMeta | null>(null);
  const [form, setForm] = useState<EmployeeFormValues>(emptyEmployeeForm);
  const [error, setError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);

  useEffect(() => {
    apiData<EmployeeFormMeta>("/business/meta").then(setMeta).catch((exception) => setError(exception.message));
  }, []);

  function set<K extends keyof EmployeeFormValues>(key: K, value: EmployeeFormValues[K]) {
    setForm((current) => ({ ...current, [key]: value }));
  }

  async function submit(event: React.FormEvent) {
    event.preventDefault();
    setSaving(true);
    setError(null);
    try {
      const departmentId = meta?.departments.find((item) => item.code === form.department_code)?.id;
      const branchId = meta?.branches.find((item) => item.code === form.branch_code)?.id;

      const payload: Record<string, unknown> = {
        ...form,
        employee_number: form.employee_code,
        department_id: departmentId ?? null,
        branch_id: branchId ?? null,
        salary_grade_id: form.salary_grade_id ? Number(form.salary_grade_id) : null,
        salary_step: form.salary_step ? Number(form.salary_step) : null,
        payroll_group_id: form.payroll_group_id ? Number(form.payroll_group_id) : null,
      };
      delete payload.employee_code;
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
        description="Create the employee record, business placement and opening salary from the configured lookup lists."
        actions={<Link href="/employees" className={buttonSecondary}>Back to employees</Link>}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <EmployeeForm
        meta={meta}
        values={form}
        onChange={set}
        onSubmit={submit}
        submitting={saving}
        submitLabel="Create employee"
        cancelHref="/employees"
      />
    </div>
  );
}
