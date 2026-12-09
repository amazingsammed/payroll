"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, EmptyState, PageHeader, Pagination, Panel, StatusBadge } from "@/components/ui";
import { api, apiData, queryString } from "@/lib/api";
import { date, money, titleCase } from "@/lib/format";
import type { Employee, Paginated } from "@/lib/types";
import { buttonPrimary, input, label } from "@/lib/ui";
import { Plus, Search } from "lucide-react";
import Link from "next/link";
import { useCallback, useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type Meta = {
  departments: { id: number; name: string }[];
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

  return (
    <div>
      <PageHeader
        eyebrow="Human resources"
        title="Employee register"
        description="A single effective-dated employee record drives compensation, statutory deductions, timesheets and self-service."
        actions={
          can("employee.create") ? (
            <Link href="/employees/new" className={buttonPrimary}>
              <Plus size={15} /> New employee
            </Link>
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
          <Table>
            <TableHeader>
              <TableRow>
                <TableHead>Employee</TableHead>
                <TableHead>Job / Grade</TableHead>
                <TableHead>Department</TableHead>
                <TableHead>Branch</TableHead>
                <TableHead>Status</TableHead>
                <TableHead className="text-right">Basic salary</TableHead>
                <TableHead>Hired</TableHead>
              </TableRow>
            </TableHeader>
            <TableBody>
              {loading ? (
                <TableRow><TableCell colSpan={7}>Loading employees…</TableCell></TableRow>
              ) : rows.length === 0 ? (
                <TableRow><TableCell colSpan={7}><EmptyState title="No employees found" description="Adjust the filters or add your first employee." /></TableCell></TableRow>
              ) : (
                rows.map((employee) => (
                  <TableRow key={employee.id} className="hover:bg-slate-50">
                    <TableCell>
                      <Link href={`/employees/${employee.id}`} className="font-semibold text-slate-900 hover:text-emerald-700">{employee.full_name}</Link>
                      <div className="text-xs text-slate-500">{employee.employee_number}{employee.email ? ` · ${employee.email}` : ""}</div>
                    </TableCell>
                    <TableCell>
                      <div className="text-sm text-slate-800">{employee.employment.job_title ?? employee.employment.position?.title ?? "—"}</div>
                      <div className="text-xs text-slate-500">{employee.employment.grade?.name ?? "No grade"}{employee.employment.step ? ` · Step ${employee.employment.step.step_number}` : ""}</div>
                    </TableCell>
                    <TableCell>{employee.employment.department?.name ?? "—"}</TableCell>
                    <TableCell>{employee.employment.branch?.name ?? "—"}</TableCell>
                    <TableCell><StatusBadge status={employee.employment.status} /></TableCell>
                    <TableCell className="text-right tabular-nums">{employee.current_salary ? money(employee.current_salary.basic_salary, employee.current_salary.currency) : "Restricted"}</TableCell>
                    <TableCell>{date(employee.employment.date)}</TableCell>
                  </TableRow>
                ))
              )}
            </TableBody>
          </Table>
        </div>
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>
    </div>
  );
}
