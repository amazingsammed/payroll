"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, PageHeader, Pagination, Panel, StatusBadge } from "@/components/ui";
import { DataTable, type DataTableColumn } from "@/components/ui/data-table";
import { DropdownMenu, DropdownMenuItem, DropdownMenuLabel, DropdownMenuSeparator } from "@/components/ui/dropdown-menu";
import { api, apiData, queryString } from "@/lib/api";
import { date, money, titleCase } from "@/lib/format";
import type { Employee, Paginated } from "@/lib/types";
import { buttonPrimary, input, label } from "@/lib/ui";
import { Archive, Copy, Eye, MoreVertical, Pencil, Plus, Search } from "lucide-react";
import Link from "next/link";
import { useCallback, useEffect, useState } from "react";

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
    apiData<Meta>("/business/meta").then(setMeta).catch(() => undefined);
  }, []);

  async function copyCode(code: string) {
    try {
      await navigator.clipboard.writeText(code);
    } catch {
      // Clipboard access can be blocked by the browser; the action is non-critical.
    }
  }

  async function archive(employee: Employee) {
    if (!window.confirm(`Archive ${employee.full_name} (${employee.employee_number})? The record is soft-deleted and can be restored from the database.`)) {
      return;
    }

    try {
      await api(`/employees/${employee.id}`, { method: "DELETE" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  const columns: DataTableColumn<Employee>[] = [
    {
      key: "employee",
      header: "Employee",
      sortValue: (employee) => employee.full_name,
      cell: (employee) => (
        <div>
          <Link href={`/employees/${employee.id}`} className="font-semibold text-slate-900 hover:text-emerald-700">{employee.full_name}</Link>
          <div className="text-xs text-slate-500">{employee.employee_number}{employee.email ? ` · ${employee.email}` : ""}</div>
        </div>
      ),
    },
    {
      key: "grade",
      header: "Job / Grade",
      cell: (employee) => (
        <div>
          <div className="text-sm text-slate-800">{employee.employment.job_title ?? employee.employment.position?.title ?? "—"}</div>
          <div className="text-xs text-slate-500">{employee.employment.grade?.name ?? "No grade"}{employee.employment.step ? ` · Step ${employee.employment.step.step_number}` : ""}</div>
        </div>
      ),
    },
    { key: "department", header: "Department", cell: (employee) => employee.employment.department?.name ?? "—" },
    { key: "branch", header: "Branch", cell: (employee) => employee.employment.branch?.name ?? "—" },
    { key: "section", header: "Section", cell: (employee) => employee.section ?? "—" },
    { key: "union", header: "Trade union", cell: (employee) => employee.trade_union ?? "—" },
    { key: "status", header: "Status", cell: (employee) => <StatusBadge status={employee.employment.status} /> },
    {
      key: "salary",
      header: "Basic salary",
      headerClassName: "text-right",
      className: "text-right tabular-nums",
      sortValue: (employee) => Number(employee.current_salary?.basic_salary ?? 0),
      cell: (employee) => employee.current_salary ? money(employee.current_salary.basic_salary, employee.current_salary.currency) : "Restricted",
    },
    { key: "hired", header: "Hired", cell: (employee) => date(employee.employment.date), sortValue: (employee) => employee.employment.date ?? "" },
  ];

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
              <input className={`${input} pl-9`} placeholder="Employee code, name, TIN, SSNIT…" value={search} onChange={(event) => { setSearch(event.target.value); setPage(1); }} />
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

        <DataTable
          columns={columns}
          data={rows}
          getRowId={(employee) => employee.id}
          emptyMessage={loading ? "Loading employees…" : "No employees found. Adjust the filters or add your first employee."}
          showPagination={false}
          enableColumnVisibility
          actionsHeader="Actions"
          actions={(employee) => (
            <DropdownMenu
              label={`Actions for ${employee.full_name}`}
              align="end"
              triggerClassName="rounded-md p-1.5 text-slate-500 transition hover:bg-slate-100 hover:text-slate-700"
              trigger={<MoreVertical size={16} />}
            >
              <DropdownMenuLabel>{employee.employee_number}</DropdownMenuLabel>
              <DropdownMenuItem href={`/employees/${employee.id}`} icon={<Eye size={14} />}>View profile</DropdownMenuItem>
              {can("employee.update") ? (
                <DropdownMenuItem href={`/employees/${employee.id}/edit`} icon={<Pencil size={14} />}>Edit employee</DropdownMenuItem>
              ) : null}
              <DropdownMenuItem onClick={() => copyCode(employee.employee_number)} icon={<Copy size={14} />}>Copy employee code</DropdownMenuItem>
              {can("employee.delete") ? (
                <>
                  <DropdownMenuSeparator />
                  <DropdownMenuItem danger onClick={() => archive(employee)} icon={<Archive size={14} />}>Archive employee</DropdownMenuItem>
                </>
              ) : null}
            </DropdownMenu>
          )}
        />
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>
    </div>
  );
}
