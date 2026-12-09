"use client";

import { useAuth } from "@/components/auth-context";
import { ErrorBanner, PageHeader, Pagination, Panel, StatCard, StatusBadge } from "@/components/ui";
import { api } from "@/lib/api";
import { date, number } from "@/lib/format";
import type { Paginated } from "@/lib/types";
import { buttonDanger, buttonSecondary } from "@/lib/ui";
import { CalendarDays, Palmtree, ThermometerSun } from "lucide-react";
import { useEffect, useState } from "react";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";

type LeaveApplication = {
  id: number;
  employee?: { full_name: string; employee_number: string };
  leave_type?: { name: string; is_paid: boolean };
  start_date: string;
  end_date: string;
  days: string;
  status: string;
  reason?: string;
};

type Balance = { id: number; year: number; balance_days: string; entitled_days: string; used_days: string; leave_type?: { name: string }; employee?: { full_name: string } };

export default function LeavePage() {
  const { can } = useAuth();
  const [rows, setRows] = useState<LeaveApplication[]>([]);
  const [balances, setBalances] = useState<Balance[]>([]);
  const [status, setStatus] = useState("pending");
  const [page, setPage] = useState(1);
  const [pagination, setPagination] = useState({ lastPage: 1, total: 0 });
  const [error, setError] = useState<string | null>(null);

  function load() {
    api<Paginated<LeaveApplication>>(`/leave/applications?page=${page}${status ? `&status=${status}` : ""}`)
      .then((response) => {
        setRows(response.data);
        setPagination({ lastPage: response.last_page, total: response.total });
      })
      .catch((exception) => setError(exception.message));
    api<Balance[]>("/leave/balances").then((data) => setBalances(Array.isArray(data) ? data : [])).catch(() => undefined);
  }

  useEffect(load, [page, status]);

  async function approve(id: number) {
    try {
      await api(`/leave/applications/${id}/approve`, { method: "POST" });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  async function reject(id: number) {
    const reason = window.prompt("Rejection reason (required):");
    if (!reason) return;
    try {
      await api(`/leave/applications/${id}/reject`, { method: "POST", body: JSON.stringify({ rejection_reason: reason }) });
      load();
    } catch (exception) {
      setError((exception as Error).message);
    }
  }

  const pending = rows.filter((row) => row.status === "pending").length;
  const totalBalance = balances.reduce((sum, balance) => sum + Number(balance.balance_days ?? 0), 0);

  return (
    <div>
      <PageHeader
        eyebrow="Leave management"
        title="Leave applications"
        description="Approved unpaid leave automatically reduces payable days in the payroll engine."
        actions={
          <select className="rounded-lg border border-slate-300 px-3 py-2 text-sm" value={status} onChange={(event) => { setStatus(event.target.value); setPage(1); }}>
            <option value="">All statuses</option>
            {["pending", "approved", "rejected", "cancelled"].map((item) => <option key={item} value={item}>{item}</option>)}
          </select>
        }
      />

      {error ? <div className="mb-4"><ErrorBanner message={error} /></div> : null}

      <div className="mb-5 grid gap-4 sm:grid-cols-3">
        <StatCard label="Pending approvals" value={pending} hint="Current filter" tone={pending > 0 ? "warning" : "default"} icon={<CalendarDays size={16} />} />
        <StatCard label="Unused leave days" value={number(totalBalance, 1)} hint="Across visible employees" icon={<Palmtree size={16} />} />
        <StatCard label="Paid leave policy" value="Statutory" hint="Annual, sick, maternity and paternity" icon={<ThermometerSun size={16} />} />
      </div>

      <Panel title="Applications" subtitle={`${pagination.total} records`}>
        <div className="overflow-x-auto">
          <Table>
            <TableHeader><TableRow><TableHead>Employee</TableHead><TableHead>Type</TableHead><TableHead>Dates</TableHead><TableHead className="text-right">Days</TableHead><TableHead>Paid</TableHead><TableHead>Status</TableHead><TableHead /></TableRow></TableHeader>
            <TableBody>
              {rows.length === 0 ? <TableRow><TableCell colSpan={7}>No leave applications found.</TableCell></TableRow> : rows.map((application) => (
                <TableRow key={application.id} className="hover:bg-slate-50">
                  <TableCell><div className="font-medium text-slate-800">{application.employee?.full_name}</div><div className="text-xs text-slate-500">{application.employee?.employee_number}</div></TableCell>
                  <TableCell>{application.leave_type?.name}</TableCell>
                  <TableCell>{date(application.start_date)} – {date(application.end_date)}</TableCell>
                  <TableCell className="text-right tabular-nums">{number(application.days, 1)}</TableCell>
                  <TableCell>{application.leave_type?.is_paid ? "Yes" : <span className="text-amber-600">Unpaid</span>}</TableCell>
                  <TableCell><StatusBadge status={application.status} /></TableCell>
                  <TableCell className="text-right">
                    {can("leave.approve") && application.status === "pending" ? (
                      <div className="flex justify-end gap-2">
                        <button className={buttonSecondary} onClick={() => approve(application.id)}>Approve</button>
                        <button className={buttonDanger} onClick={() => reject(application.id)}>Reject</button>
                      </div>
                    ) : null}
                  </TableCell>
                </TableRow>
              ))}
            </TableBody>
          </Table>
        </div>
        <Pagination page={page} lastPage={pagination.lastPage} total={pagination.total} onChange={setPage} />
      </Panel>
    </div>
  );
}
