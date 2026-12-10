"use client";

import { useAuth } from "@/components/auth-context";
import { EmployeeForm, emptyEmployeeForm, type EmployeeFormMeta, type EmployeeFormValues } from "@/components/employee-form";
import { ErrorBanner, Loading, PageHeader } from "@/components/ui";
import { api, apiData } from "@/lib/api";
import type { Employee } from "@/lib/types";
import { buttonSecondary } from "@/lib/ui";
import Link from "next/link";
import { useParams, useRouter } from "next/navigation";
import { useEffect, useState } from "react";

const lockedFields: Array<keyof EmployeeFormValues> = ["employee_code", "employment_date", "salary_grade_id", "salary_step"];

function formFromEmployee(employee: Employee): EmployeeFormValues {
  return {
    ...emptyEmployeeForm,
    employee_code: employee.employee_number,
    first_name: employee.first_name,
    middle_name: employee.middle_name ?? "",
    last_name: employee.last_name,
    date_of_birth: employee.date_of_birth ?? "",
    email: employee.email ?? "",
    phone: employee.phone ?? "",
    gender: employee.gender ?? "",
    marital_status: employee.marital_status ?? "",
    number_of_children: String(employee.number_of_children ?? 0),
    section: employee.section ?? "",
    rank_class: employee.rank_class ?? "",
    trade_union: employee.trade_union ?? "",
    nationality: employee.nationality ?? "Ghanaian",
    residential_address: employee.residential_address ?? "",
    employment_date: employee.employment.date ?? "",
    confirmation_date: employee.employment.date_confirmed ?? "",
    exit_date: employee.employment.date_terminated ?? "",
    employment_status: employee.employment.status,
    employment_type: employee.employment.type,
    contract_type: employee.employment.contract_type ?? "indefinite",
    employee_category: employee.employment.employee_category,
    department_code: employee.employment.department?.code ?? "",
    branch_code: employee.employment.branch?.code ?? "",
    job_title: employee.employment.job_title ?? "",
    salary_grade_id: employee.employment.grade?.id ? String(employee.employment.grade.id) : "",
    salary_step: employee.employment.step?.step_number ? String(employee.employment.step.step_number) : "",
    payroll_group_id: employee.employment.payroll_group?.id ? String(employee.employment.payroll_group.id) : "",
    tin: employee.statutory?.tin ?? "",
    ssnit_number: employee.statutory?.ssnit_number ?? "",
    bank_name: employee.banking?.bank_name ?? "",
    bank_account_name: employee.banking?.bank_account_name ?? "",
    bank_account_number: employee.banking?.bank_account_number ?? "",
    payment_method: employee.banking?.payment_method ?? "bank",
  };
}

export default function EditEmployeePage() {
  const params = useParams<{ id: string }>();
  const id = params.id;
  const router = useRouter();
  const { can } = useAuth();
  const [meta, setMeta] = useState<EmployeeFormMeta | null>(null);
  const [form, setForm] = useState<EmployeeFormValues>(emptyEmployeeForm);
  const [employee, setEmployee] = useState<Employee | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);

  useEffect(() => {
    Promise.all([apiData<EmployeeFormMeta>("/business/meta"), apiData<Employee>(`/employees/${id}`)])
      .then(([metaData, employeeData]) => {
        setMeta(metaData);
        setEmployee(employeeData);
        setForm(formFromEmployee(employeeData));
      })
      .catch((exception) => setError((exception as Error).message));
  }, [id]);

  function set<K extends keyof EmployeeFormValues>(key: K, value: EmployeeFormValues[K]) {
    setForm((current) => ({ ...current, [key]: value }));
  }

  async function submit(event: React.FormEvent) {
    event.preventDefault();
    if (!meta) return;

    setSaving(true);
    setError(null);
    try {
      const departmentId = meta.departments.find((item) => item.code === form.department_code)?.id;
      const branchId = meta.branches.find((item) => item.code === form.branch_code)?.id;

      const payload: Record<string, unknown> = {
        first_name: form.first_name,
        middle_name: form.middle_name || null,
        last_name: form.last_name,
        date_of_birth: form.date_of_birth,
        email: form.email,
        phone: form.phone,
        gender: form.gender,
        marital_status: form.marital_status,
        number_of_children: Number(form.number_of_children),
        section: form.section,
        rank_class: form.rank_class,
        trade_union: form.trade_union,
        nationality: form.nationality,
        residential_address: form.residential_address,
        confirmation_date: form.confirmation_date || null,
        exit_date: form.exit_date || null,
        employment_status: form.employment_status,
        employment_type: form.employment_type,
        contract_type: form.contract_type,
        employee_category: form.employee_category,
        job_title: form.job_title,
        tin: form.tin,
        ssnit_number: form.ssnit_number,
        bank_name: form.bank_name,
        bank_account_name: form.bank_account_name,
        bank_account_number: form.bank_account_number,
        payment_method: form.payment_method,
      };

      if (departmentId) payload.department_id = departmentId;
      if (branchId) payload.branch_id = branchId;
      if (form.payroll_group_id) payload.payroll_group_id = Number(form.payroll_group_id);

      await api(`/employees/${id}`, { method: "PUT", body: JSON.stringify(payload) });
      router.push(`/employees/${id}`);
      router.refresh();
    } catch (exception) {
      const typed = exception as { message: string; errors?: Record<string, string[]> };
      setError(typed.errors ? Object.values(typed.errors).flat().join(" ") : typed.message);
    } finally {
      setSaving(false);
    }
  }

  if (!can("employee.update")) {
    return <ErrorBanner message="You do not have permission to edit employee records." />;
  }

  if (!meta || !employee) return error ? <ErrorBanner message={error} /> : <Loading label="Loading employee record" />;

  return (
    <div>
      <PageHeader
        eyebrow={`Employee code ${employee.employee_number}`}
        title={`Edit ${employee.full_name}`}
        description="Update personal, placement and payment details. Employee code, date engaged and salary structure are locked; use Salary change for compensation updates."
        actions={<Link href={`/employees/${employee.id}`} className={buttonSecondary}>Back to profile</Link>}
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <EmployeeForm
        meta={meta}
        values={form}
        onChange={set}
        onSubmit={submit}
        submitting={saving}
        submitLabel="Save changes"
        cancelHref={`/employees/${employee.id}`}
        disabledFields={lockedFields}
      />
    </div>
  );
}
